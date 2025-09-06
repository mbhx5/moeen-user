
import 'package:flutter/material.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/views/home/promotions.dart';
import 'package:moeen_user/widgets/side_menu_new.dart';
import 'package:moeen_user/views/towing_booking_management/towing_general_information.dart';
import 'package:stacked/stacked.dart';
import '../../app/locator.dart';
import '../../utils/image_utils.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../view_models/main_view_model.dart';
import '../load_transport_management/general_info_view.dart';
import '../ride_hailing_management/ride_hailing.dart';
import 'home_map.dart';
import 'nearby_services.dart';

class SelectRide extends StatelessWidget {
  const SelectRide({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) async {
        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                Container(
                  width: 10.w,
                  height: 5,
                  decoration: BoxDecoration(
                      color: ColorUtils.containerBgColor,
                      borderRadius: BorderRadius.circular(20)
                  ),
                ),

                SizedBox(height: 2.h,),

                Container(
                  width: double.infinity,
                  height: 5.5.h,
                  decoration: BoxDecoration(
                      color: ColorUtils.containerBgColor,
                      borderRadius: BorderRadius.circular(12)
                  ),
                  child: Row(
                    children: [

                      Image.asset(ImageUtils.carIconNew, height: 4.h,),

                      SizedBox(width: 2.w),

                      Expanded(
                          child: InkWell(
                            onTap: (){
                              model.navigationService.navigateTo(to: RideHailing());
                            },
                            child: Text(
                              "where to??",
                              style: TextStyle(
                                  fontFamily: FontUtils.balooBhaiRegular,
                                  fontSize: 1.5.t,
                                  color: ColorUtils.secondaryColor
                              ),
                            ),
                          )
                      ),

                      Container(
                        width: 2,
                        height: 2.5.h,
                        margin: EdgeInsets.symmetric(horizontal: 4.w),
                        decoration: BoxDecoration(
                            color: ColorUtils.lightGrayColor,
                            borderRadius: BorderRadius.circular(20)
                        ),
                      ),

                      InkWell(
                        onTap: (){},
                        child: Text(
                          "Map",
                          style: TextStyle(
                              color: ColorUtils.secondaryColor,
                              fontSize: 1.5.t,
                              fontFamily: FontUtils.balooBhaiRegular
                          ),
                        ),
                      ),

                      SizedBox(width: 5.w),

                    ],
                  ),
                ),

                SizedBox(height: 2.h,),

                Row(
                  children: [

                    //Ride-Hailing
                    Expanded(
                      child: InkWell(
                          onTap: (){
                            model.navigationService.navigateTo(to: RideHailing());
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            height: 12.h,
                            decoration: BoxDecoration(
                              color: ColorUtils.containerBgColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Stack(
                              children: [

                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.2.h),
                                  child: Text(
                                    "Ride-Hailing",
                                    style: TextStyle(
                                        color: ColorUtils.secondaryColor,
                                        fontSize: 1.6.t,
                                        fontFamily: FontUtils.balooBhaiSemiBold
                                    ),
                                  ),
                                ),

                                Align(
                                    alignment: Alignment.bottomRight,
                                    child: Image.asset(ImageUtils.rideHailingIcon, fit: BoxFit.cover, height: 7.h,)
                                ),
                              ],
                            ),
                          )
                      ),
                    ),

                    SizedBox(width: 2.w),

                    //Towing
                    Expanded(
                      child: InkWell(
                          onTap: (){
                            model.navigationService.navigateTo(to: TowingGeneralInformation());
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            height: 12.h,
                            decoration: BoxDecoration(
                              color: ColorUtils.containerBgColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Stack(
                              children: [

                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.2.h),
                                  child: Text(
                                    "Towing",
                                    style: TextStyle(
                                        color: ColorUtils.secondaryColor,
                                        fontSize: 1.6.t,
                                        fontFamily: FontUtils.balooBhaiSemiBold
                                    ),
                                  ),
                                ),

                                Align(
                                    alignment: Alignment.bottomRight,
                                    child: Image.asset(ImageUtils.towingIcon, fit: BoxFit.cover, height: 8.h,)
                                ),
                              ],
                            ),
                          )
                      ),
                    ),

                    SizedBox(width: 2.w),

                    //Waste Disposal
                    Expanded(
                      child: InkWell(
                          onTap: (){},
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            height: 12.h,
                            decoration: BoxDecoration(
                              color: ColorUtils.containerBgColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Stack(
                              children: [

                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.2.h),
                                  child: Text(
                                    "Waste\nDisposal ",
                                    style: TextStyle(
                                        color: ColorUtils.secondaryColor,
                                        fontSize: 1.6.t,
                                        fontFamily: FontUtils.balooBhaiSemiBold
                                    ),
                                  ),
                                ),

                                Align(
                                    alignment: Alignment.bottomRight,
                                    child: Image.asset(ImageUtils.wasteDisposalIcon, fit: BoxFit.cover, height: 8.h,)
                                ),
                              ],
                            ),
                          )
                      ),
                    ),

                  ],
                ),

                SizedBox(height: 1.h,),

                Row(
                  children: [

                    //Load Moving
                    Expanded(
                      flex: 2,
                      child: InkWell(
                          onTap: (){
                            model.navigationService.navigateTo(to: GeneralInfoView());
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            height: 12.h,
                            decoration: BoxDecoration(
                              color: ColorUtils.containerBgColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Stack(
                              children: [

                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.5.h),
                                  child: Text(
                                    "Load Moving",
                                    style: TextStyle(
                                        color: ColorUtils.secondaryColor,
                                        fontSize: 1.6.t,
                                        fontFamily: FontUtils.balooBhaiSemiBold
                                    ),
                                  ),
                                ),

                                Align(
                                    alignment: Alignment.bottomRight,
                                    child: Image.asset(ImageUtils.loadMovingIcon, fit: BoxFit.cover, height: 9.h,)
                                ),
                              ],
                            ),
                          )
                      ),
                    ),

                    SizedBox(width: 2.w),

                    //All services
                    Expanded(
                      flex: 1,
                      child: InkWell(
                          onTap: () async{
                            // await draggableScrollableController.animateTo(
                            //   0.92,
                            //   duration: Duration(milliseconds: 100),
                            //   curve: Curves.easeOut,
                            // );

                            // this.scrollController.animateTo(
                            //   this.scrollController.position.maxScrollExtent,
                            //   duration: Duration(milliseconds: 300),
                            //   curve: Curves.easeOut,
                            // );
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            height: 12.h,
                            decoration: BoxDecoration(
                              color: ColorUtils.darkBlueColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Stack(
                              children: [

                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.2.h),
                                  child: Text(
                                    "All\nservices",
                                    style: TextStyle(
                                        color: ColorUtils.white,
                                        fontSize: 1.6.t,
                                        fontFamily: FontUtils.balooBhaiSemiBold
                                    ),
                                  ),
                                ),

                                Align(
                                    alignment: Alignment.bottomRight,
                                    child: Padding(
                                        padding: EdgeInsets.only(bottom: 1.5.h),
                                        child: Image.asset(ImageUtils.greenRightArrowIcon, fit: BoxFit.cover, height: 5.h,)
                                    )
                                ),
                              ],
                            ),
                          )
                      ),
                    ),

                  ],
                ),

              ],
            ),
          );
        });
  }
}

