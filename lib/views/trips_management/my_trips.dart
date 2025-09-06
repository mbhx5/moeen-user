import 'package:flutter/material.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/widgets/empty_placeholder.dart';
import 'package:moeen_user/widgets/loader.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';
import 'package:stacked/stacked.dart';

import '../../app/locator.dart';
import '../../utils/image_utils.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../view_models/main_view_model.dart';
import '../../widgets/modal_sheets/NodataFound.dart';
import '../../widgets/modal_sheets/trips_filter_bottom_sheet.dart';
import '../../widgets/text_widgets/PickupDropupWidget.dart';
import 'collect_cash.dart';

class MyTrips extends StatefulWidget {
  const MyTrips({super.key});

  @override
  State<MyTrips> createState() => _MyTripsState();
}

class _MyTripsState extends State<MyTrips> {
  String languageCode = "en";
  final RefreshController _refreshController = RefreshController(initialRefresh: false); // RefreshController

  double driverRating = 0;

  @override
  void didChangeDependencies() {
    Locale myLocale = Localizations.localeOf(context);
    languageCode = myLocale.languageCode;
    super.didChangeDependencies();
  }

  // Refresh Function
  void _onRefresh() async {
    await Future.delayed(Duration(seconds: 1));
    locator<MainViewModel>().getMyTrips();
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {
    await Future.delayed(Duration(seconds: 1));
    _refreshController.loadComplete();
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
      onViewModelReady: (model) async {
        model.getMyTrips();

        model.scrollController.addListener(() {
          if (model.scrollController.position.pixels >=
              model.scrollController.position.maxScrollExtent - 200 &&
              !model.isPaginating &&
              model.hasMoreData) {
            model.getMyTrips(loadMore: true);
          }
        });
      },
      viewModelBuilder: () => locator<MainViewModel>(),
      disposeViewModel: false,
      builder: (context, model, child) {
        return Scaffold(
          backgroundColor: ColorUtils.bgColor,
            appBar: PreferredSize(
                preferredSize: Size.fromHeight(kToolbarHeight + .5.h),
                child: AppBar(
                  elevation: 0,
                  backgroundColor: ColorUtils.bgColor,
                  automaticallyImplyLeading: false,
                  centerTitle: true,
                  title: Text(
                    "My Trips",
                    style: TextStyle(
                        color: ColorUtils.secondaryColor,
                        fontFamily: FontUtils.balooBhaiSemiBold,
                        fontSize: 2.5.t
                    ),
                  ),
                  leading: Padding(
                    padding: EdgeInsets.only(left: 4.w), // adjust as needed
                    child: InkWell(
                      onTap: () => model.navigationService.navigateBack(),
                      borderRadius: BorderRadius.circular(30),
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: ColorUtils.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            )
                          ],
                        ),
                        child: Icon(Icons.arrow_back_rounded, size: 5.i, color: ColorUtils.secondaryColor),
                      ),
                    ),
                  ),

                )
            ),
          body: SmartRefresher(
            controller: _refreshController,
            onRefresh: _onRefresh,
            onLoading: _onLoading,
            child: Column(
              children: [

                Padding(
                  padding: EdgeInsets.only(left: 4.w, right: 2.5.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            "Latest Trips",
                            style: TextStyle(
                                color: ColorUtils.secondaryColor,
                                fontFamily: FontUtils.balooBhaiSemiBold,
                                fontSize: 2.t
                            ),
                          ),

                          RichText(
                            textAlign: TextAlign.start,
                            text: TextSpan(
                              children: [

                                TextSpan(
                                    text: "Last Update ",
                                    style: TextStyle(
                                      fontSize: 1.8.t,
                                      fontFamily: FontUtils.balooBhaiRegular,
                                      color: ColorUtils.secondaryColor,
                                    )
                                ),

                                TextSpan(
                                    text: "${DateFormat("yyyy-MM-dd").format(DateTime.now())}",
                                    style: TextStyle(
                                      fontSize: 1.8.t,
                                      fontFamily: FontUtils.balooBhaiRegular,
                                      color: ColorUtils.darkGrayColor,
                                    )
                                ),

                              ],
                            ),
                          ),

                        ],
                      ),

                      IconButton(
                          onPressed: (){
                            showModalBottomSheet(
                              context: context,
                              backgroundColor: ColorUtils.bgColor,
                              isScrollControlled: true,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                              ),
                              builder: (context) {
                                return TripsFilterBottomSheet();
                              },
                            );
                          },
                          constraints: BoxConstraints(),
                          icon: SvgPicture.asset(ImageUtils.filterIcon),
                      ),

                    ],
                  ),
                ),

                Expanded(
                  child: model.tripsLoading
                      ? Center(child: Loader())
                      : model.tripModel!.data!.isEmpty
                      ? Center(child: EmptyPlaceholder(message: "Looks like you don't have any trips yet."))
                      : ListView.separated(
                    controller: model.scrollController,
                    physics: const ClampingScrollPhysics(),
                    padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 4.w),
                    itemCount: model.tripModel!.data!.length + (model.isPaginating ? 1 : 0),
                    itemBuilder: (context, index) {

                      if (index == model.tripModel!.data!.length) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 2.h),
                          child: Center(child: Loader()),
                        );
                      }

                      var trip = model.tripModel!.data![index];
                      return InkWell(
                        onTap: (){

                          model.navigationService.navigateTo(to: CollectCash(tripId: trip.id));

                          /*model.navigationService.navigateTo(to:  BookingDetailsNew(
                            displayname:"LYD ${job.bookings!.metaData?.total ?? ""}" ,
                            pickupadd: "${job.bookings!.pickupAddr ?? ""}",
                            dropoff: "${job.bookings!.destAddr ?? ""}",
                            Total:"LYD ${job.bookings!.metaData?.total ?? ""}" ,
                            ridestatus: "${job.bookings!.metaData?.rideStatus}",
                            pickname: "${job.userInfo?.userName}" ,
                            Contactnum:"${job.userInfo?.userMobile}" ,
                            Bookingdate:"${job.bookings!.metaData?.journeyDate ?? ""}"  ,
                            vehicleName: "${job.userInfo?.vehicleMakeName ?? '--'} ",
                            vehiclelicense:  "${job.userInfo?.vehicleLicensePlate  ?? '--'} ",
                            vehilceID: "${job.userInfo?.vehicleTypeId ?? '--'}  " ,
                            base:"${job.bookings!.metaData?.baseFare ?? ""}"  ,
                            totalcharger: "0",
                            servicefee: "0",
                            vat: "0",
                            // totalcharger: "${vehicle.bookings!.metaData?.taxTotal ?? ""}",
                            // servicefee:"${vehicle.bookings!.metaData?.serviceFee ?? ""}",
                            // vat:"${vehicle.bookings!.metaData?.vat ?? ""}",
                            std:"${job.bookings!.metaData?.stdFare ?? ""}"  ,
                            deslat:  double.tryParse(job.bookings!.metaData?.destLat ?? "0.0") ?? 0.0,
                            deslong:double.tryParse(job.bookings!.metaData?.destLong ?? "0.0") ?? 0.0,
                            sourcelat:double.tryParse(job.bookings!.metaData?.sourceLat ?? "0.0") ?? 0.0,
                            sourcelong:  double.tryParse(job.bookings!.metaData?.sourceLong ?? "0.0") ?? 0.0,
                            drivername: "${job.userInfo?.driverName ?? '--'}",
                            driverPhonenum:"${job.userInfo?.driverMobile ?? '--'}",
                            driverid:"${job.userInfo?.driverId ?? '--'}",
                            booking: job,
                          ));*/
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          decoration: BoxDecoration(
                              color: ColorUtils.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: ColorUtils.separatorColor,
                              )
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              SizedBox(height: 2.h),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [

                                  Text(
                                      // "${job.bookings!.metaData?.journeyDate}",
                                      "${DateFormat("MM/dd/yyyy").format(DateFormat("yyyy-MM-dd").parse(trip.bookingDate!))} ${DateFormat("hh:mm aa").format(DateFormat("hh:mm:ss").parse(trip.bookingTime!))}",
                                      style: TextStyle(
                                        fontSize: 2.t,
                                        color: ColorUtils.darkGrayColor,
                                        fontFamily: FontUtils.balooBhaiRegular,
                                      )
                                  ),

                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: .5.h), // Adjust padding as needed
                                      decoration: BoxDecoration(
                                        color: (trip.status == "complete")
                                            ? ColorUtils.primaryColor // Color when rideStatus is 'Completed'
                                            : (trip.status == 'ongoing')
                                            ? ColorUtils.orangetext // Color when rideStatus is 'Ongoing'
                                            : (trip.status == 'cancel')
                                            ? ColorUtils.white // Color when rideStatus is 'Cancelled'
                                            : (trip.status == 'arrived')
                                            ? ColorUtils.lighBlue // Color when rideStatus is 'Arrived'
                                            : (trip.status == 'start')
                                            ? ColorUtils.lighBlue // Color when rideStatus is 'Start'
                                            : (trip.status == null)
                                            ? ColorUtils.lightorangetext // Color when rideStatus is null
                                            : ColorUtils.transparent,
                                        borderRadius: BorderRadius.circular(8), // Same border radius as the button
                                      ),
                                      child: Text(
                                        "${model.bookingStatusMap[trip.status] ?? 'Unknown'}",
                                        style: TextStyle(
                                            color: (trip.status == "complete")
                                                ? ColorUtils.lightgreen // Text color when rideStatus is 'Completed'
                                                : (trip.status == 'ongoing')
                                                ? ColorUtils.lightorangetext // Text color when rideStatus is 'Ongoing'
                                                : (trip.status == 'cancel')
                                                ? ColorUtils.darkredRed // Text color when rideStatus is 'Cancelled'
                                                : (trip.status == 'arrived')
                                                ? ColorUtils.black // Text color when rideStatus is 'Arrived'
                                                : (trip.status == 'start')
                                                ? ColorUtils.blueText // Text color when rideStatus is 'Start'
                                                : ColorUtils.transparent,
                                            fontSize: 1.6.t,
                                            fontFamily: FontUtils.balooBhaiRegular
                                        ),
                                      ),
                                    ),
                                  ),

                                ],
                              ),

                              SizedBox(height: 2.h),

                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [

                                  Expanded(
                                    child: PickDropWidget(
                                      address: "${trip.pickupAddr}",
                                      address1: "${trip.destAddr}",
                                    ),
                                  ),

                                  SizedBox(width: 4.w,),

                                  Container(
                                    padding: EdgeInsets.symmetric(vertical: .8.h, horizontal: 3.w),
                                    decoration: BoxDecoration(
                                        color: ColorUtils.white,
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: ColorUtils.separatorColor,
                                        )
                                    ),
                                    child: Text(
                                      "${trip.totalAmount} LYD",
                                      style: TextStyle(
                                          color: ColorUtils.secondaryColor,
                                          fontFamily: FontUtils.balooBhaiRegular,
                                          fontSize: 1.8.t,
                                          height: 1
                                      ),
                                    ),
                                  ),

                                ],
                              ),

                              SizedBox(height: 2.h),

                            ],
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(height: 1.h);
                    },
                  ),
                ),
              ],
            ),
          )
        );
      },
    );
  }
}
