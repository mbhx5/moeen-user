import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:stacked/stacked.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';

import '../../app/locator.dart';
import '../../utils/image_utils.dart';
import '../../utils/color_utils.dart';
import '../../utils/constants.dart';
import '../../utils/dimensions.dart';
import '../../utils/font_utils.dart';
import '../../view_models/main_view_model.dart';
import '../../widgets/appbar_widget.dart';
import '../../widgets/custom_buttons/custom_button.dart';
import '../../widgets/custom_text_fields/custom_text_field_icons.dart';
import '../../widgets/decoration_widget/custom_icon_button_no_padding.dart';
import '../../widgets/text_widgets/textLocalizationWidget.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {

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
          model.isChangrePasswordVisible = false;
          model.passwordControllerChangePasswordScreen.clear();

          model.passwordControllerNewPasswordScreen.clear();
          model.confirmPasswordControllerChangePasswordScreen.clear();
        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return GestureDetector(
            onTap: () => context.unFocus(),
            child: Scaffold(
              bottomNavigationBar: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 30, horizontal: 12),
                child: CustomButton(
                  buttonName: AppLocalizations.of(context)!.update,
                  onPressed: () {
                    model.validateChangePasswordFields();
                  },
                ),
              ),
              appBar: PreferredSize(
                preferredSize: Size.fromHeight(8.h),
                child: Padding(
                  padding: EdgeInsets.only(top: 4.h),
                  child: const AppBarWidget(
                    text: "",
                  ),
                ),
              ),
              backgroundColor: Colors.white,
              body: SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                      horizontal: Dimensions.horizontalPadding,
                      vertical: Dimensions.verticalPadding),
                  child: Form(
                    key: model.formKeyChangePassword,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 1.h,
                        ),
                        TextLocalizationWidget(
                            text: AppLocalizations.of(context)!.changePassword,
                            fontSize: 24,
                            fontFamily: FontUtils.balooBhaiBold,
                            fontWeight: FontWeight.w700,
                            color: ColorUtils.primaryColor),
                        SizedBox(
                          height: 4.h,
                        ),
                        CustomTextFieldWithIcons(
                          textController:
                              model.passwordControllerChangePasswordScreen,
                          focusNode: model.passwordFocusChangePasswordScreen,
                          hintText: AppLocalizations.of(context)!.current_password,
                          textInputType: TextInputType.text,
                          textInputAction: TextInputAction.done,
                          obscureText: !model.isChangrePasswordVisible,
                          validator: (value) {
                            if (model.passwordControllerChangePasswordScreen
                                .text.isEmpty) {
                              return AppLocalizations.of(context)!.enter_old_Password;
                            }
                            if (model.passwordControllerChangePasswordScreen
                                    .text.length <
                                8) {
                              return AppLocalizations.of(context)!.password_must_be_of_characters;
                            }
                            return null;
                          },
                          prefixIcon1: SvgPicture.asset(ImageUtils.iconsLockIcon),
                          suffixIcon1: CustomIconButtonNoPadding(
                            onIconPressed: () {
                              model.isChangrePasswordVisible =
                                  !model.isChangrePasswordVisible;
                              model.notifyListeners();
                            },
                            icon: SvgPicture.asset(
                              model.isChangrePasswordVisible
                                  ? ImageUtils.iconsEyeIcon
                                  : ImageUtils.iconEyeClose,
                              colorFilter: const ColorFilter.mode(
                                  ColorUtils.primaryColor, BlendMode.srcIn),
                              width: 4.i,
                              height: 4.i,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 1.5.h,
                        ),
                        CustomTextFieldWithIcons(
                          textController:
                              model.passwordControllerNewPasswordScreen,
                          focusNode: model.passwordFocusNewChangePasswordScreen,
                          hintText: AppLocalizations.of(context)!.new_password,
                          textInputType: TextInputType.text,
                          textInputAction: TextInputAction.done,
                          obscureText: !model.isChangreNewPasswordVisible,
                          validator: (value) {
                            if (model.passwordControllerNewPasswordScreen.text
                                .isEmpty) {
                              return AppLocalizations.of(context)!.enter_new_password;
                            }
                            if (model.passwordControllerNewPasswordScreen.text
                                    .length <
                                8) {
                              return AppLocalizations.of(context)!.password_must_be_of_characters;
                            }
                            return null;
                          },
                          prefixIcon1: SvgPicture.asset(ImageUtils.iconsLockIcon),
                          suffixIcon1: CustomIconButtonNoPadding(
                            onIconPressed: () {
                              model.isChangreNewPasswordVisible =
                                  !model.isChangreNewPasswordVisible;
                              model.notifyListeners();
                            },
                            icon: SvgPicture.asset(
                              model.isChangreNewPasswordVisible
                                  ? ImageUtils.iconsEyeIcon
                                  : ImageUtils.iconEyeClose,
                              colorFilter: const ColorFilter.mode(
                                  ColorUtils.primaryColor, BlendMode.srcIn),
                              width: 4.i,
                              height: 4.i,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 1.5.h,
                        ),
                        CustomTextFieldWithIcons(
                          textController: model
                              .confirmPasswordControllerChangePasswordScreen,
                          focusNode: model.passwordFocusConfirmChangePasswordScreen,
                          hintText: AppLocalizations.of(context)!.confirm_password,
                          textInputType: TextInputType.text,
                          textInputAction: TextInputAction.done,
                          textCapitalization: TextCapitalization.none,
                          obscureText:
                              !model.isChangePasswordConfirmPasswordVisible,
                          validator: (value) {
                            if (model
                                .confirmPasswordControllerChangePasswordScreen
                                .text
                                .isEmpty) {
                              return AppLocalizations.of(context)!.enter_confirm_password;
                            }
                            if (model
                                    .passwordControllerNewPasswordScreen.text !=
                                model
                                    .confirmPasswordControllerChangePasswordScreen
                                    .text) {
                              return AppLocalizations.of(context)!.passwords_does_not_match;
                            }
                            return null;
                          },
                          prefixIcon1: SvgPicture.asset(ImageUtils.iconsLockIcon),
                          suffixIcon1: CustomIconButtonNoPadding(
                            onIconPressed: () {
                              model.isChangePasswordConfirmPasswordVisible =
                                  !model.isChangePasswordConfirmPasswordVisible;
                              model.notifyListeners();
                            },
                            icon: SvgPicture.asset(
                              model.isChangePasswordConfirmPasswordVisible
                                  ? ImageUtils.iconsEyeIcon
                                  : ImageUtils.iconEyeClose,
                              colorFilter: const ColorFilter.mode(
                                  ColorUtils.primaryColor, BlendMode.srcIn),
                              width: 4.i,
                              height: 4.i,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 4.h,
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
