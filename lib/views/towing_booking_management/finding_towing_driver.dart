import 'dart:async';
import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart' as lot;
import 'package:moeen_user/app/locator.dart';
import 'package:moeen_user/models/my_bookings_model.dart';
import 'package:moeen_user/models/vehicle_type_model.dart';
import 'package:moeen_user/models/voucher_model.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/constants.dart';
import 'package:moeen_user/utils/dimensions.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';
import 'package:moeen_user/utils/toast_widget.dart';
import 'package:moeen_user/view_models/main_view_model.dart';
import 'package:moeen_user/widgets/custom_buttons/custom_button.dart';
import 'package:moeen_user/widgets/custom_buttons/outline_button.dart';
import 'package:moeen_user/widgets/modal_sheets/booking_cancel_bottom_sheet.dart';
import 'package:moeen_user/widgets/modal_sheets/dropoff_bottom_sheet.dart';

import 'package:moeen_user/widgets/text_widgets/text_widget.dart';
import 'package:stacked/stacked.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'dart:ui' as ui;
import '../../utils/image_utils.dart';
import '../../widgets/text_widgets/textLocalizationWidget.dart';

class FindingTowingDriver extends StatefulWidget {

  String sourceAddress;
  String destAddress;
  double sourceLat;
  double sourceLng;
  double destLat;
  double destLng;
  int vehicleId;
  VehicleTypeModel selectedVehicle;
  double totalFare;
  VoucherModel? selectedVoucher;
  String gender;
  String paymentMethod;
  String regNum;
  int passengers;
  String issue;
  int garageId;
  int bodyTypeId;

  FindingTowingDriver({super.key,
    required this.sourceAddress,
    required this.destAddress,
    required this.sourceLat,
    required this.sourceLng,
    required this.destLat,
    required this.destLng,
    required this.vehicleId,
    required this.selectedVehicle,
    required this.totalFare,
    required this.selectedVoucher,
    required this.gender,
    required this.paymentMethod,
    required this.regNum,
    required this.passengers,
    required this.issue,
    required this.garageId,
    required this.bodyTypeId,
  });

  @override
  State<FindingTowingDriver> createState() => _FindingTowingDriverState();
}

class _FindingTowingDriverState extends State<FindingTowingDriver> with SingleTickerProviderStateMixin{

  late GoogleMapController mapController;
  Set<Polyline> polyLines = {};
  Set<Circle> circles = {};
  // double rippleRadius = 100;
  // Timer? rippleTimer;
  Set<Marker> markers = {};
  LatLng? markerPosition;
  late AnimationController _animationController;
  late Animation<double> _radiusAnimation;

  int? bookingId;

  String languageCode = "en";

  @override
  void didChangeDependencies() {
    Locale myLocale = Localizations.localeOf(context);
    print('my locale $myLocale');
    languageCode = myLocale.languageCode;
    super.didChangeDependencies();
  }

  void setPolyLines() async {

    polyLines.clear(); // Clear previous polyline before adding new one

    PolylinePoints polylinePoints = PolylinePoints();
    PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
      googleApiKey: Constants.kGoogleApiKey,
      request: PolylineRequest(
        origin: PointLatLng(widget.sourceLat, widget.sourceLng),
        destination: PointLatLng(widget.destLat, widget.destLng),
        mode: TravelMode.driving,
      ),
    );

    if (result.points.isNotEmpty) {
      List<LatLng> polylineCoordinates = result.points
          .map((point) => LatLng(point.latitude, point.longitude))
          .toList();

      polyLines.add(
        Polyline(
          polylineId: const PolylineId("route"),
          points: polylineCoordinates,
          color: ColorUtils.polyLineColor,
          width: 3,
        ),
      );
    } else {
      print("Polyline error: ${result.errorMessage}");
    }
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    markerPosition = LatLng(widget.sourceLat, widget.sourceLng);
    setPolyLines();
    // _startRippleEffect();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _onMapCreated(GoogleMapController controller) async{
    mapController = controller;
    BitmapDescriptor customIcon = await _getCustomMarker();
    setState(() {
      markers.add(
        Marker(
          markerId: MarkerId("marker"),
          position: markerPosition!,
          icon: customIcon,
        ),
      );
    });
  }

  void _startRippleEffect() {
    // Animation controller for smooth ripple
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3), // Controls ripple speed
    )..repeat(reverse: false);

    _radiusAnimation = Tween<double>(begin: 50, end: 2000).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    )..addListener(() {
      setState(() {
        circles.clear();
        circles.add(
          Circle(
            circleId: CircleId("ripple"),
            center: markerPosition!,
            radius: _radiusAnimation.value,
            strokeWidth: 1,
            strokeColor: ColorUtils.primaryColor.withValues(alpha: 1 - (_radiusAnimation.value / 2000)),
            fillColor: ColorUtils.primaryColor.withValues(alpha: 0.2 - (_radiusAnimation.value / 8000)),
          ),
        );
      });
    });
  }

  Future<BitmapDescriptor> _getCustomMarker() async {
    ByteData byteData = await rootBundle.load(ImageUtils.myMarker);
    Uint8List uint8List = byteData.buffer.asUint8List();
    return BitmapDescriptor.fromBytes(uint8List);
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
      viewModelBuilder: () => locator<MainViewModel>(),
      onViewModelReady: (model) async {
        bookingId = await model.bookTowing(
            widget.sourceAddress,
            widget.destAddress,
            widget.sourceLat,
            widget.sourceLng,
            widget.destLat,
            widget.destLng,
            widget.selectedVehicle.id,
            widget.selectedVoucher,
            widget.gender.toLowerCase(),
            widget.paymentMethod,
            widget.regNum,
            widget.passengers,
            widget.issue,
            widget.garageId,
            widget.bodyTypeId,
        );
        model.notifyListeners();
        print("Booking Id: ${bookingId}");
      },
      disposeViewModel: false,
      builder: (context, model, child) {
        return WillPopScope(
          onWillPop: () async{
            if(bookingId != null){

              showModalBottomSheet(
                  context: context,
                  backgroundColor: ColorUtils.white,
                  isDismissible: false,
                  enableDrag: false,
                  showDragHandle: true,
                  builder: (context) {
                    return BookingCancelBottomSheet(
                      bookingId: bookingId,
                      source: widget.sourceAddress,
                      destination: widget.destAddress,
                    );
                  });

            }
            return false;
          },
          child: Scaffold(
            backgroundColor: ColorUtils.bgColor,
            body: Column(
              children: [

                //Google Map
                Expanded(
                  flex: 2,
                  child: Stack(
                    children: [

                      GoogleMap(
                        onMapCreated: _onMapCreated,
                        initialCameraPosition: CameraPosition(
                          target: markerPosition!,
                          zoom: 14,
                        ),
                        markers: markers,
                        circles: circles,
                        mapToolbarEnabled: false,
                        zoomControlsEnabled: false,
                        zoomGesturesEnabled: true,
                        mapType: MapType.terrain,
                        myLocationEnabled: false,
                        myLocationButtonEnabled: false,
                      ),

                      Align(
                        alignment: Alignment.center,
                        child: SizedBox(
                          width: 50.i,
                          height: 50.i,
                          child: lot.Lottie.asset(ImageUtils.pulse),
                        ),
                      ),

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

                      Container(
                        width: 10.w,
                        height: 5,
                        decoration: BoxDecoration(
                            color: ColorUtils.containerBgColor,
                            borderRadius: BorderRadius.circular(20)
                        ),
                      ),

                      SizedBox(height: 1.h),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Text(
                          "Looking for nearby drivers",
                          style: TextStyle(
                            color: ColorUtils.secondaryColor,
                            fontSize: 2.2.t,
                            fontFamily: FontUtils.balooBhaiSemiBold,
                          ),
                        ),
                      ),

                      SizedBox(height: 1.5.h),

                      //Progress Bar
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(begin: 0, end: 1),
                        duration: Duration(minutes: 3), // 3-minute duration
                        builder: (context, value, child) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              LinearProgressIndicator(
                                  value: value,
                                color: ColorUtils.primaryColor,
                                backgroundColor: Color(0xffE5FCF2),
                                minHeight: 1,
                              ),
                            ],
                          );
                        },
                      ),

                      SizedBox(height: 3.h),

                      SizedBox(
                        width: MediaQuery.of(context).size.width * .6,
                        height: 15.h,
                        child: Stack(
                          children: [

                            Align(
                              alignment: Alignment.bottomCenter,
                              child: Container(
                                height: 10.h,
                                decoration: BoxDecoration(
                                  color: ColorUtils.lightGreen1,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                            ),

                            Align(
                              alignment: Alignment.bottomCenter,
                              child: Container(
                                height: 8.h,
                                margin: EdgeInsets.only(bottom: 2.h, left: 6.w, right: 6.w),
                                decoration: BoxDecoration(
                                  color: ColorUtils.lightGreen2,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                            ),

                            Align(
                              alignment: Alignment.topCenter,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: CachedNetworkImage(
                                  imageUrl: "${widget.selectedVehicle.icon}",
                                  height: 30.i,
                                  // width: 20.i,
                                  fit: BoxFit.contain,
                                  placeholder: (context, url) =>
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 5.w),
                                        color: ColorUtils.dividerColor,
                                        child: Center(
                                          child: Image.asset(ImageUtils.noImage, scale: 20,),
                                        ),
                                      ),
                                  errorWidget: (context, url, error) =>
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 5.w),
                                        color: ColorUtils.dividerColor,
                                        child: Center(
                                          child: Image.asset(ImageUtils.noImage, scale: 20,),
                                        ),
                                      ),
                                ),
                              ),
                            ),

                          ],
                        ),
                      ),

                      SizedBox(height: 3.h),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 6.w),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [

                                      Row(
                                        children: [
                                          TextWidget(
                                            text: "${widget.selectedVehicle.displayname}",
                                            color: ColorUtils.secondaryColor,
                                            fontSize: 2.t,
                                            fontFamily: FontUtils.balooBhaiSemiBold,
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(bottom: 3),
                                            child: SvgPicture.asset(
                                              ImageUtils.iconsPersonIcon,
                                              height: 3.5.i,
                                              color: ColorUtils.secondaryColor,
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 3,
                                          ),
                                          TextWidget(
                                            text: "${widget.selectedVehicle.capacity}",
                                            color: ColorUtils.darkGrayColor,
                                            fontSize: 1.8.t,
                                            fontFamily: FontUtils.balooBhaiRegular,
                                          ),
                                        ],
                                      ),

                                      TextWidget(
                                        //text: "${finalFare.toStringAsFixed(2)} LYD",
                                        text: "${model.calculateFare(widget.selectedVehicle, model.distanceInKmtax, 0, widget.selectedVoucher == null ? 0 : widget.selectedVoucher!.value, widget.selectedVoucher == null ? "" : widget.selectedVoucher!.type)} LYD",
                                        color: ColorUtils.secondaryColor,
                                        fontSize: 2.t,
                                        fontFamily: FontUtils.balooBhaiSemiBold,
                                      ),
                                    ],
                                  ),

                                  Row(
                                    children: [

                                      Expanded(
                                        child: TextWidget(
                                          text: "10 km . 4min",
                                          color: ColorUtils.darkGrayColor,
                                          fontSize: 1.7.t,
                                          fontFamily: FontUtils.balooBhaiRegular,
                                        ),
                                      ),

                                      if(widget.selectedVoucher != null)
                                        Text(
                                          "${model.calculateFare(widget.selectedVehicle, model.distanceInKmtax, 0, 0, "")} LYD",
                                          style: TextStyle(
                                              color: ColorUtils.darkGrayColor,
                                              fontSize: 1.8.t,
                                              fontFamily: FontUtils.balooBhaiRegular,
                                              decoration: TextDecoration.lineThrough,
                                              decorationColor: ColorUtils.darkGrayColor
                                          ),
                                        ),

                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      Container(
                        height: 1,
                        width: MediaQuery.of(context).size.width,
                        color: ColorUtils.separatorColor,
                        margin: EdgeInsets.symmetric(vertical: 2.h),
                      ),


                      Directionality(
                        textDirection: languageCode == "ar"
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6.w),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [

                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [

                                  Icon(Icons.location_on_outlined, size: 6.i, color: ColorUtils.darkBlueColor,),

                                  Container(
                                    height: 50,
                                    width: 1.5,
                                    color: ColorUtils.darkBlueColor,
                                  ),

                                  Icon(Icons.my_location_rounded, size: 5.i, color: ColorUtils.darkBlueColor,),
                                ],
                              ),

                              SizedBox(width: 3.w,),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        TextWidget(
                                          text: AppLocalizations.of(context)!.pickup_location,
                                          color: ColorUtils.secondaryColor,
                                          fontSize: 1.6.t,
                                          fontFamily: FontUtils.balooBhaiSemiBold,
                                        ),
                                        TextWidget(
                                          text: widget.sourceAddress,
                                          color: ColorUtils.darkGrayColor,
                                          fontSize: 1.6.t,
                                          fontFamily: FontUtils.balooBhaiRegular,
                                          maxLines: 2,
                                        ),
                                      ],
                                    ),

                                    SizedBox(height: 2.h),

                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        TextWidget(
                                          text: AppLocalizations.of(context)!.drop_off_location,
                                          color: ColorUtils.secondaryColor,
                                          fontSize: 1.6.t,
                                          fontFamily: FontUtils.balooBhaiSemiBold,
                                        ),
                                        TextWidget(
                                          text: widget.destAddress,
                                          color: ColorUtils.darkGrayColor,
                                          fontSize: 1.6.t,
                                          fontFamily: FontUtils.balooBhaiRegular,
                                          maxLines: 2,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 5.h),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 6.w),
                        child: OutlineButton(
                            buttonName: "Cancel request",
                            onPressed: (){
                              if(bookingId != null){

                                showModalBottomSheet(
                                    context: context,
                                    backgroundColor: ColorUtils.white,
                                    isDismissible: false,
                                    enableDrag: false,
                                    showDragHandle: true,
                                    builder: (context) {
                                      return BookingCancelBottomSheet(
                                        bookingId: bookingId,
                                        source: widget.sourceAddress,
                                        destination: widget.destAddress,
                                      );
                                    });

                              }
                            },
                          outlineColor: ColorUtils.buttonColor,
                          textColor: ColorUtils.buttonColor,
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
