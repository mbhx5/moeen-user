import 'package:flutter/material.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:stacked/stacked.dart';

import '../../app/locator.dart';
import '../../utils/image_utils.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../view_models/main_view_model.dart';
import '../../widgets/appbar_widget.dart';
import '../../widgets/custom_buttons/custom_button.dart';
import '../../widgets/profile_widget.dart';
import '../../widgets/text_widgets/textLocalizationWidget.dart';
import '../../widgets/text_widgets/text_widget.dart';
import 'change_password_screen.dart';
import 'edit_profile_screen.dart';

class MyProfileScreen extends StatelessWidget {
  final String languageCode;
  const MyProfileScreen({super.key, required this.languageCode});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) {},
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return Scaffold(
            backgroundColor: ColorUtils.bgColor,
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(8.h),
              child: Padding(
                padding: EdgeInsets.only(top: 4.h),
                child: const AppBarWidget(
                  text: "",
                ),
              ),
            ),
            bottomNavigationBar: Padding(
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 12),
              child: CustomButton(
                buttonName: AppLocalizations.of(context)!.editProfile,
                onPressed: () {
                  model.navigationService
                      .navigateTo(to: const ProfileEditScreen());
                },
              ),
            ),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                    child: Row(
                      children: [
                        model.prefViewModel.userDetail?.profilePic != "" &&
                                model.prefViewModel.userDetail?.profilePic !=
                                    null
                            ? CircleAvatar(
                                radius: 40, // Image radius
                                backgroundImage: NetworkImage(
                                  model.prefViewModel.userDetail?.profilePic ??
                                      "",
                                ),
                              )
                            : const CircleAvatar(
                                radius: 40, // Image radius
                                backgroundImage: AssetImage(
                                  ImageUtils.defaultProfile,
                                ),
                              ),
                        const SizedBox(
                          width: 20,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              text: model.prefViewModel.userDetail?.userName ?? "No Name",
                              fontWeight: FontWeight.w600,
                              fontFamily: FontUtils.balooBhaijaanBold,
                              color: ColorUtils.primaryColor,
                              fontSize: 3.t,
                            ),
                            TextWidget(
                              text:
                                  "${model.prefViewModel.userDetail?.phoneCode ?? ""} ${model.prefViewModel.userDetail?.mobno ?? ""}",
                              fontWeight: FontWeight.w400,
                              fontFamily: FontUtils.balooBhaiRegular,
                              color: const Color(0xff808080),
                              fontSize: 2.t,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 1.h),

                  Container(
                    height: 70,
                    color: const Color(0xffE5FCF2),
                    child: Center(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          const SizedBox(),
                          const SizedBox(),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const SizedBox(
                                height: 10,
                              ),
                              TextWidget(
                                text: "0",
                                fontWeight: FontWeight.w600,
                                color: Color(0xff001743),
                                fontSize: 2.t,
                                fontFamily: FontUtils.balooBhaijaanBold,
                              ),
                              TextWidget(
                                text:
                                    AppLocalizations.of(context)!.totalBookings,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xff9DAAC6),
                                fontSize: 1.5.t,
                                fontFamily: FontUtils.balooBhaiRegular,
                              ),
                            ],
                          ),
                          Container(
                            height: 40,
                            width: 1,
                            color: const Color(0xffEDEDED),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const SizedBox(
                                height: 10,
                              ),
                              TextWidget(
                                text: "\$0",
                                fontWeight: FontWeight.w600,
                                color: Color(0xff001743),
                                fontSize: 2.t,
                                fontFamily: FontUtils.balooBhaijaanBold,
                              ),
                              TextWidget(
                                text:
                                    AppLocalizations.of(context)!.totalSpending,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xff9DAAC6),
                                fontSize: 1.5.t,
                                fontFamily: FontUtils.balooBhaiRegular,
                              ),
                            ],
                          ),
                          Container(
                            height: 40,
                            width: 1,
                            color: const Color(0xffEDEDED),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const SizedBox(
                                height: 10,
                              ),
                              TextWidget(
                                text: "2",
                                fontWeight: FontWeight.w600,
                                color: Color(0xff001743),
                                fontSize: 2.t,
                                fontFamily: FontUtils.balooBhaijaanBold,
                              ),
                              TextWidget(
                                text: AppLocalizations.of(context)!.fromYears,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xff9DAAC6),
                                fontSize: 1.5.t,
                                fontFamily: FontUtils.balooBhaiRegular,
                              ),
                            ],
                          ),
                          const SizedBox(),
                          const SizedBox(),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 3.h),

                  Padding(
                    // ignore: prefer_const_constructors
                    padding: EdgeInsets.all(10.0),
                    child: TextLocalizationWidget(
                      fontFamily: FontUtils.balooBhaiRegular,
                      text: AppLocalizations.of(context)!.accountSettings,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xff091F4A),
                      fontSize: 1.8.t,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 12.0, right: 12),
                    child: Directionality(
                      textDirection: languageCode != "ar"
                          ? TextDirection.ltr
                          : TextDirection.rtl,
                      child: Column(
                        children: [
                          ProfileWidget(
                            onButtonTap: () {
                              // Navigator.push(
                              //     context,
                              //     PageTransition(
                              //         alignment: Alignment.center,
                              //         type: PageTransitionType.fade,
                              //         child: const UpdateNameScreen()));
                            },
                            textType: AppLocalizations.of(context)!.name,
                            text:
                                model.prefViewModel.userDetail?.userName ?? "",
                            image: ImageUtils.iconsPersonIcon,
                          ),
                          ProfileWidget(
                            onButtonTap: () {},
                            textType: AppLocalizations.of(context)!.email,
                            text: model.prefViewModel.userDetail?.emailid ?? "",
                            verified: true,
                            image: ImageUtils.smsIcons,
                          ),
                          ProfileWidget(
                            onButtonTap: () {},
                            textType:
                                AppLocalizations.of(context)!.mobileNumber,
                            text:
                                "${model.prefViewModel.userDetail?.phoneCode ?? ""} ${model.prefViewModel.userDetail?.mobno ?? ""}",
                            image: ImageUtils.mobileIcon,
                          ),
                          ProfileWidget(
                            textType: AppLocalizations.of(context)!.gender,
                            text: model.prefViewModel.userDetail?.gender == "1"
                                ? "Male"
                                : "Female",
                            image: ImageUtils.genderIcon,
                          ),
                          ProfileWidget(
                            onButtonTap: () {
                              model.navigationService
                                  .navigateTo(to: const ChangePasswordScreen());
                            },
                            textType:
                                AppLocalizations.of(context)!.changePassword,
                            text: "*******************",
                            image: ImageUtils.iconsLock,
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        });
  }
}
