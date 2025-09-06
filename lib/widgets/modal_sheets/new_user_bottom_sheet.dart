import 'package:cached_network_image/cached_network_image.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:moeen_user/models/vehicle_type_model.dart';
import 'package:moeen_user/models/voucher_model.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/theme.dart';
import 'package:moeen_user/widgets/loader.dart';
import 'package:moeen_user/widgets/text_widgets/text_widget.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../app/locator.dart';
import '../../utils/image_utils.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../view_models/main_view_model.dart';
import '../custom_buttons/custom_button.dart';
import '../custom_buttons/custom_button_new.dart';
import '../custom_text_fields/edit_text_field.dart';
import '../text_widgets/textLocalizationWidget.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';

class NewUserBottomSheet extends StatefulWidget {

  NewUserBottomSheet({super.key});

  @override
  State<NewUserBottomSheet> createState() => _NewUserBottomSheetState();
}

class _NewUserBottomSheetState extends State<NewUserBottomSheet> {

  TextEditingController nameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  FocusNode nameFocus = FocusNode();
  FocusNode phoneNumberFocusNode = FocusNode();

  String selectedCountry = "+218";
  var countryFlag = "🇱🇾";
  String nameError = "";
  String phoneNumberError = "";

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

  @override
  void initState() {
    super.initState();
    nameController.clear();
    phoneNumberController.clear();
    nameFocus.unfocus();
    phoneNumberFocusNode.unfocus();
  }

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
    phoneNumberController.dispose();
    nameFocus.dispose();
    phoneNumberFocusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
      viewModelBuilder: () => locator<MainViewModel>(),
      onViewModelReady: (model) async{
      },
      disposeViewModel: false,
      builder: (context, model, child) {
        return Container(
          //height: MediaQuery.sizeOf(context).height * .6,
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            //crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SizedBox(height: 2.5.h),

              TextWidget(
                text: "New user",
                color: ColorUtils.secondaryColor,
                fontSize: 2.2.t,
                fontFamily: FontUtils.balooBhaiSemiBold,
              ),

              SizedBox(height: 2.h),

              Container(
                height: 1,
                width: MediaQuery.of(context).size.width,
                color: const Color(0xffEDEDED),
              ),

              SizedBox(height: 2.h),

              //Full name
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: Row(
                  children: [

                    Text(
                      "Full name",
                      style: TextStyle(
                        fontSize: 1.6.t,
                        fontFamily: FontUtils.balooBhaiRegular,
                        color: ColorUtils.paragraphColor,
                      ),
                    ),

                  ],
                ),
              ),

              SizedBox(height: .5.h),

              //Full name
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: EditTextField(
                  textController: nameController,
                  focusNode: nameFocus,
                  hintText: "Enter name here",
                  textInputType: TextInputType.text,
                  textInputAction: TextInputAction.next,
                  maxLength: 30,
                  textInputFormatter: [
                    FilteringTextInputFormatter.allow(
                        RegExp(r'[a-zA-Z ]'))
                  ],
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    if (nameController.text.isEmpty) {
                      return "Name is required!";
                    }
                    return null;
                  },
                ),
              ),

              if(nameError.isNotEmpty)
                SizedBox(height: .8.h),

              if(nameError.isNotEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: Row(
                    children: [

                      Expanded(
                        child: Text(
                          nameError,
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

              SizedBox(height: 3.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: Row(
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
              ),

              SizedBox(height: .5.h),

              Container(
                width: double.infinity,
                //height: 5.h,
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: .2.h),
                margin: EdgeInsets.symmetric(horizontal: 6.w),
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

              if(phoneNumberError.isNotEmpty)
                SizedBox(height: .8.h),

              if(phoneNumberError.isNotEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: Row(
                    children: [

                      Expanded(
                        child: Text(
                          phoneNumberError,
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

              SizedBox(height: 6.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: CustomButtonNew(
                    buttonName: "Add User",
                    isLoading: model.newUserLoading,
                    onPressed: () async{

                      if(nameController.text.isEmpty){
                        nameError = "Name is required!";
                        setState(() {});
                        return;
                      }

                      if(phoneNumberController.text.isEmpty){
                        phoneNumberError = "Phone number is required!";
                        setState(() {});
                        return;
                      }

                      if(selectedCountry == "+218" && phoneNumberController.text.length < 11){
                        phoneNumberError = "Valid phone number is required!";
                        setState(() {});
                        return;
                      }

                      if(selectedCountry == "+92" && phoneNumberController.text.length < 12){
                        phoneNumberError = "Valid phone number is required!";
                        setState(() {});
                        return;
                      }

                      final newUser = await model.addNewUser(context, nameController.text, phoneNumberController.text, selectedCountry);
                      if (newUser != null) {
                        Navigator.pop(context, newUser);
                      }
                    }
                ),
              ),

              SizedBox(height: 2.h),

            ],
          ),
        );
      },
    );

  }

}

