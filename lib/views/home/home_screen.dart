
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/views/home/promotions.dart';
import 'package:moeen_user/views/home/select_ride.dart';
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

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  ScrollController scrollController = ScrollController();
  DraggableScrollableController draggableScrollableController = DraggableScrollableController();

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) async {
          model.getNearbyServices();
          model.getPromotions();
          model.getMyCurrentTrip();

        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return Scaffold(
            key: _key,
            drawer: const SideMenuNew(),
            backgroundColor: Colors.white,
            body: Stack(
              children: [

                //Google Map
                HomeMap(),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 5.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      FloatingActionButton.small(
                        onPressed: () => _key.currentState!.openDrawer(),
                        elevation: 2,
                        backgroundColor: ColorUtils.white,
                        child: SvgPicture.asset(ImageUtils.doubleLine, cacheColorFilter: true,),
                        shape: CircleBorder(),
                      ),

                    ],
                  ),
                ),

                /*Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    decoration: BoxDecoration(
                        color: ColorUtils.white,
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20))
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        SizedBox(height: 1.5.h,),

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
                          margin: EdgeInsets.symmetric(horizontal: 4.w),
                          decoration: BoxDecoration(
                              color: ColorUtils.containerBgColor,
                              borderRadius: BorderRadius.circular(12)
                          ),
                          child: Row(
                            children: [

                              Image.asset(Assets.carIconNew),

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

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Row(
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
                                                  fontSize: 1.5.t,
                                                  fontFamily: FontUtils.balooBhaiSemiBold
                                              ),
                                            ),
                                          ),

                                          Align(
                                              alignment: Alignment.bottomRight,
                                              child: SvgPicture.asset(Assets.rideHailingIcon, fit: BoxFit.cover, cacheColorFilter: true,)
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
                                                  fontSize: 1.5.t,
                                                  fontFamily: FontUtils.balooBhaiSemiBold
                                              ),
                                            ),
                                          ),

                                          Align(
                                              alignment: Alignment.bottomRight,
                                              child: SvgPicture.asset(Assets.towingIcon, fit: BoxFit.cover, cacheColorFilter: true,)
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
                                                  fontSize: 1.5.t,
                                                  fontFamily: FontUtils.balooBhaiSemiBold
                                              ),
                                            ),
                                          ),

                                          Align(
                                              alignment: Alignment.bottomRight,
                                              child: SvgPicture.asset(Assets.wasteDisposalIcon, fit: BoxFit.cover, cacheColorFilter: true,)
                                          ),
                                        ],
                                      ),
                                    )
                                ),
                              ),

                            ],
                          ),
                        ),

                        SizedBox(height: 1.h,),

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Row(
                            children: [

                              //Load Moving
                              Expanded(
                                flex: 2,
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
                                              "Load Moving",
                                              style: TextStyle(
                                                  color: ColorUtils.secondaryColor,
                                                  fontSize: 1.5.t,
                                                  fontFamily: FontUtils.balooBhaiSemiBold
                                              ),
                                            ),
                                          ),

                                          Align(
                                              alignment: Alignment.bottomRight,
                                              child: SvgPicture.asset(Assets.loadMovingIcon, fit: BoxFit.cover, cacheColorFilter: true,)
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
                                      //   duration: Duration(milliseconds: 300),
                                      //   curve: Curves.easeOut,
                                      // );
                                      //
                                      // await Future.delayed(Duration(milliseconds: 300));
                                      //
                                      // this.scrollController.animateTo(
                                      //   this.scrollController.position.maxScrollExtent,
                                      //   duration: Duration(milliseconds: 500),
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
                                                  fontSize: 1.5.t,
                                                  fontFamily: FontUtils.balooBhaiSemiBold
                                              ),
                                            ),
                                          ),

                                          Align(
                                              alignment: Alignment.bottomRight,
                                              child: Padding(
                                                  padding: EdgeInsets.only(bottom: 1.5.h),
                                                  child: SvgPicture.asset(Assets.greenRightArrowIcon, fit: BoxFit.cover, cacheColorFilter: true,))
                                          ),
                                        ],
                                      ),
                                    )
                                ),
                              ),

                            ],
                          ),
                        ),

                        // SizedBox(height: 3.h,),
                        //
                        // if (!model.nearbyServicesLoading && model.nearbyServices.isNotEmpty)
                        //   NearbyServices(),
                        //
                        // SizedBox(height: 3.h),
                        //
                        // if (!model.promotionLoading && model.promotion != null)
                        //   Promotions(),

                        SizedBox(height: 2.h,),

                      ],
                    ),
                  ),
                ),*/

                Align(
                  alignment: Alignment.bottomCenter,
                  child: DraggableScrollableSheet(
                    initialChildSize: 0.38, // Show 40% of screen height initially
                    minChildSize: 0.38,
                    maxChildSize: 0.92, // Can be pulled up to 90%
                    expand: false,
                    controller: draggableScrollableController,
                    snap: true,
                    shouldCloseOnMinExtent: true,
                    snapAnimationDuration: Duration(milliseconds: 100),
                    builder: (context, scrollController) {
                      // this.scrollController = scrollController;
                      return Container(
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
                        child: ListView(
                          controller: scrollController,
                          padding: EdgeInsets.zero,
                          children: [

                            SizedBox(height: 1.5.h,),

                            SelectRide(),

                            SizedBox(height: 3.h,),

                            if (!model.nearbyServicesLoading && model.nearbyServices.isNotEmpty)
                              NearbyServices(),

                            SizedBox(height: 3.h),

                            if (!model.promotionLoading && model.promotion != null)
                              Promotions(),

                            SizedBox(height: 2.h,),

                          ],
                        )
                      );
                    },
                  ),
                ),

              ],
            ),
          );
        });
  }

}
