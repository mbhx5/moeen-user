import 'dart:async';
import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:moeen_user/app/locator.dart';
import 'package:moeen_user/models/vehicle_type_model.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/constants.dart';
import 'package:moeen_user/utils/dimensions.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';
import 'package:moeen_user/utils/toast_widget.dart';
import 'package:moeen_user/view_models/main_view_model.dart';
import 'package:moeen_user/widgets/custom_buttons/custom_button.dart';
import 'package:moeen_user/widgets/modal_sheets/dropoff_bottom_sheet.dart';
import 'package:moeen_user/widgets/text_widgets/text_widget.dart';
import 'package:stacked/stacked.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'dart:ui' as ui;

import '../../models/trip_detail_model.dart';
import '../../utils/api_url.dart';
import '../../utils/image_utils.dart';
import '../../widgets/loader.dart';
import '../../widgets/text_widgets/textLocalizationWidget.dart';
import '../chat/chat_with_driver.dart';

class LoadTransportDriverHeadingDropoff extends StatefulWidget {

  TripDetailModel myBooking;

  LoadTransportDriverHeadingDropoff({super.key, required this.myBooking});

  @override
  State<LoadTransportDriverHeadingDropoff> createState() => _LoadTransportDriverHeadingDropoffState();
}

class _LoadTransportDriverHeadingDropoffState extends State<LoadTransportDriverHeadingDropoff> with SingleTickerProviderStateMixin{

  GoogleMapController? _mapController;
  LatLng? _driverPosition;
  LatLng? _destinationPosition;
  Marker? _driverMarker;
  Marker? _destinationMarker;
  BitmapDescriptor? _carIcon;
  Set<Polyline> _polylines = {};
  List<LatLng> polylineCoordinates = [];
  PolylinePoints polylinePoints = PolylinePoints();
  bool _isLoading = true;

  String languageCode = "en";

  @override
  void didChangeDependencies() {
    Locale myLocale = Localizations.localeOf(context);
    print('my locale $myLocale');
    languageCode = myLocale.languageCode;
    super.didChangeDependencies();
  }

  @override
  void initState() {
    super.initState();
    _loadCarIcon();
    _initializeMapData();
  }

  Future<void> _initializeMapData() async {
    await _getDestinationLocation();
    await _listenToDriverLocation();
    setState(() {
      _isLoading = false; // **Hide loader once both locations are fetched**
    });
  }

  Future<void> _loadCarIcon() async {
    _carIcon = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(size: Size(48, 48)), // Adjust size as needed
      ImageUtils.carMarker,
    );
  }

  Future<BitmapDescriptor> _getCustomMarker() async {
    ByteData byteData = await rootBundle.load(ImageUtils.destMarker);
    Uint8List uint8List = byteData.buffer.asUint8List();
    return BitmapDescriptor.fromBytes(uint8List);
  }

  Future<void> _listenToDriverLocation() async {

    await FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(widget.myBooking.booking!.id.toString())
        .get()
        .then((snapshot) {
      if (snapshot.exists) {
        double lat = snapshot.get('latitude');
        double lng = snapshot.get('longitude');

        setState(() {
          _driverPosition = LatLng(lat, lng);
          _driverMarker = Marker(
            markerId: MarkerId('driver'),
            position: _driverPosition!,
            icon: _carIcon ?? BitmapDescriptor.defaultMarker,
          );
        });

        _updatePolyline();
      }
    });

    FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(widget.myBooking.booking!.id.toString())
        .snapshots()
        .listen((snapshot) {
      if (snapshot.exists) {
        double lat = snapshot.get('latitude');
        double lng = snapshot.get('longitude');

        setState(() {
          _driverPosition = LatLng(lat, lng);
          _driverMarker = Marker(
            markerId: MarkerId('driver'),
            position: _driverPosition!,
            icon: _carIcon ?? BitmapDescriptor.defaultMarker, // Use custom icon
            rotation: 0, // You can update rotation based on direction
            //icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          );

          if (_mapController != null) {
            _mapController!.animateCamera(
              CameraUpdate.newLatLng(_driverPosition!),
            );
          }
        });
        _updatePolyline();
      }
    });
  }

  Future<void> _getDestinationLocation() async {
    BitmapDescriptor customIcon = await _getCustomMarker();
    setState(() {
      _destinationPosition = LatLng(widget.myBooking.booking!.destLat!, widget.myBooking.booking!.destLong!);
      _destinationMarker = Marker(
        markerId: MarkerId('destination'),
        position: _destinationPosition!,
        icon: customIcon,
      );

      _mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(_destinationPosition!, 14),
      );
    });
    _updatePolyline();
  }

  Future<void> _updatePolyline() async {
    if (_destinationPosition == null || _driverPosition == null) return;

    PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
      googleApiKey: Constants.kGoogleApiKey,
      request: PolylineRequest(
        origin: PointLatLng(_driverPosition!.latitude, _driverPosition!.longitude),
        destination: PointLatLng(_destinationPosition!.latitude, _destinationPosition!.longitude),
        mode: TravelMode.driving,
      ),
    );

    if (result.points.isNotEmpty) {
      polylineCoordinates.clear();
      for (var point in result.points) {
        polylineCoordinates.add(LatLng(point.latitude, point.longitude));
      }

      setState(() {
        _polylines.clear();
        _polylines.add(Polyline(
          polylineId: PolylineId("route"),
          points: polylineCoordinates,
          color: ColorUtils.polyLineColor,
          width: 3,
        ));
      });
    }
  }

  String? duration;

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
      viewModelBuilder: () => locator<MainViewModel>(),
      onViewModelReady: (model) async {
        model.listenForLoadDriverUnloading(widget.myBooking);

        duration = await model.getTravelTime(
          sourceLatLng: "${widget.myBooking.booking!.sourceLat},${widget.myBooking.booking!.sourceLong}",
          destinationLatLng: "${_driverPosition!.latitude},${_driverPosition!.longitude}",
        );
        setState(() {});
      },
      disposeViewModel: false,
      builder: (context, model, child) {
        return Scaffold(
          backgroundColor: ColorUtils.white,
          body: Directionality(
            textDirection: languageCode == "ar"
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: Column(
              children: [

                //Google Map`
                Expanded(
                  flex: 2,
                  child: Stack(
                    children: [

                      _isLoading ?
                      Center(child: CircularProgressIndicator()) :
                      GoogleMap(
                        initialCameraPosition: CameraPosition(
                          target: _driverPosition!, // Default to Dubai
                          zoom: 15,
                        ),
                        markers: {
                          if (_driverMarker != null) _driverMarker!,
                          if (_destinationMarker != null) _destinationMarker!,
                        },
                        polylines: _polylines,
                        onMapCreated: (GoogleMapController controller) {
                          _mapController = controller;
                        },
                        mapToolbarEnabled: false,
                        zoomControlsEnabled: false,
                        zoomGesturesEnabled: true,
                        mapType: MapType.terrain,
                        myLocationEnabled: false,
                        myLocationButtonEnabled: false,
                      ),

                      // GoogleMap(
                      //   onMapCreated: _onMapCreated,
                      //   initialCameraPosition: CameraPosition(
                      //     target: markerPosition ?? LatLng(0.0, 0.0),
                      //     zoom: 14,
                      //   ),
                      //   markers: markers,
                      //   circles: circles,
                      //   mapToolbarEnabled: false,
                      //   zoomControlsEnabled: false,
                      //   zoomGesturesEnabled: true,
                      //   mapType: MapType.terrain,
                      //   myLocationEnabled: false,
                      //   myLocationButtonEnabled: false,
                      // ),

                      /*GoogleMap(
                        initialCameraPosition: CameraPosition(
                          target: LatLng(widget.sourceLat, widget.sourceLng),
                          zoom: 14,
                        ),
                        markers: {
                          Marker(
                            markerId: const MarkerId('pickup'),
                            position: LatLng(widget.sourceLat, widget.sourceLng),
                            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
                            infoWindow: const InfoWindow(title: 'Pickup Location'),
                          ),
                        },
                        mapToolbarEnabled: false,
                        zoomControlsEnabled: false,
                        zoomGesturesEnabled: false,
                        mapType: MapType.terrain,
                        myLocationEnabled: false,
                        myLocationButtonEnabled: false,
                      ),*/

                    ],
                  ),
                ),

                Container(
                  //padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(20),
                        topLeft: Radius.circular(20)
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      SizedBox(height: 2.h),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Text(
                          "Heading to drop-off location",
                          style: TextStyle(
                            color: ColorUtils.secondaryColor,
                            fontSize: 2.2.t,
                            fontFamily: FontUtils.balooBhaiSemiBold,
                          ),
                        ),
                      ),

                      Container(
                        height: 1,
                        width: MediaQuery.of(context).size.width,
                        color: ColorUtils.separatorColor,
                        margin: EdgeInsets.symmetric(vertical: 2.h),
                      ),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Row(
                          //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            SizedBox(
                              width: 20.w,
                              child: Stack(
                                children: [
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: ClipOval(
                                      child: CachedNetworkImage(
                                        imageUrl: "${ApiUrls.image_base_url}/${widget.myBooking.vehicle!.vehicleMedia![0].url}",
                                        width: 50,
                                        height: 50,
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) => Loader(),
                                        errorWidget: (context, url, error) => Icon(Icons.error),
                                      ),
                                    ),
                                  ),
                                  ClipOval(
                                    child: CachedNetworkImage(
                                      imageUrl: "${ApiUrls.image_base_url}/${widget.myBooking.driver!.image}",
                                      width: 50,
                                      height: 50,
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) => Loader(),
                                      errorWidget: (context, url, error) => Icon(Icons.error),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(width: 3.w),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextWidget(
                                    text: widget.myBooking.driver!.name!,
                                    color: ColorUtils.secondaryColor,
                                    fontSize: 2.t,
                                    fontFamily: FontUtils.balooBhaiSemiBold,
                                  ),
                                  TextWidget(
                                    text: "${widget.myBooking.vehicle!.makeName} ${widget.myBooking.vehicle!.modelName}",
                                    color: ColorUtils.secondaryColor,
                                    fontSize: 1.8.t,
                                    fontFamily: FontUtils.balooBhaiRegular,
                                  ),
                                  TextWidget(
                                    text: "${widget.myBooking.vehicle!.licensePlate}",
                                    color: ColorUtils.secondaryColor,
                                    fontSize: 1.8.t,
                                    fontFamily: FontUtils.balooBhaiRegular,
                                  ),
                                ],
                              ),
                            ),

                            Row(
                              children: [

                                FloatingActionButton.small(
                                  onPressed: () {},
                                  elevation: 0,
                                  backgroundColor: ColorUtils.buttonColor,
                                  child: Icon(CupertinoIcons.phone, color: ColorUtils.white,),
                                  shape: CircleBorder(),
                                ),

                                SizedBox(width: 3.w),

                                FloatingActionButton.small(
                                  onPressed: () {
                                    model.navigationService.navigateTo(to: ChatWithDriver(
                                      bookingId: widget.myBooking.booking!.id!,
                                      vehicleMake: widget.myBooking.vehicle!.makeName!,
                                      vehicleModel: widget.myBooking.vehicle!.modelName!,
                                      vehicleReg: widget.myBooking.vehicle!.licensePlate!,
                                      driverName: widget.myBooking.driver!.name!,
                                    ));
                                  },
                                  elevation: 0,
                                  backgroundColor: ColorUtils.buttonColor,
                                  child: Icon(CupertinoIcons.chat_bubble_text, color: ColorUtils.white,),
                                  shape: CircleBorder(),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 2.h),

                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
