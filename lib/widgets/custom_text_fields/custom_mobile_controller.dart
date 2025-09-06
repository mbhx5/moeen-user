// ignore_for_file: avoid_print
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:stacked/stacked.dart';
import '../../app/locator.dart';
import '../../utils/color_utils.dart';
import '../../utils/extensions.dart';
import '../../utils/font_utils.dart';
import '../../utils/image_utils.dart';
import '../../utils/theme.dart';
import '../../view_models/main_view_model.dart';

typedef SelectedData = void Function(String value);

class CustomMobileNumberTextField extends StatefulWidget {
  final TextEditingController codeController;
  final TextEditingController numberController;
  final FocusNode? focusNode;
  final String hintText;
  final TextInputType textInputType;
  final bool isReadOnly;
  final FormFieldValidator? validator;
  final Widget? suffixWidget;
  final SelectedData? returnValue;
  final List<TextInputFormatter>? textInputFormatter;
  final Function(String)? onChanged;
  final EdgeInsetsGeometry? contentPadding;

  const CustomMobileNumberTextField({
    super.key,
    required this.codeController,
    required this.numberController,
    this.focusNode,
    required this.hintText,
    required this.textInputType,
    this.validator,
    this.isReadOnly = false,
    this.suffixWidget,
    this.returnValue,
    this.textInputFormatter,
    this.onChanged,
    this.contentPadding,
  });

  @override
  State<CustomMobileNumberTextField> createState() =>
      _CustomMobileNumberTextFieldState();
}

class _CustomMobileNumberTextFieldState extends State<CustomMobileNumberTextField> {
  String selectedCountry = "+218";
  var countryFlag = "🇦🇪";

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) {
          selectedCountry = widget.codeController.text;

          // if (widget.codeController.text != "") {
          //   selectedCountry = widget.codeController.text!.replaceAll("+", "");
          //   countryFlag =
          //       CountryParser.tryParsePhoneCode(selectedCountry)?.flagEmoji ??
          //           "";
          // }
        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return TextFormField(
              inputFormatters: widget.textInputFormatter,
              controller: widget.numberController,
              focusNode: widget.focusNode,
              cursorColor: ColorUtils.primaryColor,
              keyboardType: widget.textInputType,
              style: MyTheme.textFieldStyle,
              maxLength: 10,
              readOnly: widget.isReadOnly,
              validator: widget.validator,
              onTap: () {
                widget.focusNode?.requestFocus();
              },
              autovalidateMode: AutovalidateMode.disabled,
              onChanged: widget.onChanged,
              decoration: InputDecoration(
                  hintText: widget.hintText,
                  hintStyle: TextStyle(
                    color: ColorUtils.placeHolderColor,
                    fontFamily: FontUtils.balooBhaiRegular,
                    fontSize: 1.8.t,
                  ),
                  filled: true,
                  fillColor: ColorUtils.transparent,
                  enabledBorder: MyTheme.outlinedInputBorderForAllTextFields,
                  border: MyTheme.outlinedInputBorderForAllTextFields,
                  focusedBorder: widget.isReadOnly
                      ? MyTheme.outlinedInputBorderForAllTextFields
                      : MyTheme.focusBorderForAllTextFields,
                  isDense: true,
                  prefixIcon: Container(
                    width: 28.w,
                    padding: EdgeInsets.only(
                      left: 4.w,
                    ),
                    child: InkWell(
                      onTap: () {
                        showCountryPicker(
                          context: context,
                          //favorite: <String>['LY', 'PK'],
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
                              widget.returnValue!("+${country.phoneCode}");
                              setState(() {});
                            });
                          },
                          countryListTheme: CountryListThemeData(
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
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SvgPicture.asset(ImageUtils.iconsPhoneIcon),
                          SizedBox(
                            width: 0.5.w,
                          ),
                          Expanded(
                            child: Text(
                              widget.codeController.text,
                              style: MyTheme.textFieldStyle,
                            ),
                          ),
                          SizedBox(
                            width: 1.5.w,
                          ),
                          SvgPicture.asset(ImageUtils.iconsArrowDown),
                          SizedBox(
                            width: 1.5.w,
                          ),
                          SizedBox(
                            height: 2.h,
                            child: const VerticalDivider(
                              color: ColorUtils.paragraphColor,
                              thickness: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  //prefixIconConstraints: BoxConstraints(maxWidth: 28.w),
                  contentPadding: widget.contentPadding ?? EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.8.h),
                  suffix: Padding(
                      padding: EdgeInsets.only(right: 1.w,),
                      child: widget.suffixWidget
                  ),
                  errorStyle: MyTheme.textFieldErrorStyle,
                  errorBorder: MyTheme.outlinedErrorBorderForAllTextFields,
                  focusedErrorBorder: MyTheme.outlinedErrorBorderForAllTextFields)
          );
        });
  }
}
