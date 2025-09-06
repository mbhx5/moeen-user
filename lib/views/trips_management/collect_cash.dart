import 'dart:async';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:moeen_user/models/trip_detail_model.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/widgets/loader.dart';
import 'package:stacked/stacked.dart';

import '../../app/locator.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../view_models/main_view_model.dart';
import '../../widgets/text_widgets/text_widget.dart';

class CollectCash extends StatefulWidget {

  int? tripId;
  CollectCash({super.key, required this.tripId,});

  @override
  State<CollectCash> createState() => _CollectCashState();
}

class _CollectCashState extends State<CollectCash> {

  bool showButton = false;
  String? discount;
  String? dropoffImage;
  List? materialimage;
  Timer? _timer;
  var travelInfo;
  String languageCode = "en";

  LatLng? source, dest;

  TripDetailModel? trip;

  @override
  void didChangeDependencies() {
    Locale myLocale = Localizations.localeOf(context);
    print('my locale $myLocale');
    languageCode = myLocale.languageCode;
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) async {

          trip = await model.getTripById(widget.tripId!);
          if (trip != null) {
            source = LatLng(trip!.booking!.sourceLat!, trip!.booking!.sourceLong!);
            dest = LatLng(trip!.booking!.destLat!, trip!.booking!.destLong!);

            travelInfo = await model.getTravelInfo(
              sourceLatLng: "${trip!.booking!.sourceLat!},${trip!.booking!.sourceLong!}",
              destinationLatLng: "${trip!.booking!.destLat!},${trip!.booking!.destLong!}",
            );
          }
          setState(() {});
        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return Scaffold(
            backgroundColor: ColorUtils.bgColor,
            body: model.tripLoading ?
                Center(child: Loader()) :
            Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Expanded(
                    child: Stack(
                      children: [

                        GoogleMap(
                          initialCameraPosition: CameraPosition(
                            target: source!,
                            zoom: 14,
                          ),
                          markers: {
                            Marker(
                              markerId: const MarkerId('pickup'),
                              position: source!,
                              icon: BitmapDescriptor.defaultMarkerWithHue(
                                  BitmapDescriptor.hueGreen),
                              infoWindow:
                                  const InfoWindow(title: 'Pickup Location'),
                            ),
                            Marker(
                              markerId: const MarkerId('dropoff'),
                              position: dest!,
                              icon: BitmapDescriptor.defaultMarkerWithHue(
                                  BitmapDescriptor.hueRed),
                              infoWindow: const InfoWindow(
                                  title: 'Drop-off Location'),
                            ),
                          },
                          polylines: model.polyLinesriderdetails,
                          // onTap: (LatLng position) {
                          //   model.selectLocation(position); // Pass isPickup flag
                          // },
                          mapToolbarEnabled: false,
                          zoomControlsEnabled: false,
                          zoomGesturesEnabled: true,
                          mapType: MapType.terrain,
                          myLocationEnabled: false,
                          myLocationButtonEnabled: false,
                        ),

                        Positioned(
                          top: 5.h,
                          left: 2.w,
                          child: FloatingActionButton.small(
                            onPressed: () => model.navigationService.navigateBack(),
                            elevation: 1,
                            backgroundColor: ColorUtils.white,
                            child: Icon(Icons.arrow_back_rounded),
                            shape: CircleBorder(),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 3.h),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        //Date Time
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [

                            TextWidget(
                              text: "${DateFormat("MM/dd/yyyy").format(DateFormat("yyyy-MM-dd").parse(trip!.booking!.bookingDate!))} ${DateFormat("hh:mm aa").format(DateFormat("hh:mm:ss").parse(trip!.booking!.bookingTime!))}",
                              fontSize: 2.t,
                              textAlign: TextAlign.right,
                              color: ColorUtils.secondaryColor,
                              fontFamily: FontUtils.balooBhaiRegular,
                            ),

                            TextWidget(
                              // text: "${widget.booking!.bookings!.metaData!.total} LYD",
                              text: "${(double.parse(trip!.booking!.totalAmount.toString()) + ((double.parse(trip!.booking!.stdFare.toString()) + double.parse(trip!.booking!.baseFare.toString())) * 0.05)).toStringAsFixed(1)} LYD",
                              fontSize: 2.t,
                              textAlign: TextAlign.right,
                              color: ColorUtils.primaryColor,
                              fontFamily: FontUtils.balooBhaiSemiBold,
                            ),
                          ],
                        ),

                        SizedBox(height: 1.h),

                        TextWidget(
                          text: travelInfo == null ? "" : "You travelled ${travelInfo['distance']} in ${travelInfo['duration']}.",
                          fontSize: 2.t,
                          textAlign: TextAlign.right,
                          color: ColorUtils.darkGrayColor,
                          fontFamily: FontUtils.balooBhaiRegular,
                        ),

                        SizedBox(height: 1.h),

                        TextWidget(
                          text: "Moeen Driver",
                          fontSize: 2.t,
                          textAlign: TextAlign.right,
                          color: ColorUtils.primaryColor,
                          fontFamily: FontUtils.balooBhaiSemiBold,
                        ),

                        SizedBox(height: 2.h),

                        Column(
                          children: [

                            //Trip Fare
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 2.w),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [

                                  TextWidget(
                                    text: "Trip Fare",
                                    fontSize: 2.t,
                                    textAlign: TextAlign.right,
                                    color: ColorUtils.darkGrayColor,
                                    fontFamily: FontUtils.balooBhaiRegular,
                                  ),

                                  TextWidget(
                                    text: "${trip!.booking!.baseFare} LYD",
                                    fontSize: 2.t,
                                    textAlign: TextAlign.right,
                                    color: ColorUtils.darkGrayColor,
                                    fontFamily: FontUtils.balooBhaiRegular,
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(height: 1.2.h),

                            Container(
                              width: MediaQuery.of(context).size.width,
                              height: 1,
                              color: const Color(0xffE2E2E2),
                            ),

                            SizedBox(height: 1.5.h),

                            //Std Fare
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 2.w),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [

                                  TextWidget(
                                    text: "Std Fare",
                                    fontSize: 2.t,
                                    textAlign: TextAlign.right,
                                    color: ColorUtils.darkGrayColor,
                                    fontFamily: FontUtils.balooBhaiRegular,
                                  ),

                                  TextWidget(
                                    text: "${trip!.booking!.stdFare} LYD",
                                    fontSize: 2.t,
                                    textAlign: TextAlign.right,
                                    color: ColorUtils.darkGrayColor,
                                    fontFamily: FontUtils.balooBhaiRegular,
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(height: 1.2.h),

                            Container(
                              width: MediaQuery.of(context).size.width,
                              height: 1,
                              color: const Color(0xffE2E2E2),
                            ),

                            SizedBox(height: 1.5.h),

                            //Subtotal
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 2.w),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [

                                  TextWidget(
                                    text: "Subtotal",
                                    fontSize: 2.t,
                                    textAlign: TextAlign.right,
                                    color: ColorUtils.secondaryColor,
                                    fontFamily: FontUtils.balooBhaiBold,
                                  ),

                                  TextWidget(
                                    text: "${double.parse(trip!.booking!.stdFare.toString()) + double.parse(trip!.booking!.baseFare.toString())} LYD",
                                    fontSize: 2.t,
                                    textAlign: TextAlign.right,
                                    color: ColorUtils.darkGrayColor,
                                    fontFamily: FontUtils.balooBhaiRegular,
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(height: 1.2.h),

                            Container(
                              width: MediaQuery.of(context).size.width,
                              height: 1,
                              color: const Color(0xffE2E2E2),
                            ),

                            SizedBox(height: 1.5.h),

                            //Tolls, Subcharges and fees
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 2.w),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [

                                  TextWidget(
                                    text: "Tolls, Subcharges and fees",
                                    fontSize: 2.t,
                                    textAlign: TextAlign.right,
                                    color: ColorUtils.darkGrayColor,
                                    fontFamily: FontUtils.balooBhaiRegular,
                                  ),

                                  TextWidget(
                                    text: "${trip!.booking!.otherFee} LYD",
                                    fontSize: 2.t,
                                    textAlign: TextAlign.right,
                                    color: ColorUtils.darkGrayColor,
                                    fontFamily: FontUtils.balooBhaiRegular,
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(height: 1.2.h),

                            Container(
                              width: MediaQuery.of(context).size.width,
                              height: 1,
                              color: const Color(0xffE2E2E2),
                            ),

                            SizedBox(height: 1.5.h),

                            //VAT 5%
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 2.w),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [

                                  TextWidget(
                                    text: "VAT 5%",
                                    fontSize: 2.t,
                                    textAlign: TextAlign.right,
                                    color: ColorUtils.darkGrayColor,
                                    fontFamily: FontUtils.balooBhaiRegular,
                                  ),

                                  TextWidget(
                                    text: "${((double.parse(trip!.booking!.stdFare.toString()) + double.parse(trip!.booking!.baseFare.toString())) * 0.05).toStringAsFixed(1)} LYD",
                                    fontSize: 2.t,
                                    textAlign: TextAlign.right,
                                    color: ColorUtils.darkGrayColor,
                                    fontFamily: FontUtils.balooBhaiRegular,
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(height: 1.2.h),

                            Container(
                              width: MediaQuery.of(context).size.width,
                              height: 1,
                              color: const Color(0xffE2E2E2),
                            ),

                            SizedBox(height: 1.5.h),

                            //Total Amount
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 2.w),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [

                                  TextWidget(
                                    text: AppLocalizations.of(context)!.total_Amount,
                                    fontSize: 2.t,
                                    textAlign: TextAlign.right,
                                    color: ColorUtils.secondaryColor,
                                    fontFamily: FontUtils.balooBhaiRegular,
                                  ),

                                  TextWidget(
                                    // text: "${widget.booking!.bookings!.metaData!.total} LYD",
                                    text: "${(double.parse(trip!.booking!.totalAmount.toString()) + ((double.parse(trip!.booking!.stdFare.toString()) + double.parse(trip!.booking!.baseFare.toString())) * 0.05)).toStringAsFixed(1)} LYD",
                                    fontSize: 2.t,
                                    textAlign: TextAlign.right,
                                    color: ColorUtils.secondaryColor,
                                    fontFamily: FontUtils.balooBhaiRegular,
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(height: 3.h),

                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 4.h),

                ]),
          );
        });
  }
}
