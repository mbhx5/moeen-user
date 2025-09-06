import 'dart:io';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:moeen_user/utils/image_utils.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';
import 'package:moeen_user/utils/theme.dart';
import 'package:moeen_user/view_models/main_view_model.dart';
import 'package:moeen_user/widgets/app_bar_new.dart';
import 'package:moeen_user/widgets/custom_buttons/custom_button_new.dart';
import 'package:stacked/stacked.dart';
import '../../app/locator.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController phoneNumberController = TextEditingController();
  FocusNode phoneNumberFocusNode = FocusNode();

  String selectedCountry = "+218";
  var countryFlag = "🇱🇾";
  String error = "";

  final libyaMaskFormatter = MaskTextInputFormatter(
    mask: '## ### ####',
    filter: { "#": RegExp(r'[0-9]') }, // Only digits allowed
    type: MaskAutoCompletionType.lazy,
  );

  final pakistanMaskFormatter = MaskTextInputFormatter(
    mask: '### ### ####',
    filter: { "#": RegExp(r'[0-9]') }, // Only digits allowed
    type: MaskAutoCompletionType.lazy,
  );

  String languageCode = "en";

  @override
  void didChangeDependencies() {
    Locale myLocale = Localizations.localeOf(context);
    print('my locale $myLocale');
    languageCode = myLocale.languageCode;
    super.didChangeDependencies();
  }

  @override
  void initState() {
    super.initState();
    phoneNumberController.clear();
    phoneNumberFocusNode.unfocus();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    phoneNumberController.dispose();
    phoneNumberFocusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) {
          // model.emailControllerLoginScreen.text = "johndoe@mailinator.com";
          // model.passwordControllerLoginScreen.text = "zxcasd123";

          // phoneNumberController.clear();
          // phoneNumberFocusNode.unfocus();

          phoneNumberController.addListener(() {
            if(phoneNumberController.text.length > 0){
              error = "";
              setState(() {});
            }
          });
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
                  child: AppBarNew()
              ),
              body: Form(
                key: model.formKeyLogin,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [

                        SizedBox(height: 6.h),

                        SvgPicture.asset(ImageUtils.moeenLogo, height: 20.i,),

                        SizedBox(height: 2.h),

                        Text(
                          "Get Started with Moeen User",
                          style: TextStyle(
                            fontSize: 2.2.t,
                            fontFamily: FontUtils.balooBhaiBold,
                            color: ColorUtils.secondaryColor,
                          ),
                        ),

                        SizedBox(height: 6.h),

                        Row(
                          children: [

                            Text(
                              "Phone Number",
                              style: TextStyle(
                                fontSize: 1.6.t,
                                fontFamily: FontUtils.balooBhaiRegular,
                                color: ColorUtils.paragraphColor,
                              ),
                            ),

                          ],
                        ),

                        SizedBox(height: .5.h),

                        Container(
                          width: double.infinity,
                          //height: 5.h,
                          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: .2.h),
                          decoration: BoxDecoration(
                            color: ColorUtils.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              width: 1,
                              color: ColorUtils.borderColor,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [

                              InkWell(
                                onTap: () {
                                  showCountryPicker(
                                    context: context,
                                    showPhoneCode: true,
                                    exclude: [
                                      "AF",
                                      "AX",
                                      "AL",
                                      "DZ",
                                      "AS",
                                      "AD",
                                      "AO",
                                      "AI",
                                      "AQ",
                                      "AG",
                                      "AR",
                                      "AM",
                                      "AW",
                                      "AU",
                                      "AT",
                                      "AZ",
                                      "BS",
                                      "BH",
                                      "BD",
                                      "BB",
                                      "BY",
                                      "BE",
                                      "BZ",
                                      "BJ",
                                      "BM",
                                      "BT",
                                      "BO",
                                      "BQ",
                                      "BA",
                                      "BW",
                                      "BV",
                                      "BR",
                                      "IO",
                                      "BN",
                                      "BG",
                                      "BF",
                                      "BI",
                                      "CV",
                                      "KH",
                                      "CM",
                                      "CA",
                                      "KY",
                                      "CF",
                                      "TD",
                                      "CL",
                                      "CN",
                                      "CX",
                                      "CC",
                                      "CO",
                                      "KM",
                                      "CG",
                                      "CD",
                                      "CK",
                                      "CR",
                                      "CI",
                                      "HR",
                                      "CU",
                                      "CW",
                                      "CY",
                                      "CZ",
                                      "DK",
                                      "DJ",
                                      "DM",
                                      "DO",
                                      "EC",
                                      "EG",
                                      "SV",
                                      "GQ",
                                      "ER",
                                      "EE",
                                      "SZ",
                                      "ET",
                                      "FK",
                                      "FO",
                                      "FJ",
                                      "FI",
                                      "FR",
                                      "GF",
                                      "PF",
                                      "TF",
                                      "GA",
                                      "GM",
                                      "GE",
                                      "DE",
                                      "GH",
                                      "GI",
                                      "GR",
                                      "GL",
                                      "GD",
                                      "GP",
                                      "GU",
                                      "GT",
                                      "GG",
                                      "GN",
                                      "GW",
                                      "GY",
                                      "HT",
                                      "HM",
                                      "VA",
                                      "HN",
                                      "HK",
                                      "HU",
                                      "IS",
                                      "IN",
                                      "ID",
                                      "IR",
                                      "IQ",
                                      "IE",
                                      "IM",
                                      "IL",
                                      "IT",
                                      "JM",
                                      "JP",
                                      "JE",
                                      "JO",
                                      "KZ",
                                      "KE",
                                      "KI",
                                      "KP",
                                      "KR",
                                      "KW",
                                      "KG",
                                      "LA",
                                      "LV",
                                      "LB",
                                      "LS",
                                      "LR",
                                      "LI",
                                      "LT",
                                      "LU",
                                      "MO",
                                      "MG",
                                      "MW",
                                      "MY",
                                      "MV",
                                      "ML",
                                      "MT",
                                      "MH",
                                      "MQ",
                                      "MR",
                                      "MU",
                                      "YT",
                                      "MX",
                                      "FM",
                                      "MD",
                                      "MC",
                                      "MN",
                                      "ME",
                                      "MS",
                                      "MA",
                                      "MZ",
                                      "MM",
                                      "NA",
                                      "NR",
                                      "NP",
                                      "NL",
                                      "NC",
                                      "NZ",
                                      "NI",
                                      "NE",
                                      "NG",
                                      "NU",
                                      "NF",
                                      "MP",
                                      "NO",
                                      "OM",
                                      "PW",
                                      "PS",
                                      "PA",
                                      "PG",
                                      "PY",
                                      "PE",
                                      "PH",
                                      "PN",
                                      "PL",
                                      "PT",
                                      "PR",
                                      "QA",
                                      "MK",
                                      "RO",
                                      "RU",
                                      "RW",
                                      "RE",
                                      "BL",
                                      "SH",
                                      "KN",
                                      "LC",
                                      "MF",
                                      "PM",
                                      "VC",
                                      "WS",
                                      "SM",
                                      "ST",
                                      "SA",
                                      "SN",
                                      "RS",
                                      "SC",
                                      "SL",
                                      "SG",
                                      "SX",
                                      "SK",
                                      "SI",
                                      "SB",
                                      "SO",
                                      "ZA",
                                      "GS",
                                      "SS",
                                      "ES",
                                      "LK",
                                      "SD",
                                      "SR",
                                      "SJ",
                                      "SE",
                                      "CH",
                                      "SY",
                                      "TW",
                                      "TJ",
                                      "TZ",
                                      "TH",
                                      "TL",
                                      "TG",
                                      "TK",
                                      "TO",
                                      "TT",
                                      "TN",
                                      "TR",
                                      "TM",
                                      "TC",
                                      "TV",
                                      "UG",
                                      "UA",
                                      "AE",
                                      "GB",
                                      "US",
                                      "UM",
                                      "UY",
                                      "UZ",
                                      "VU",
                                      "VE",
                                      "VN",
                                      "VG",
                                      "VI",
                                      "WF",
                                      "EH",
                                      "YE",
                                      "ZM",
                                      "ZW",
                                      "AC",
                                      "XK"
                                    ],
                                    onSelect: (Country country) {
                                      setState(() {
                                        print(selectedCountry);
                                        print(country.countryCode);
                                        print(country.phoneCode);
                                        countryFlag = country.flagEmoji;
                                        selectedCountry = country.phoneCode;
                                        selectedCountry = "+$selectedCountry";
                                        model.selectedCountryCode = "+${country.phoneCode}";
                                        phoneNumberController.clear();
                                        setState(() {});
                                      });
                                    },
                                    // Optional. Sets the theme for the country list picker.
                                    countryListTheme: CountryListThemeData(
                                      // Optional. Sets the border radius for the bottomsheet.
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(10.0),
                                        topRight: Radius.circular(10.0),
                                      ),
                                      // Optional. Styles the search field.
                                      inputDecoration: InputDecoration(
                                        labelText: 'Search',
                                        hintText: 'Start typing to search',
                                        prefixIcon: const Icon(Icons.search),
                                        border: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: const Color(0xFF8C98A8).withOpacity(0.2),
                                          ),
                                        ),
                                      ),
                                    ), /*useSafeArea: true*/
                                  );
                                },
                                child: Row(
                                  children: [

                                    Text(
                                      countryFlag,
                                      style: TextStyle(
                                          fontSize: 2.4.t
                                      ),
                                    ),

                                    SizedBox(width: 2.w),

                                    SizedBox(
                                      height: 2.h,
                                      child: const VerticalDivider(
                                        color: ColorUtils.paragraphColor,
                                        thickness: 2,
                                      ),
                                    ),

                                    SizedBox(width: 1.5.w),

                                    Text(
                                      selectedCountry,
                                      style: MyTheme.textFieldStyle,
                                    ),
                                  ],
                                ),
                              ),

                              Expanded(
                                child: TextFormField(
                                  controller: phoneNumberController,
                                  focusNode: phoneNumberFocusNode,
                                    style: MyTheme.textFieldStyle,
                                  maxLength: selectedCountry == "+218" ? 11 : 12,
                                  keyboardType: TextInputType.phone,
                                  inputFormatters: [selectedCountry == "+218" ? libyaMaskFormatter : pakistanMaskFormatter],
                                  decoration: InputDecoration(
                                    hintText: selectedCountry == "+218" ? "XX XXX XXXX" : "XXX XXX XXXX",
                                    hintStyle: MyTheme.hintStyle,
                                    filled: true,
                                    counterText: "",
                                    fillColor: ColorUtils.white,
                                    enabledBorder: InputBorder.none,
                                    border: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    isDense: false,
                                    contentPadding: EdgeInsets.symmetric(horizontal: 2.w)
                                  ),
                                ),
                              ),

                            ],
                          ),
                        ),

                        if(error.isNotEmpty)
                          SizedBox(height: .8.h),

                        if(error.isNotEmpty)
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.h),
                            decoration: BoxDecoration(
                              color: ColorUtils.errorColor.withValues(alpha: .1),
                              borderRadius: BorderRadius.circular(10)
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [

                                Icon(
                                  Icons.info_outline_rounded,
                                  color: ColorUtils.errorColor,
                                  size: 5.i,
                                ),

                                SizedBox(width: 2.w),

                                Expanded(
                                  child: Text(
                                    error,
                                    style: TextStyle(
                                      fontSize: 1.5.t,
                                      fontFamily: FontUtils.balooBhaiRegular,
                                      color: ColorUtils.errorColor,
                                    ),
                                  ),
                                ),

                              ],
                            ),
                        ),

                        SizedBox(height: 5.h),

                        CustomButtonNew(
                          buttonName: AppLocalizations.of(context)!.loginText,
                          isLoading: model.loginLoading,
                          onPressed: () async {
                            // bool isValidated = model.formKeyLogin.currentState!.validate();
                            // if (isValidated) {
                            //   // print('FCM Token: ${model.getFCMToken()}');
                            //   // await model.loginUser();
                            //   // model.updateFcmToken(await model.getFCMToken());
                            //
                            // }

                            if(phoneNumberController.text.isEmpty){
                              error = "Phone number is required!";
                              setState(() {});
                              return;
                            }

                            if(selectedCountry == "+218" && phoneNumberController.text.length < 11){
                              error = "Valid phone number is required!";
                              setState(() {});
                              return;
                            }

                            if(selectedCountry == "+92" && phoneNumberController.text.length < 12){
                              error = "Valid phone number is required!";
                              setState(() {});
                              return;
                            }

                            if(selectedCountry == "+92"){
                              model.selectedCountryCode = selectedCountry;
                              model.mobileNumberControllerSignupScreen.text = phoneNumberController.text.replaceAll(' ', '');
                              await model.loginPakUser(phoneNumberController.text.replaceAll(' ', ''), selectedCountry);
                              model.updateFcmToken(await model.getFCMToken());
                            }
                            else{
                              model.selectedCountryCode = selectedCountry;
                              model.mobileNumberControllerSignupScreen.text = phoneNumberController.text.replaceAll(' ', '');
                              await model.loginLibyaUser(phoneNumberController.text.replaceAll(' ', ''), selectedCountry);
                              model.updateFcmToken(await model.getFCMToken());
                            }

                          },
                        ),

                        SizedBox(height: 2.h),

                        // CustomTextRowEndsWithTextButton(
                        //   color: ColorUtils.primaryColor,
                        //   startText: "New here?",
                        //   endText: "Create an account to get started.",
                        //   onTextPressed: () {
                        //     model.navigationService.navigateTo(to: PersonalInformation());
                        //   },
                        // ),
                      ]),
                ),
              ),
            ),
          );
        });
  }
}
