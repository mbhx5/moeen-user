import "package:flutter/material.dart";
import 'package:moeen_user/utils/dimensions.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'color_utils.dart';
import 'font_utils.dart';

class MyTheme {

  static final textFieldStyle = TextStyle(
    color: ColorUtils.secondaryColor,
    fontFamily: FontUtils.balooBhaiRegular,
    fontSize: 1.8.t,
  );

  static final hintStyle = TextStyle(
    color: ColorUtils.placeHolderColor,
    fontFamily: FontUtils.balooBhaijaanRegular,
    fontSize: 2.t,
  );

  static final textFieldErrorStyle = TextStyle(
    color: ColorUtils.errorColor,
    fontFamily: FontUtils.balooBhaiRegular,
    fontSize: 1.5.t,
  );

  static final semiHeadingThemeColor24px = TextStyle(
      fontSize: 24,
      fontFamily: FontUtils.balooBhaiBold,
      fontWeight: FontWeight.w700,
      color: ColorUtils.primaryColor);

  static final themeColorRegular24px = TextStyle(
      fontSize: 24,
      fontFamily: FontUtils.balooBhaijaanRegular,
      color: ColorUtils.primaryColor,
      fontWeight: FontWeight.w600);

  static final outlinedInputBorderForAllTextFields = OutlineInputBorder(
    borderRadius: BorderRadius.circular(Dimensions.roundCornerForTextFields),
    borderSide: const BorderSide(
      width: 1,
      color: ColorUtils.borderColor,
    ),
  );

  static final focusBorderForAllTextFields = OutlineInputBorder(
    borderRadius: BorderRadius.circular(Dimensions.roundCornerForTextFields),
    borderSide: const BorderSide(
      width: 1,
      color: ColorUtils.primaryColor,
    ),
  );

  static final outlinedErrorBorderForAllTextFields = OutlineInputBorder(
    borderRadius: BorderRadius.circular(Dimensions.roundCornerForTextFields),
    borderSide: const BorderSide(
      width: 1,
      color: ColorUtils.errorColor,
    ),
  );
}
