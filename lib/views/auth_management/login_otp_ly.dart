import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:moeen_user/models/my_auth_model.dart';
import 'package:moeen_user/utils/image_utils.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/dimensions.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';
import 'package:moeen_user/utils/theme.dart';
import 'package:moeen_user/utils/toast_widget.dart';
import 'package:moeen_user/view_models/main_view_model.dart';
import 'package:moeen_user/widgets/app_bar_new.dart';
import 'package:moeen_user/widgets/custom_buttons/custom_button_new.dart';
import 'package:moeen_user/widgets/decoration_widget/custom_text_row_ends_with_text_button.dart';
import 'package:moeen_user/widgets/text_widgets/text_widget_intl.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../app/locator.dart';
import '../../l10n/l10n.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';

import '../../widgets/custom_buttons/custom_button.dart';

class LoginOtpLy extends StatefulWidget {

  Userinfo? user;
  String countryCode;
  String mobileNumber;
  bool? isNewUser;

  LoginOtpLy({
    super.key,
    required this.user,
    required this.countryCode,
    required this.mobileNumber,
    required this.isNewUser,
  });

  @override
  State<LoginOtpLy> createState() => _LoginOtpLyState();
}

class _LoginOtpLyState extends State<LoginOtpLy> {
  String languageCode = "en";
  @override
  void didChangeDependencies() {
    Locale myLocale = Localizations.localeOf(context);
    languageCode = myLocale.languageCode;
    super.didChangeDependencies();
  }

  bool disbale = true;
  final interval = const Duration(seconds: 1);

  final int timerMaxSeconds = 60;

  int currentSeconds = 0;

  String get timerText =>
      '${((timerMaxSeconds - currentSeconds) ~/ 60).toString().padLeft(2, '0')}: ${((timerMaxSeconds - currentSeconds) % 60).toString().padLeft(2, '0')}';

  startTimeout([int? milliseconds]) {
    var duration = interval;
    Timer.periodic(duration, (timer) {
      setState(() {
        currentSeconds = timer.tick;
        if (timer.tick >= timerMaxSeconds) {
          timer.cancel();
          disbale = false;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) async{
          startTimeout();
          model.otpPinControllerOTPVerificationScreen.clear();
        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return GestureDetector(
            onTap: () => context.unFocus(),
            child: Scaffold(
              backgroundColor: ColorUtils.bgColor,
              appBar: PreferredSize(
                  preferredSize: Size.fromHeight(kToolbarHeight + .5.h),
                  child: AppBarNew(showBackButton: true)
              ),
              body: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(
                    horizontal: Dimensions.horizontalPadding,
                    vertical: Dimensions.verticalPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                    SizedBox(height: 6.h),

                    SvgPicture.asset(ImageUtils.moeenLogo),

                    SizedBox(height: 2.h),

                    Text(
                      "OTP Verification",
                      style: TextStyle(
                        fontSize: 2.2.t,
                        fontFamily: FontUtils.balooBhaiBold,
                        color: ColorUtils.secondaryColor,
                      ),
                    ),

                    SizedBox(height: 5.h),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 1.w),
                      child: Row(
                        children: [

                          TextIntlConstWidget(
                              text: "A 6-digits code has been sent to ${widget.countryCode} ${widget.mobileNumber} \nPlease enter it below to continue.",
                              style: TextStyle(
                                  color: ColorUtils.secondaryColor,
                                  fontSize: 1.6.t,
                                  fontFamily: FontUtils.balooBhaiRegular
                              )
                          ),

                        ],
                      ),
                    ),

                    SizedBox(height: 1.h),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 1.w),
                      child: PinCodeTextField(
                        appContext: context,
                        length: 6,
                        controller: model.otpPinControllerOTPVerificationScreen,
                        obscureText: false,
                        pinTheme: PinTheme(
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(10),
                          fieldHeight: 50,
                          fieldWidth: 50,
                          activeFillColor: ColorUtils.white,
                          activeColor: ColorUtils.primaryColor,
                          selectedColor: ColorUtils.primaryColor,
                          inactiveColor: ColorUtils.borderColor,
                          selectedFillColor: ColorUtils.white,
                          inactiveFillColor: ColorUtils.white,
                        ),
                        cursorColor: ColorUtils.primaryColor,
                        enablePinAutofill: true,
                        autoDisposeControllers: false,
                        animationDuration: const Duration(milliseconds: 300),
                        enableActiveFill: true,
                        keyboardType: TextInputType.number,
                        onCompleted: (verificationCode) {
                          // model.navigationService.navigateToPushReplacement(to: MainView(index: 0));

                          // print("Completed");
                          // print(verificationCode);
                          // model.verificationCodeOTP = verificationCode;
                          // model.notifyListeners();
                          // model.verifyOtpNew(context, "", "", model.verificationCodeOTP ,fromChangeNumber:widget.fromChangeNumber);
                          //
                        },
                        onChanged: (value) {},
                        // beforeTextPaste: (text) {
                        //   print("Allowing to paste $text");
                        //   //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
                        //   //but you can show anything you want here, like your pop up saying wrong paste format or etc
                        //   return true;
                        // },
                      ),
                    ),

                    SizedBox(height: 3.h),

                    CustomButtonNew(
                        buttonName: "Verify",
                      isLoading: model.loginLoading,
                      onPressed: () async {
                        if (model.otpPinControllerOTPVerificationScreen.text.isEmpty) {
                          Helpers.showError(
                              StackedService.navigatorKey!.currentState!.context,
                              AppLocalizations.of(StackedService.navigatorKey!.currentState!.context)!.pleaseEnterTheVerificationCode);
                        }
                        else{
                          model.verifyOtpNew(
                              widget.countryCode,
                              widget.mobileNumber,
                              model.otpPinControllerOTPVerificationScreen.text,
                            widget.user,
                            widget.isNewUser
                          );
                        }
                      },
                    ),

                    SizedBox(height: .5.h),

                    Directionality(
                      textDirection: languageCode != "ar"
                          ? TextDirection.ltr
                          : TextDirection.rtl,
                      child: Row(
                        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AbsorbPointer(
                            absorbing: disbale,
                            child: CustomTextRowEndsWithTextButton(
                              color: disbale == true
                                  ? Colors.grey.shade300
                                  : ColorUtils.primaryColor,
                              startText: "Still waiting? ",
                              endText: "Resend the code in ",
                              mainAxisAlignment: MainAxisAlignment.start,
                              onTextPressed: () async {
                                await model.resendOtp(widget.countryCode, widget.mobileNumber);
                                startTimeout();
                                disbale = true;
                                setState(() {});
                              },
                            ),
                          ),
                          TextIntlConstWidget(
                            text: timerText,
                            style: TextStyle(
                              color: ColorUtils.paragraphColor,
                              fontFamily: FontUtils.balooBhaiRegular,
                              fontSize: 1.6.t,
                            ),
                          )
                        ],
                      ),
                    ),

                    SizedBox(height: 1.h),
                  ],
                ),
              ),
            ),
          );
        });
  }
}
