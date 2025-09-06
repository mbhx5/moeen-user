import 'dart:async';
import 'dart:io';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mime/mime.dart';
import 'package:moeen_user/app/locator.dart';
import 'package:moeen_user/models/my_bookings_model.dart';
import 'package:moeen_user/utils/image_utils.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';
import 'package:moeen_user/utils/theme.dart';
import 'package:moeen_user/view_models/main_view_model.dart';
import 'package:moeen_user/widgets/appbar_widget.dart';
import 'package:moeen_user/widgets/text_widgets/PickupDropupWidget.dart';
import 'package:moeen_user/widgets/text_widgets/Rating_Widget.dart';
import 'package:moeen_user/widgets/text_widgets/text_widget.dart';
import 'package:moeen_user/widgets/text_widgets/text_widget_intl.dart';
import 'package:page_transition/page_transition.dart';
import 'package:stacked/stacked.dart';

class BookingDetails extends StatefulWidget {
  final String displayname;
  final String pickupadd;
  final String dropoff;
  final String Total;
  final String ridestatus;
  final String pickname;
  final String Contactnum;
  final String Bookingdate;
  final String vehicleName;
  final String vehiclelicense;
  final String vehilceID;
  final String base;
  final String vat;
  final String servicefee;
  final String totalcharger;
  final String std;
  final double deslat;
  final double deslong;
  final double sourcelat;
  final double sourcelong;
  final String drivername;
  final String driverPhonenum;
  final String driverid;
  MyBookingsModel? booking;

  BookingDetails({
    super.key,
    required this.displayname,
    required this.pickupadd,
    required this.dropoff,
    required this.Total,
    required this.ridestatus,
    required this.pickname,
    required this.Contactnum,
    required this.Bookingdate,
    required this.vehicleName,
    required this.vehiclelicense,
    required this.vehilceID,
    required this.base,
    required this.vat,
    required this.servicefee,
    required this.totalcharger,
    required this.std,
    required this.deslat,
    required this.deslong,
    required this.sourcelat,
    required this.sourcelong,
    required this.drivername,
    required this.driverPhonenum,
    required this.driverid,
    required this.booking,
  });

  @override
  State<BookingDetails> createState() => _BookingDetailsState();
}

class _BookingDetailsState extends State<BookingDetails> {
  double _progressMaterialImage = 0.0;
  double _progressDropOffImage = 0.0;
  double _progressPickUpImage = 0.0;
  bool showButton = false;
  String? discount;
  String? dropoffImage;
  List? materialimage;
  Timer? _timer;
  String languageCode = "en";

  @override
  void didChangeDependencies() {
    Locale myLocale = Localizations.localeOf(context);
    print('my locale $myLocale');
    languageCode = myLocale.languageCode;
    super.didChangeDependencies();
  }

  // Start tracking method
  // void startTracking(MainViewModel mainModel) {
  //   _timer = Timer.periodic(Duration(minutes: 2), (_timer) async {
  //     try {
  //       Position position = await mainModel.getCurrentLocation();
  //       mainModel.sendLocationToAPI(position.latitude, position.longitude);
  //     } catch (e) {
  //       print('Error getting location: $e');
  //     }
  //   });
  // }

  // @override
  // void dispose() {
  //   _timer?.cancel();
  //   super.dispose();
  // }

  // int? answer1;

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) async {
          // updateScreen(model);
          // model.subject.clear();
          // model.reason.clear();

          LatLng? pickupLocation = LatLng(widget.sourcelat, widget.sourcelong);
          LatLng? dropOffLocation = LatLng(widget.deslat, widget.deslong);
          model.polylinesfunction(widget.sourcelat, widget.sourcelong,
              widget.deslat, widget.deslong);
        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(8.h),
              child: Padding(
                padding: EdgeInsets.only(top: 4.h),
                child: AppBarWidget(
                  text: AppLocalizations.of(context)!.bookingDetail,
                ),
              ),
            ),
            body: SingleChildScrollView(
              child: Directionality(
                textDirection: languageCode == "ar"
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      SizedBox(
                        height: 40.h,
                        child: Stack(
                          children: [
                            GoogleMap(
                              initialCameraPosition: CameraPosition(
                                target:
                                    LatLng(widget.sourcelat, widget.sourcelong) ??
                                        LatLng(24.8607, 67.0011),
                                zoom: 14,
                              ),
                              markers: {
                                Marker(
                                  markerId: const MarkerId('pickup'),
                                  position:
                                      LatLng(widget.sourcelat, widget.sourcelong),
                                  icon: BitmapDescriptor.defaultMarkerWithHue(
                                      BitmapDescriptor.hueGreen),
                                  infoWindow:
                                      const InfoWindow(title: 'Pickup Location'),
                                ),
                                Marker(
                                  markerId: const MarkerId('dropoff'),
                                  position: LatLng(widget.deslat, widget.deslong),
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
                            // Positioned(
                            //   bottom: 1.9.h,
                            //   right: 3.w,
                            //   child: InkWell(
                            //     onTap: () {
                            //       // model.navigationService
                            //       //     .navigateTo(to: location());
                            //     },
                            //     child: Container(
                            //       height: 40,
                            //       width: 40,
                            //       decoration: const BoxDecoration(
                            //           shape: BoxShape.circle,
                            //           color: Colors.white),
                            //       child: Padding(
                            //         padding: const EdgeInsets.all(8.0),
                            //         child: SvgPicture.asset(
                            //           Assets.mapSendIcon,
                            //           color: ColorUtils.primaryColor,
                            //         ),
                            //       ),
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                      ),

                      //pick up drop up details
                      Column(
                        children: [
                          // Container(
                          //   height: 5.5.h,
                          //   width: 100.w,
                          //   decoration: const BoxDecoration(
                          //     color: ColorUtilsa,
                          //   ),
                          //   child: Padding(
                          //     padding: EdgeInsets.all(8.0),
                          //     child: Center(

                          //         // child: TextWidget(text: )

                          //   ),
                          // ),
                          SizedBox(
                            height: 1.h,
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                            child: Directionality(
                              textDirection: languageCode != "ar"
                                  ? TextDirection.ltr
                                  : TextDirection.rtl,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  TextIntlConstWidget(
                                    text: widget.Total,
                                    style: MyTheme.themeColorRegular24px,
                                  ),

                                  Expanded(
                                    child: ratingBar(
                                      // text1: model.myjobmodel?.data!.asMap()[index]?.totalKms,
                                      rating: '0.0',

                                      name: widget.ridestatus,
                                      text: widget.ridestatus,
                                      color: widget.ridestatus == 'complete'
                                          ? ColorUtils
                                          .primaryColor // Color when rideStatus is 'Completed'
                                          : widget.ridestatus == 'Upcoming'
                                          ? ColorUtils
                                          .orangetext // Color when rideStatus is 'Upcoming'
                                          : widget.ridestatus == 'cancel'
                                          ? ColorUtils
                                          .white // Color when rideStatus is 'Cancelled'
                                          : widget.ridestatus ==
                                          'Inprogress'
                                          ? ColorUtils
                                          .black // Color when rideStatus is 'InProgress'
                                          : widget.ridestatus ==
                                          'Pending'
                                          ? ColorUtils
                                          .blueText // Color when rideStatus is 'Pending'
                                          : widget.ridestatus ==
                                          null
                                          ? ColorUtils
                                          .lightorangetext // Color when rideStatus is null
                                          : ColorUtils
                                          .transparent,
                                      // Default color
                                      // Default color or fallback color

                                      color1: widget.ridestatus == 'complete'
                                          ? ColorUtils
                                          .lightGreen // Color when rideStatus is 'Completed'
                                          : widget.ridestatus == 'Upcoming'
                                          ? ColorUtils
                                          .lightorangetext // Color when rideStatus is 'Upcoming'
                                          : widget.ridestatus == 'cancel'
                                          ? ColorUtils.darkredRed
                                      // Text color is white when rideStatus is 'Cancelled'
                                          : widget.ridestatus ==
                                          'Inprogress'
                                          ? ColorUtils
                                          .lighBlue // Color when rideStatus is 'InProgress'
                                          : widget.ridestatus ==
                                          'Pending'
                                          ? ColorUtils
                                          .paragraphColor // Color when rideStatus is 'Pending'
                                          : ColorUtils
                                          .transparent, // Default color
                                      // Default color for unknown statuses
                                    ),
                                  ),
                                  // TextWidget(
                                  //   text:
                                  //       "",
                                  //   fontSize: 12,
                                  //   color: const Color(0xff808080),
                                  //   fontFamily: FontUtils.balooBhaiRegular,
                                  //   fontWeight: FontWeight.w500,
                                  // ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 0.2.h,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                            child: Directionality(
                              textDirection: languageCode != "ar"
                                  ? TextDirection.ltr
                                  : TextDirection.rtl,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  // Row(
                                  //   children: [
                                  //     TextWidget(
                                  //       text:"rateLabel",
                                  //       fontSize: 11,
                                  //       color: const Color(0xff808080),
                                  //       fontFamily:
                                  //           FontUtils.balooBhaiRegular,
                                  //       fontWeight: FontWeight.w600,
                                  //     ),
                                  //     TextWidget(
                                  //       text:
                                  //           "lYDkm}",
                                  //       fontSize: 11,
                                  //       color: ColorUtils.primaryColor,
                                  //       fontFamily:
                                  //           FontUtils.balooBhaiRegular,
                                  //       fontWeight: FontWeight.w600,
                                  //     ),
                                  //   ],
                                  // ),
                                  // TextWidget(
                                  //   text:
                                  //       "0",
                                  //   fontSize: 11,
                                  //   color: ColorUtils.black,
                                  //   fontFamily: FontUtils.balooBhaiRegular,
                                  //   fontWeight: FontWeight.w700,
                                  // ),
                                ],
                              ),
                            ),
                          ),
                          PickDropWidget(
                            address: widget.pickupadd,
                            address1: widget.dropoff,
                          ),

                          SizedBox(
                            height: 1.h,
                          ),
                        ],
                      ),

                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: 3,
                        color: const Color(0xffF7F7F7),
                      ),

                      SizedBox(height: 1.h),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              text: AppLocalizations.of(context)!.driver_details,
                              fontSize: 18,
                              textAlign: TextAlign.right,
                              color: ColorUtils.primaryColor,
                              fontFamily: FontUtils.balooBhaijaanRegular,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(
                              height: 1.h,
                            ),
                            Directionality(
                              textDirection: languageCode != "ar"
                                  ? TextDirection.ltr
                                  : TextDirection.rtl,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width * 0.45,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CircleAvatar(
                                          radius: 30, // Image radius
                                          backgroundImage: AssetImage(
                                            ImageUtils.defaultProfile,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width * 0.45,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        TextWidget(
                                          text:
                                              AppLocalizations.of(context)!.name,
                                          fontSize: 13,
                                          color: const Color(0xff808080),
                                          fontFamily: FontUtils.balooBhaiRegular,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        TextWidget(
                                          text: widget.drivername,
                                          fontSize: 14,
                                          color: const Color(0xff001743),
                                          fontFamily: FontUtils.balooBhaiRegular,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        //  TextWidget(
                                        //       text: AppLocalizations.of(
                                        //               context)!
                                        //           .phoneNumber,
                                        //       fontSize: 13,
                                        //       color:
                                        //           const Color(0xff808080),
                                        //       fontFamily: FontUtils
                                        //           .balooBhaiRegular,
                                        //       fontWeight: FontWeight.w400,
                                        //     ),
                                        Row(
                                          children: [
                                            TextWidget(
                                              text: widget.driverPhonenum ?? "",
                                              fontSize: 14,
                                              color: const Color(0xff001743),
                                              fontFamily:
                                                  FontUtils.balooBhaiRegular,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            widget.driverPhonenum != '--'
                                                ? IconButton(
                                                    icon: Icon(Icons.call,
                                                        color: ColorUtils
                                                            .primaryColor),
                                                    // Call icon
                                                    onPressed: () {
                                                      model.makePhoneCall(
                                                          widget.driverPhonenum!);
                                                    },
                                                  )
                                                : SizedBox()
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                // Define the function to make a phone call
                            ),
                            SizedBox(
                              height: 1.h,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: 43.w,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    // TextWidget(
                                    //   text: AppLocalizations.of(
                                    //           context)!
                                    //       .phoneNumber,
                                    //   fontSize: 13,
                                    //   color:
                                    //       const Color(0xff808080),
                                    //   fontFamily: FontUtils
                                    //       .balooBhaiRegular,
                                    //   fontWeight: FontWeight.w400,
                                    // ),
                                    // TextWidget(
                                    //   text: widget.driverPhonenum??
                                    //       "",
                                    //   fontSize: 14,
                                    //   color:
                                    //       const Color(0xff001743),
                                    //   fontFamily: FontUtils
                                    //       .balooBhaiRegular,
                                    //   fontWeight: FontWeight.w500,
                                    // ),
                                  ],
                                ),
                                SizedBox(
                                  width: 8.w,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 1.h),

                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: 3,
                        color: const Color(0xffF7F7F7),
                      ),

                      SizedBox(height: 1.h),

                      //pickup details
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              text: AppLocalizations.of(context)!.pickupDetails,
                              fontSize: 18,
                              textAlign: TextAlign.right,
                              color: ColorUtils.primaryColor,
                              fontFamily: FontUtils.balooBhaijaanRegular,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(
                              height: 1.h,
                            ),
                            Directionality(
                              textDirection: languageCode != "ar"
                                  ? TextDirection.ltr
                                  : TextDirection.rtl,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width * 0.45,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        TextWidget(
                                          text:
                                              AppLocalizations.of(context)!.name,
                                          fontSize: 13,
                                          color: const Color(0xff808080),
                                          fontFamily: FontUtils.balooBhaiRegular,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        TextWidget(
                                          text: widget.pickname,
                                          fontSize: 14,
                                          color: const Color(0xff001743),
                                          fontFamily: FontUtils.balooBhaiRegular,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width * 0.45,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        TextWidget(
                                          text: AppLocalizations.of(context)!.bookingDate,
                                          fontSize: 13,
                                          color: const Color(0xff808080),
                                          fontFamily: FontUtils.balooBhaiRegular,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        TextWidget(
                                          text: widget.Bookingdate,
                                          fontSize: 14,
                                          color: const Color(0xff001743),
                                          fontFamily: FontUtils.balooBhaiRegular,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                // Define the function to make a phone call
                            ),
                            SizedBox(
                              height: 1.h,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextWidget(
                                      text: AppLocalizations.of(context)!
                                          .phoneNumber,
                                      fontSize: 13,
                                      color: const Color(0xff808080),
                                      fontFamily: FontUtils.balooBhaiRegular,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    TextWidget(
                                      text: widget.Contactnum ?? "",
                                      fontSize: 14,
                                      color: const Color(0xff001743),
                                      fontFamily: FontUtils.balooBhaiRegular,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  width: 8.w,
                                ),
                //                                            IconButton(
                //   icon: Icon(Icons.call, color: ColorUtils.primaryColor), // Call icon
                //   onPressed: () {
                //     String phoneNumber = widget.Contactnum ?? "";

                //     if (phoneNumber.isNotEmpty) {
                //       // Function to make a call
                //       model.makePhoneCall(phoneNumber);
                //     }
                //   },
                // ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 1.h),

                      //dropup details
                //                              Padding(
                //                             padding: const EdgeInsets.symmetric(horizontal: 18),
                //                             child: Column(
                //                               crossAxisAlignment: CrossAxisAlignment.start,
                //                               children: [
                //                                 TextWidget(
                //                                   text:"dropOffDetails",
                //                                   fontSize: 18,
                //                                   textAlign: TextAlign.right,
                //                                   color: ColorUtils.primaryColor,
                //                                   fontFamily: FontUtils.balooBhaijaanRegular,
                //                                   fontWeight: FontWeight.w600,
                //                                 ),
                //                                 SizedBox(
                //                                   height: 1.h,
                //                                 ),
                //                                 Directionality(
                //                                   textDirection: languageCode != "ar"
                //                                       ? TextDirection.ltr
                //                                       : TextDirection.rtl,
                //                                   child: Row(
                //                                     crossAxisAlignment:
                //                                         CrossAxisAlignment.start,
                //                                     children: [
                //                                       SizedBox(
                //                                         width:
                //                                             MediaQuery.of(context).size.width *
                //                                                 0.45,
                //                                         child: Column(
                //                                           crossAxisAlignment:
                //                                               CrossAxisAlignment.start,
                //                                           children: [
                //                                             TextWidget(
                //                                               text:
                //                                                   AppLocalizations.of(context)!
                //                                                       .name,
                //                                               fontSize: 13,
                //                                               color: const Color(0xff808080),
                //                                               fontFamily:
                //                                                   FontUtils.balooBhaiRegular,
                //                                               fontWeight: FontWeight.w400,
                //                                             ),
                //                                             TextWidget(
                //                                               text:
                //                                                   widget.pickname,
                //                                               fontSize: 14,
                //                                               color: const Color(0xff001743),
                //                                               fontFamily:
                //                                                   FontUtils.balooBhaiRegular,
                //                                               fontWeight: FontWeight.w500,
                //                                             ),
                //                                           ],
                //                                         ),

                //                                       ),

                //                                        SizedBox(
                //                                         width:
                //                                             MediaQuery.of(context).size.width *
                //                                                 0.45,
                //                                         child: Column(
                //                                           crossAxisAlignment:
                //                                               CrossAxisAlignment.start,
                //                                           children: [
                //                                             TextWidget(
                //                                               text:
                //                                                  "Booking Date",
                //                                               fontSize: 13,
                //                                               color: const Color(0xff808080),
                //                                               fontFamily:
                //                                                   FontUtils.balooBhaiRegular,
                //                                               fontWeight: FontWeight.w400,
                //                                             ),
                //                                             TextWidget(
                //                                               text:
                //                                                   widget.Bookingdate,
                //                                               fontSize: 14,
                //                                               color: const Color(0xff001743),
                //                                               fontFamily:
                //                                                   FontUtils.balooBhaiRegular,
                //                                               fontWeight: FontWeight.w500,
                //                                             ),
                //                                           ],
                //                                         ),

                //                                       ),

                //                                     ],
                //                                   ),

                // // Define the function to make a phone call
                //                                 ),
                //                                 SizedBox(height: 1.h,),
                //                                   Row(
                //                                           crossAxisAlignment:
                //                                               CrossAxisAlignment.start,
                //                                           children: [
                //                                             Column(
                //                                               crossAxisAlignment:
                //                                                   CrossAxisAlignment.start,
                //                                               children: [
                //                                                 TextWidget(
                //                                                   text: AppLocalizations.of(
                //                                                           context)!
                //                                                       .phoneNumber,
                //                                                   fontSize: 13,
                //                                                   color:
                //                                                       const Color(0xff808080),
                //                                                   fontFamily: FontUtils
                //                                                       .balooBhaiRegular,
                //                                                   fontWeight: FontWeight.w400,
                //                                                 ),
                //                                                 TextWidget(
                //                                                   text:widget.Contactnum??
                //                                                       "",
                //                                                   fontSize: 14,
                //                                                   color:
                //                                                       const Color(0xff001743),
                //                                                   fontFamily: FontUtils
                //                                                       .balooBhaiRegular,
                //                                                   fontWeight: FontWeight.w500,
                //                                                 ),
                //                                               ],
                //                                             ),
                //                                             SizedBox(
                //                                               width: 8.w,
                //                                             ),
                //                                             IconButton(
                //                                               icon: Icon(Icons.call,
                //                                                   color: ColorUtils
                //                                                       .primaryColor), // Call icon
                //                                               onPressed: () {
                //                                                 String phoneNumber = widget.Contactnum;

                //                                                   // Function to make a call
                //                                                   model.makePhoneCall(widget.Contactnum
                //                                                       );

                //                                               },
                //                                             ),
                //                                           ],
                //                                         ),
                //                               ],
                //                             ),
                //                           ),

                      dropoffImage != null
                          ? Container(
                              width: MediaQuery.of(context).size.width,
                              height: 6.h,
                              color: ColorUtils.lightGreen,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                ),
                                child: Directionality(
                                  textDirection: languageCode != "ar"
                                      ? TextDirection.ltr
                                      : TextDirection.rtl,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      // Extracts "36ed0d5f-a458-4f3c-8e21-862625d44ea1.png"
                                      // Container(
                                      //   width: 48.w,
                                      //   child: TextWidget(
                                      //       textOverFlow:
                                      //           TextOverflow.ellipsis,
                                      //       text: model
                                      //               .viewridemodels
                                      //               ?.data
                                      //               ?.rideinfo
                                      //               ?.dropoffImage
                                      //               ?.split('/')
                                      //               .last ??
                                      //           'No Image Available'),
                                      // ),
                                      // Row(
                                      //   children: [
                                      //     InkWell(
                                      //       onTap: () {
                                      //         Navigator.push(
                                      //             context,
                                      //             PageTransition(
                                      //                 child: ViewNetworkImage(
                                      //                     showFileImage:
                                      //                         false,
                                      //                     image: model
                                      //                         .viewridemodels
                                      //                         ?.data
                                      //                         ?.rideinfo
                                      //                         ?.dropoffImage),
                                      //                 type:
                                      //                     PageTransitionType
                                      //                         .fade));
                                      //       },
                                      //       child: SvgPicture.asset(
                                      //         Assets.iconEye,
                                      //         width: 4.i,
                                      //         height: 4.i,
                                      //         colorFilter:
                                      //             const ColorFilter
                                      //                 .mode(
                                      //                 ColorUtils
                                      //                     .primaryColor,
                                      //                 BlendMode.srcIn),
                                      //       ),
                                      //     ),
                                      //     SizedBox(
                                      //       width: 3.w,
                                      //     ),
                                      //     GestureDetector(
                                      //       onTap: () {
                                      //         String imageUrl = model
                                      //                 .viewridemodels
                                      //                 ?.data
                                      //                 ?.rideinfo
                                      //                 ?.dropoffImage ??
                                      //             "";
                                      //         // Name you want to save the image as
                                      //         String newFileName = model
                                      //                 .viewridemodels
                                      //                 ?.data
                                      //                 ?.rideinfo
                                      //                 ?.dropoffImage
                                      //                 ?.split("/")
                                      //                 .last ??
                                      //             "";

                                      //         downloadAndSaveImage(
                                      //             imageUrl,
                                      //             newFileName,
                                      //             "dropOff",
                                      //             model);
                                      //       },
                                      //       child: SvgPicture.asset(
                                      //         Assets.download,
                                      //         width: 5.i,
                                      //         height: 5.i,
                                      //       ),
                                      //     ),
                                      //   ],
                                      // )
                                    ],
                                  ),
                                ),
                              ),
                            )
                          : SizedBox(),

                      // if (model.viewridemodels?.data?.rideinfo
                      //         ?.dropoffImage !=
                      //     null)
                      //   LinearProgressIndicator(
                      //     value: _progressDropOffImage,
                      //     backgroundColor: Colors.white,
                      //     color: ColorUtils.primaryColor,
                      //   ),
                      // if (model.viewridemodels?.data?.rideinfo
                      //         ?.dropoffImage !=
                      //     null)
                      //   const SizedBox(height: 10),
                      // if (_progressDropOffImage > 0 &&
                      //     model.viewridemodels?.data?.rideinfo
                      //             ?.dropoffImage !=
                      //         null)
                      //   Row(
                      //     mainAxisAlignment: MainAxisAlignment.center,
                      //     children: [
                      //       Text(
                      //           '${(_progressDropOffImage * 100).toStringAsFixed(0)}%'),
                      //     ],
                      //   ),
                      // if (model.viewridemodels?.data?.rideinfo
                      //         ?.dropoffImage ==
                      //     null)
                      //   Container(
                      //     width: MediaQuery.of(context).size.width,
                      //     height: 2,
                      //     color: const Color(0xffF7F7F7),
                      //   ),
                      // if (model.viewridemodels?.data?.rideinfo
                      //         ?.dropoffImage ==
                      //     null)
                      //   const SizedBox(
                      //     height: 10,
                      //   ),
                      //comodty

                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: 3,
                        color: const Color(0xffF7F7F7),
                      ),

                      SizedBox(height: 1.h),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              textDirection: languageCode != "ar"
                                  ? TextDirection.ltr
                                  : TextDirection.rtl,
                              text: AppLocalizations.of(context)!.vehicleDetails,
                              fontSize: 18,
                              textAlign: TextAlign.right,
                              color: ColorUtils.primaryColor,
                              fontFamily: FontUtils.balooBhaijaanRegular,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(
                              height: 1.h,
                            ),
                            Directionality(
                              textDirection: languageCode != "ar"
                                  ? TextDirection.ltr
                                  : TextDirection.rtl,
                              child: Row(
                                children: [
                                  SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width * 0.45,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        TextWidget(
                                          text: AppLocalizations.of(context)!.vehicle_name,
                                          fontSize: 13,
                                          color: const Color(0xff808080),
                                          fontFamily: FontUtils.balooBhaiRegular,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        TextWidget(
                                          text: widget.vehicleName,
                                          fontSize: 14,
                                          color: const Color(0xff001743),
                                          fontFamily: FontUtils.balooBhaiRegular,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      TextWidget(
                                        text: AppLocalizations.of(context)!.vehicle_license_plate,
                                        fontSize: 13,
                                        color: const Color(0xff808080),
                                        fontFamily: FontUtils.balooBhaiRegular,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      TextWidget(
                                        text: widget.vehiclelicense,
                                        fontSize: 14,
                                        color: const Color(0xff001743),
                                        fontFamily: FontUtils.balooBhaiRegular,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 1.5.h,
                            ),
                            Directionality(
                              textDirection: languageCode != "ar"
                                  ? TextDirection.ltr
                                  : TextDirection.rtl,
                              child: Row(
                                children: [
                                  SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width * 0.45,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        TextWidget(
                                          text: AppLocalizations.of(context)!.vehicle_id,
                                          fontSize: 13,
                                          color: const Color(0xff808080),
                                          fontFamily: FontUtils.balooBhaiRegular,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        TextWidget(
                                          text: widget.vehilceID,
                                          // "${model.viewridemodels?.data?.rideinfo?.checkoutId ?? ""}",
                                          fontSize: 14,
                                          color: const Color(0xff001743),
                                          fontFamily: FontUtils.balooBhaiRegular,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      TextWidget(
                                        text: AppLocalizations.of(context)!.bookingDate,
                                        fontSize: 13,
                                        color: const Color(0xff808080),
                                        fontFamily: FontUtils.balooBhaiRegular,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      TextWidget(
                                        text: widget.Bookingdate,
                                        // "${model.viewridemodels?.data?.rideinfo?.pickup ?? ""}",
                                        fontSize: 14,
                                        color: const Color(0xff001743),
                                        fontFamily: FontUtils.balooBhaiRegular,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 1.h),

                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: 3,
                        color: const Color(0xffF7F7F7),
                      ),

                      SizedBox(height: 1.h),
                      // model.viewridemodels?.data?.rideinfo?.materialImages
                      //             ?.isEmpty ??
                      //         true
                      //     ? SizedBox()
                      //     : Multipleimages(),

                      // materialimage != null
                      // ?
                      // Padding(
                      //   padding: const EdgeInsets.all(8.0),
                      //   child: Container(
                      //     width: MediaQuery.of(context).size.width,model.viewridemodels?.data?.rideinfo?.materialImages.length > 0 ? Multipleimages() : SizedBox(),

                      //     height: 15.h,
                      //     decoration: BoxDecoration(
                      //       color: ColorUtils.white,
                      //       border: Border.all(
                      //         width: 0.6,
                      //         color: ColorUtils.textcolor,
                      //       ),
                      //       borderRadius: const BorderRadius.all(
                      //         Radius.circular(
                      //             8.0), // Adjust the radius value as needed
                      //       ),
                      //     ),
                      //     child: Padding(
                      //       padding: EdgeInsets.all(8.0),
                      //       child: Column(
                      //           crossAxisAlignment:
                      //               CrossAxisAlignment.start,
                      //           children: [
                      //             TextWidget(
                      //               fontSize: 18,
                      //               color: ColorUtils.primaryColor,
                      //               fontFamily:
                      //                   FontUtils.balooBhaijaanRegular,
                      //               fontWeight: FontWeight.w600,
                      //               text: "Images",
                      //             ),
                      //             Expanded(
                      //               child: Row(
                      //                 children: [
                      //                   ListView.separated(
                      //                       itemBuilder: (context, index) {
                      //                         return Container(
                      //                           height: 4.h,
                      //                           width: 4.w,
                      //                           color:
                      //                               ColorUtils.alertColor,
                      //                         );
                      //                       },
                      //                       separatorBuilder:
                      //                           (context, index) {
                      //                         return SizedBox(
                      //                           height: 3.h,
                      //                         );
                      //                       },
                      //                       itemCount:
                      //                           materialimage?.length ?? 0)
                      //                 ],
                      //               ),
                      //             )
                      //           ]),
                      //     ),
                      //   ),
                      // )
                      // : SizedBox().

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              text: AppLocalizations.of(context)!.paymentSummary,
                              fontSize: 18,
                              textAlign: TextAlign.right,
                              color: ColorUtils.primaryColor,
                              fontFamily: FontUtils.balooBhaijaanRegular,
                              fontWeight: FontWeight.w600,
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Directionality(
                              textDirection: languageCode != "ar"
                                  ? TextDirection.ltr
                                  : TextDirection.rtl,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Padding(
                                    padding:
                                        const EdgeInsets.symmetric(horizontal: 5),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        TextWidget(
                                          text: AppLocalizations.of(context)!.base_fare,
                                          fontSize: 14,
                                          textAlign: TextAlign.right,
                                          color: const Color(0xff737373),
                                          fontFamily: FontUtils.balooBhaijaanRegular,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        TextWidget(
                                          text: AppLocalizations.of(context)!.std_fare,
                                          fontSize: 14,
                                          textAlign: TextAlign.right,
                                          color: const Color(0xff737373),
                                          fontFamily: FontUtils.balooBhaijaanRegular,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        TextWidget(
                                          text: AppLocalizations.of(context)!.serviceFee,
                                          fontSize: 14,
                                          textAlign: TextAlign.right,
                                          color: const Color(0xff737373),
                                          fontFamily: FontUtils.balooBhaijaanRegular,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        TextWidget(
                                          text: AppLocalizations.of(context)!.discount,
                                          fontSize: 14,
                                          textAlign: TextAlign.right,
                                          color: const Color(0xff737373),
                                          fontFamily: FontUtils.balooBhaijaanRegular,
                                          fontWeight: FontWeight.w600,
                                        )
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        const EdgeInsets.symmetric(horizontal: 5),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        TextWidget(
                                          text: "LYD ${widget.booking!.bookings!.metaData!.baseFare}",
                                          fontSize: 14,
                                          textAlign: TextAlign.right,
                                          color: const Color(0xff737373),
                                          fontFamily:
                                              FontUtils.balooBhaijaanRegular,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        TextWidget(
                                          text: "LYD ${widget.booking!.bookings!.metaData!.stdFare}",
                                          fontSize: 14,
                                          textAlign: TextAlign.right,
                                          color: const Color(0xff737373),
                                          fontFamily:
                                              FontUtils.balooBhaijaanRegular,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        TextWidget(
                                          text: "LYD ${widget.booking!.bookings!.metaData!.otherFee}",
                                          fontSize: 14,
                                          textAlign: TextAlign.right,
                                          color: const Color(0xff737373),
                                          fontFamily:
                                              FontUtils.balooBhaijaanRegular,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        TextWidget(
                                          text: "LYD ${widget.servicefee}",
                                          fontSize: 14,
                                          textAlign: TextAlign.right,
                                          color: const Color(0xff737373),
                                          fontFamily: FontUtils
                                              .balooBhaijaanRegular,
                                          fontWeight: FontWeight.w600,
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width,
                              height: 1,
                              color: const Color(0xffCAC8C1),
                            ),
                            const SizedBox(
                              height: 10,
                            ),

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Directionality(
                                  textDirection: languageCode != "ar"
                                      ? TextDirection.ltr
                                      : TextDirection.rtl,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          TextWidget(
                                            //text: AppLocalizations.of(context)!.totalFreight,
                                            text: AppLocalizations.of(context)!.total_Amount,
                                            fontSize: 2.t,
                                            color: ColorUtils.primaryColor,
                                            fontFamily: FontUtils.balooBhaiBold,
                                          ),
                                          // TextWidget(
                                          //   text: "incl",
                                          //   fontSize: 15,
                                          //   color: ColorUtils.primaryColor,
                                          //   fontFamily:
                                          //       FontUtils.balooBhaijaanRegular,
                                          //   fontWeight: FontWeight.w400,
                                          // ),
                                        ],
                                      ),
                                      TextWidget(
                                        textDirection: languageCode != "ar"
                                            ? TextDirection.ltr
                                            : TextDirection.rtl,
                                        text: "LYD ${widget.booking!.bookings!.metaData!.grandTotal}",
                                        fontSize: 2.t,
                                        textAlign: TextAlign.right,
                                        color: ColorUtils.primaryColor,
                                        fontFamily: FontUtils.balooBhaiBold,
                                      ),
                                    ],
                                  ),
                                ),
                                // const SizedBox(
                                //   height: 5,
                                // ),
                                // TextWidget(
                                //   textDirection: languageCode != "ar"
                                //       ? TextDirection.ltr
                                //       : TextDirection.rtl,
                                //   text: "loremIpsumissimplydummytextof",
                                //   fontSize: 14,
                                //   textAlign: TextAlign.right,
                                //   color: const Color(0xff808080),
                                //   fontFamily: FontUtils.balooBhaijaanRegular,
                                //   fontWeight: FontWeight.w400,
                                // ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 1.h),

                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: 3,
                        color: const Color(0xffF7F7F7),
                      ),

                      SizedBox(height: 1.h),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              text: AppLocalizations.of(context)!.paid_by,
                              fontSize: 18,
                              textAlign: TextAlign.right,
                              color: ColorUtils.primaryColor,
                              fontFamily: FontUtils.balooBhaijaanRegular,
                              fontWeight: FontWeight.w600,
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Directionality(
                              textDirection: languageCode != "ar"
                                  ? TextDirection.ltr
                                  : TextDirection.rtl,
                              child: Row(
                                children: [
                                  SvgPicture.asset(ImageUtils.moneyIcon),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  TextWidget(
                                    textDirection: languageCode != "ar"
                                        ? TextDirection.ltr
                                        : TextDirection.rtl,
                                    text: AppLocalizations.of(context)!.cash,
                                    fontSize: 15,
                                    textAlign: TextAlign.right,
                                    color: const Color(0xff808080),
                                    fontFamily: FontUtils.balooBhaiRegular,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                    ]),
              ),
            ),
          );
        });
  }
}
