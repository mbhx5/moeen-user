import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:moeen_user/app/locator.dart';
import 'package:moeen_user/l10n/l10n.dart';
import 'package:moeen_user/utils/api_url.dart';

import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/views/auth_management/login_screen.dart';
import 'package:moeen_user/views/notifications/my_notifications.dart';
import 'package:moeen_user/views/profile/edit_profile_screen.dart';
import 'package:moeen_user/views/profile/my_profile_screen.dart';
import 'package:moeen_user/views/scheduled_rides_management/my_scheduled_rides.dart';
import 'package:moeen_user/widgets/dialogs/file_picker_dialog.dart';
import 'package:moeen_user/widgets/text_widgets/text_widget.dart';
import 'package:provider/provider.dart';
import 'package:stacked/stacked.dart';
import '../utils/image_utils.dart';
import '../utils/color_utils.dart';
import '../utils/font_utils.dart';
import '../view_models/main_view_model.dart';
import 'modal_sheets/logout_bottom_sheet.dart';
import '../views/trips_management/my_trips.dart';
import '../views/wallet/my_wallet.dart';

class SideMenuNew extends StatefulWidget {
  const SideMenuNew({super.key});

  @override
  State<SideMenuNew> createState() => _SideMenuNewState();
}

class _SideMenuNewState extends State<SideMenuNew> {

  XFile? editProfileImageUser;

  String languageCode = "en";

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
        onViewModelReady: (model) {},
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return Container(
            width: MediaQuery.of(context).size.width * .7,
            decoration: BoxDecoration(
              color: ColorUtils.sideMenuBgColor,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(height: 6.h),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0),
                  child: Directionality(
                    textDirection: languageCode != "ar" ? TextDirection.ltr : TextDirection.rtl,
                    child: Row(
                        children: [

                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          editProfileImageUser != null ?
                          CircleAvatar(
                            radius: 30, // Image radius
                            backgroundImage: FileImage(
                              File(editProfileImageUser!.path),
                            ),
                            backgroundColor: ColorUtils.darkGrayColor,
                          ) :
                          model.prefViewModel.userDetail?.profilePic != null && model.prefViewModel.userDetail?.profilePic != "" ?
                          CircleAvatar(
                            radius: 30, // Image radius
                            backgroundImage: NetworkImage(
                              "${ApiUrls.image_base_url}/${model.prefViewModel.userDetail?.profilePic}",
                            ),
                            backgroundColor: ColorUtils.arrowcolor,
                          ) :
                          CircleAvatar(
                            radius: 30, // Image radius
                            backgroundImage: AssetImage(ImageUtils.defaultProfile),
                            backgroundColor: ColorUtils.darkGrayColor,
                          ),
                          Positioned(
                            right: 2,
                            bottom: -1,
                            child: InkWell(
                              onTap: () async {
                                showDialog(
                                  context: context,
                                  barrierDismissible: true,
                                  builder: (BuildContext context) {
                                    return FilePickerDialog(
                                      onCameraTap: () async {
                                        Navigator.pop(context);
                                        editProfileImageUser = await model.getCapturedImage(context);
                                        setState(() {});
                                        model.updateProfileImage(model.prefViewModel.userDetail!.userId!, editProfileImageUser!);
                                      },
                                      onGalleryTap: () async {
                                        Navigator.pop(context);
                                        editProfileImageUser = await model.getMaterialImage();
                                        setState(() {});
                                        model.updateProfileImage(model.prefViewModel.userDetail!.userId!, editProfileImageUser!);
                                      },
                                    );
                                  },
                                );
                              },
                              child: SvgPicture.asset(ImageUtils.pickImageIcon),
                            ),
                          )
                        ],
                      ),

                      SizedBox(width: 2.w),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: MediaQuery.of(context).size.width * 0.5,
                              child: TextWidget(
                                maxLines: 1,
                                textOverFlow: TextOverflow.ellipsis,
                                text: model.prefViewModel.userDetail?.userName ?? "No Name",
                                fontFamily: FontUtils.balooBhaiSemiBold,
                                color: ColorUtils.secondaryColor,
                                fontSize: 2.2.t,
                              ),
                            ),
                            InkWell(
                              onTap: (){
                                // Navigator.pop(context);
                                // model.navigationService.navigateTo(to: MyProfileScreen(languageCode: languageCode,));
                              },
                              child: TextWidget(
                                text: "View Profile",
                                fontFamily: FontUtils.balooBhaiRegular,
                                fontSize: 1.6.t,
                                color: ColorUtils.darkGrayColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ]),
                  ),
                ),

                SizedBox(height: 5.h),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "My Account",
                        style: TextStyle(
                            color: ColorUtils.darkGrayColor,
                            fontSize: 1.6.t,
                            fontFamily: FontUtils.balooBhaiRegular
                        ),
                      ),

                      SizedBox(height: 2.h),

                      //My Trips
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                          // model.navigationService.navigateTo(to: MyBookings());
                          model.navigationService.navigateTo(to: MyTrips());
                        },
                        child: Row(
                          children: [

                            SvgPicture.asset(ImageUtils.myTripsIcon),

                            SizedBox(width: 4.w,),

                            Expanded(
                              child: Text(
                                  "Activities",
                                style: TextStyle(
                                  color: ColorUtils.secondaryColor,
                                  fontSize: 1.8.t,
                                  fontFamily: FontUtils.balooBhaiRegular
                                ),
                              ),
                            ),

                          ],
                        ),
                      ),

                      Divider(color: ColorUtils.separatorColor, height: 3.h),

                      //Scheduled Rides
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                          model.navigationService.navigateTo(to: MyScheduledRides());
                        },
                        child: Row(
                          children: [

                            SvgPicture.asset(ImageUtils.scheduledRidesIcon),

                            SizedBox(width: 4.w,),

                            Expanded(
                              child: Text(
                                "Scheduled Rides",
                                style: TextStyle(
                                    color: ColorUtils.secondaryColor,
                                    fontSize: 1.8.t,
                                    fontFamily: FontUtils.balooBhaiRegular
                                ),
                              ),
                            ),

                          ],
                        ),
                      ),

                      Divider(color: ColorUtils.separatorColor, height: 3.h),

                      //Notifications
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                          model.navigationService.navigateTo(to: MyNotifications());
                        },
                        child: Row(
                          children: [

                            SvgPicture.asset(ImageUtils.notificationsIcon),

                            SizedBox(width: 4.w,),

                            Expanded(
                              child: Text(
                                "Notifications",
                                style: TextStyle(
                                    color: ColorUtils.secondaryColor,
                                    fontSize: 1.8.t,
                                    fontFamily: FontUtils.balooBhaiRegular
                                ),
                              ),
                            ),

                          ],
                        ),
                      ),

                      Divider(color: ColorUtils.separatorColor, height: 3.h),

                      //Wallet
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                          model.navigationService.navigateTo(to: MyWallet());
                        },
                        child: Row(
                          children: [

                            SvgPicture.asset(ImageUtils.walletIcon),

                            SizedBox(width: 4.w,),

                            Expanded(
                              child: Text(
                                "Wallet",
                                style: TextStyle(
                                    color: ColorUtils.secondaryColor,
                                    fontSize: 1.8.t,
                                    fontFamily: FontUtils.balooBhaiRegular
                                ),
                              ),
                            ),

                          ],
                        ),
                      ),

                      Divider(color: ColorUtils.separatorColor, height: 3.h),

                      SizedBox(height: 5.h),

                      //General Setting
                      Text(
                        "General Setting",
                        style: TextStyle(
                            color: ColorUtils.darkGrayColor,
                            fontSize: 1.6.t,
                            fontFamily: FontUtils.balooBhaiRegular
                        ),
                      ),

                      SizedBox(height: 2.h),

                      //Settings
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                          // model.navigationService.navigateTo(to: Settings());
                        },
                        child: Row(
                          children: [

                            SvgPicture.asset(ImageUtils.settingsIcon),

                            SizedBox(width: 4.w,),

                            Expanded(
                              child: Text(
                                "Settings",
                                style: TextStyle(
                                    color: ColorUtils.secondaryColor,
                                    fontSize: 1.8.t,
                                    fontFamily: FontUtils.balooBhaiRegular
                                ),
                              ),
                            ),

                          ],
                        ),
                      ),

                      Divider(color: ColorUtils.separatorColor, height: 3.h),

                      //Help and Support
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                          // model.navigationService.navigateTo(to: HelpAndSupport());
                        },
                        child: Row(
                          children: [

                            SvgPicture.asset(ImageUtils.helpIcon),

                            SizedBox(width: 4.w,),

                            Expanded(
                              child: Text(
                                "Help and Support",
                                style: TextStyle(
                                    color: ColorUtils.secondaryColor,
                                    fontSize: 1.8.t,
                                    fontFamily: FontUtils.balooBhaiRegular
                                ),
                              ),
                            ),

                          ],
                        ),
                      ),

                      Divider(color: ColorUtils.separatorColor, height: 3.h),

                      SizedBox(height: 5.h),

                      //Log Out
                      InkWell(
                        onTap: () {

                          showDialog(
                            context: context,
                            barrierDismissible: true,
                            builder: (BuildContext context) {
                              return LogoutBottomSheet(
                                  onYesTap: () async {
                                    model.prefViewModel.removeUserInfo();
                                    await model.prefViewModel
                                        .removeUserData();
                                    model.navigationService
                                        .navigateToRemoveUntil(
                                        to: LoginScreen());
                                  },
                              );
                            },
                          );
                        },
                        child: Row(
                          children: [

                            Container(
                              height: 10.i,
                              width: 10.i,
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: ColorUtils.white,
                                borderRadius: BorderRadius.circular(10)
                              ),
                              child: SvgPicture.asset(ImageUtils.logoutIcon),
                            ),

                            SizedBox(width: 4.w,),

                            Expanded(
                              child: Text(
                                "Log Out",
                                style: TextStyle(
                                    color: ColorUtils.errorColor,
                                    fontSize: 1.8.t,
                                    fontFamily: FontUtils.balooBhaiRegular
                                ),
                              ),
                            ),

                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 2.h),
              ],
            ),
          );
        });
  }
}
