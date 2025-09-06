import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:stacked/stacked.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';
import '../../../widgets/modal_sheets/select_simple_string_sheet.dart';
import '../../app/locator.dart';
import '../../utils/image_utils.dart';
import '../../utils/color_utils.dart';
import '../../utils/constants.dart';
import '../../utils/font_utils.dart';
import '../../view_models/main_view_model.dart';
import '../../widgets/appbar_widget.dart';
import '../../widgets/custom_buttons/custom_button.dart';
import '../../widgets/custom_text_fields/custom_mobile_controller.dart';
import '../../widgets/custom_text_fields/custom_text_field_icons.dart';
import '../../widgets/decoration_widget/custom_icon_button_no_padding.dart';
import '../../widgets/text_widgets/textLocalizationWidget.dart';

class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {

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
        onViewModelReady: (model) {
          model.editProfileImageUser = null;

          model.fullNameControllerEditProfilrScreen.text =
              model.prefViewModel.userDetail?.userName ?? "";
          model.emailControllerEditProfileScreen.text =
              model.prefViewModel.userDetail?.emailid ?? "";
          model.mobileNumberControllerEditProfileScreen.text =
              model.prefViewModel.userDetail?.mobno ?? "";
          model.countryControllerEditProfileScreen.text =
              model.prefViewModel.userDetail?.phoneCode ?? "";
          model.genderId =
              int.parse(model.prefViewModel.userDetail?.gender ?? "0");
          if (model.prefViewModel.userDetail?.gender == "1") {
            model.genderControllerEditProfileScreen.text = "Male";
          } else if (model.prefViewModel.userDetail?.gender == "0") {
            model.genderControllerEditProfileScreen.text = "Female";
          }
        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return GestureDetector(
            onTap: () => context.unFocus(),
            child: Scaffold(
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
                padding:
                    const EdgeInsets.symmetric(vertical: 30, horizontal: 12),
                child: CustomButton(
                  buttonName: AppLocalizations.of(context)!.update,
                  onPressed: () {
                    model.validateEditProfileFields();
                  },
                ),
              ),
              backgroundColor: ColorUtils.bgColor,
              body: SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                  child: Form(
                    key: model.formKeyEditProfile,
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextLocalizationWidget(
                              text: AppLocalizations.of(context)!.editProfile,
                              fontSize: 24,
                              fontFamily: FontUtils.balooBhaiBold,
                              fontWeight: FontWeight.w700,
                              color: ColorUtils.primaryColor),
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            model.editProfileImageUser != null
                                ? CircleAvatar(
                                    radius: 70, // Image radius
                                    backgroundImage: FileImage(
                                      model.editProfileImageUser!,
                                    ),
                                  )
                                : model.prefViewModel.userDetail?.profilePic !=
                                            "" &&
                                        model.prefViewModel.userDetail
                                                ?.profilePic !=
                                            null
                                    ? CircleAvatar(
                                        radius: 70, // Image radius
                                        backgroundImage: NetworkImage(
                                          model.prefViewModel.userDetail
                                                  ?.profilePic ??
                                              "",
                                        ),
                                      )
                                    : const CircleAvatar(
                                        radius: 70, // Image radius
                                        backgroundImage: AssetImage(
                                          ImageUtils.defaultProfile,
                                        ),
                                      ),
                            Positioned(
                              right: 5,
                              bottom: 1,
                              child: GestureDetector(
                                onTap: () async {
                                  File? imageFile =
                                      await model.getImageAskIfCamOrGallery(
                                          context, false);
                                  if (imageFile != null) {
                                    model.editProfileImageUser = imageFile;
                                  }
                                  model.notifyListeners();
                                },
                                child: Container(
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: ColorUtils.primaryColor,
                                  ),
                                  child: const Icon(
                                    Icons.add,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 4.h,
                        ),
                        CustomTextFieldWithIcons(
                          maxLength: 20,
                          textController:
                              model.fullNameControllerEditProfilrScreen,
                          focusNode: model.fullNameFocusEPScreen,
                          hintText: "Full Name",
                          textInputType: TextInputType.text,
                          textInputAction: TextInputAction.done,
                          textCapitalization: TextCapitalization.words,
                          textInputFormatter: [
                            FilteringTextInputFormatter.allow(
                                RegExp(r'[a-zA-Z ]'))
                          ],
                          prefixIcon1: SvgPicture.asset(
                            ImageUtils.iconsAvatar,
                          ),
                          validator: (value) {
                            if (model.fullNameControllerEditProfilrScreen.text
                                .isEmpty) {
                              return "Enter Full Name";
                            }
                            return null;
                          },
                        ),
                        SizedBox(
                          height: 3.h,
                        ),
                        CustomTextFieldWithIcons(
                          isReadOnly: true,
                          textController:
                              model.emailControllerEditProfileScreen,
                          focusNode: model.emailFocusEPScreen,
                          hintText: "johndoe@gmail.com",
                          textInputType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.done,
                          textCapitalization: TextCapitalization.none,
                          validator: (value) {
                            return model.validateEditProfileEmail();
                          },
                          prefixIcon1:
                              SvgPicture.asset(ImageUtils.iconsMessageIcon),
                        ),
                        SizedBox(
                          height: 3.h,
                        ),
                        CustomMobileNumberTextField(
                          returnValue: (value) {
                            model.countryControllerEditProfileScreen.text =
                                value;
                          },
                          codeController:
                              model.countryControllerEditProfileScreen,
                          numberController:
                              model.mobileNumberControllerEditProfileScreen,
                          hintText: "XXX-XXXX",
                          textInputType: TextInputType.number,
                          validator: (value) {
                            if (model.mobileNumberControllerEditProfileScreen
                                .text.isEmpty) {
                              return "Enter Number";
                            } else if (model
                                    .countryControllerEditProfileScreen.text ==
                                "+92") {
                              if (model.mobileNumberControllerEditProfileScreen
                                      .text.length <
                                  10) {
                                return "Incorrect number";
                              }
                            } else {
                              if (model.mobileNumberControllerEditProfileScreen
                                          .text.length <
                                      9 ||
                                  model.mobileNumberControllerEditProfileScreen
                                          .text.length >
                                      9) {
                                return "Incorrect number";
                              }
                            }

                            return null;
                          },
                        ),
                        SizedBox(
                          height: 3.h,
                        ),
                        CustomTextFieldWithIcons(
                          textController:
                              model.genderControllerEditProfileScreen,
                          focusNode: model.genderFocus,
                          hintText: "Select Gender",
                          textInputType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.done,
                          isReadOnly: true,
                          textCapitalization: TextCapitalization.none,
                          validator: (value) {
                            if (model.genderControllerEditProfileScreen.text
                                .isEmpty) {
                              return "Select Gender";
                            }
                            return null;
                          },
                          prefixIcon1: SvgPicture.asset(ImageUtils.iconsGenderIcon),
                          suffixIcon1: CustomIconButtonNoPadding(
                            onIconPressed: () {
                              showModalBottomSheet(
                                  context: context,
                                  backgroundColor: ColorUtils.transparent,
                                  builder: (context) {
                                    return SelectSimpleStringBottomSheet(
                                      stringList: model.genderList,
                                      selectedIndex: (int i) {
                                        model.navigationService.navigateBack();
                                        model.genderControllerEditProfileScreen
                                            .text = model.genderList[i];
                                        if (i == 0) {
                                          model.genderId = 1;
                                        } else {
                                          model.genderId = 0;
                                        }
                                      },
                                    );
                                  });
                            },
                            icon: SvgPicture.asset(ImageUtils.iconsArrowDown),
                          ),
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        });
  }
}
