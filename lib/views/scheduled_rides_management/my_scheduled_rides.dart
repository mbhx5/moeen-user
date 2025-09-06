
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:moeen_user/models/trip_list_model.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/functions.dart';
import 'package:moeen_user/widgets/horizontal_calendar.dart';
import 'package:moeen_user/widgets/loader.dart';
import 'package:stacked/stacked.dart';

import '../../app/locator.dart';
import '../../models/trip_detail_model.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../view_models/main_view_model.dart';
import '../../widgets/custom_buttons/outline_button.dart';
import '../../widgets/empty_placeholder.dart';
import '../../widgets/material_images_carousel.dart';
import '../../widgets/modal_sheets/booking_cancel_bottom_sheet.dart';
import '../../widgets/text_widgets/text_widget.dart';

class MyScheduledRides extends StatefulWidget {
  const MyScheduledRides({super.key});

  @override
  State<MyScheduledRides> createState() => _MyScheduledRidesState();
}

class _MyScheduledRidesState extends State<MyScheduledRides> {

  String? currentDate;

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
      viewModelBuilder: () => locator<MainViewModel>(),
      disposeViewModel: false,
      onViewModelReady: (model) async{
        currentDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
        await model.getScheduledBookings(currentDate!, "pending");
      },
      builder: (context, model, child) => Scaffold(
        backgroundColor: ColorUtils.white,
        appBar: PreferredSize(
            preferredSize: Size.fromHeight(kToolbarHeight + .5.h),
            child: AppBar(
              elevation: 0,
              backgroundColor: ColorUtils.white,
              automaticallyImplyLeading: false,
              centerTitle: true,
              title: Text(
                "Scheduled Rides",
                style: TextStyle(
                    color: ColorUtils.secondaryColor,
                    fontFamily: FontUtils.balooBhaiSemiBold,
                    fontSize: 2.2.t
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
        body: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              HorizontalCalendar(
                onDateSelected: (selectedDate) async{
                  print("You selected: ${DateFormat('dd-MM-yyyy').format(selectedDate)}");
                  currentDate = DateFormat('dd-MM-yyyy').format(selectedDate);
                  await model.getScheduledBookings(currentDate!, "pending");
                },
              ),

              SizedBox(height: 2.h),

              Expanded(
                child:  model.scheduledBookingsLoading ?
                Loader() :
                model.myScheduledBookings!.data!.isEmpty ?
                Center(child: EmptyPlaceholder(message: "No scheduled rides yet")) :
                ListView.separated(
                  physics: const ClampingScrollPhysics(),
                  itemCount: model.myScheduledBookings!.data!.length,
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  itemBuilder: (context, index) {

                    Data booking = model.myScheduledBookings!.data![index];

                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
                      decoration: BoxDecoration(
                          color: ColorUtils.bgColor,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: ColorUtils.outlineColor,
                          )
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [

                          SizedBox(height: .5.h,),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [

                              Text(
                                  "${DateFormat("dd/MM/yyyy").format(DateFormat("yyyy-MM-dd").parse(booking.bookingDate!))} ${model.formatUtcTimeToLocalAmPm(booking.bookingTime!)}",
                                  style: TextStyle(
                                    fontSize: 1.8.t,
                                    color: ColorUtils.darkGrayColor,
                                    fontFamily: FontUtils.balooBhaiRegular,
                                  )
                              ),

                            ],
                          ),

                          SizedBox(height: .5.h,),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "${booking.bookingType.toString().capitalizeFirst()}",
                                style: TextStyle(
                                  fontSize: 2.t,
                                  color: ColorUtils.secondaryColor,
                                  fontFamily: FontUtils.balooBhaiSemiBold,
                                ),
                              ),

                              Text(
                                "${booking.totalAmount} LYD",
                                style: TextStyle(
                                  fontSize: 2.t,
                                  color: ColorUtils.secondaryColor,
                                  fontFamily: FontUtils.balooBhaiSemiBold,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 1.h,),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Column(
                                children: [

                                  Icon(CupertinoIcons.placemark, size: 5.i,),

                                  Container(
                                    color: ColorUtils.separatorColor,
                                    width: 2,
                                    height: 5.h,
                                  ),
                                ],
                              ),

                              SizedBox(width: 2.w),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [

                                    TextWidget(
                                      text: "${booking.pickupAddr}",
                                      color: ColorUtils.secondaryColor,
                                      fontSize: 1.7.t,
                                      fontFamily: FontUtils.balooBhaiRegular,
                                      textOverFlow: TextOverflow.ellipsis,
                                      maxLines: 2,
                                    ),

                                    TextWidget(
                                      text: "Pick up Point",
                                      color: ColorUtils.darkGrayColor,
                                      fontSize: 1.5.t,
                                      fontFamily: FontUtils.balooBhaiRegular,
                                    ),
                                  ],
                                ),
                              ),

                            ],
                          ),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Icon(Icons.my_location, size: 5.i,),

                              SizedBox(width: 2.w),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [


                                    TextWidget(
                                      text: "${booking.destAddr}",
                                      color: ColorUtils.secondaryColor,
                                      fontSize: 1.7.t,
                                      fontFamily: FontUtils.balooBhaiRegular,
                                      textOverFlow: TextOverflow.ellipsis,
                                      maxLines: 2,
                                    ),

                                    TextWidget(
                                      text: "Destination",
                                      color: ColorUtils.darkGrayColor,
                                      fontSize: 1.5.t,
                                      fontFamily: FontUtils.balooBhaiRegular,
                                    ),
                                  ],
                                ),
                              ),

                            ],
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              InkWell(
                                onTap: () async{
                                  showModalBottomSheet(
                                      context: context,
                                      backgroundColor: ColorUtils.white,
                                      isDismissible: true,
                                      enableDrag: true,
                                      showDragHandle: true,
                                      isScrollControlled: true,
                                      builder: (context) {
                                        return BookingCancelBottomSheet(
                                          bookingId: booking.id,
                                          source: booking.pickupAddr!,
                                          destination: booking.destAddr!,
                                        );
                                      });
                                },
                                borderRadius: BorderRadius.circular(10),
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: .5.h),
                                  decoration: BoxDecoration(
                                      color: ColorUtils.transparent,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: ColorUtils.buttonColor,
                                        width: 1,
                                      )
                                  ),
                                  child: Center(
                                    child: model.isCancelLoading ?
                                    LoadingAnimationWidget.beat(
                                      color: ColorUtils.secondaryColor,
                                      size: 5.i,
                                    ) :
                                    Text(
                                      "Cancel",
                                      style: TextStyle(
                                          fontFamily: FontUtils.balooBhaijaanRegular,
                                          fontSize: 1.8.t,
                                          color: ColorUtils.buttonColor
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                            ],
                          ),

                          SizedBox(height: 1.h,),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 1.h);
                  },
                ),
              ),

              SizedBox(height: 2.h),

            ]),
      ),
    );
  }
}


