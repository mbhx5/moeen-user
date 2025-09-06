import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:moeen_user/utils/extensions.dart';

import '../utils/color_utils.dart';
import '../utils/font_utils.dart';
import '../utils/theme.dart';

class CustomDropdown<T> extends StatelessWidget {
  final List<T> items;
  final T? value;
  final ValueChanged<T?> onChanged;
  final String? hintText;
  final Color? fillColor;

  const CustomDropdown({
    Key? key,
    required this.items,
    required this.value,
    required this.onChanged,
    this.hintText,
    this.fillColor = ColorUtils.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField2<T>(
      value: value,
      onChanged: onChanged,
      items: items
          .map((item) => DropdownMenuItem<T>(
        value: item,
        child: Text(
          item.toString(),
          style: MyTheme.textFieldStyle,
        ),
      ))
          .toList(),
      iconStyleData: IconStyleData(
        icon: const Icon(Icons.keyboard_arrow_down_rounded),
        iconEnabledColor: ColorUtils.darkGrayColor,
      ),
      decoration: InputDecoration(
        hintText: hintText ?? "",
        hintStyle: TextStyle(
          color: ColorUtils.darkGrayColor,
          fontFamily: FontUtils.balooBhaiRegular,
          fontSize: 1.4.t,
        ),
        filled: true,
        fillColor: fillColor,
        enabledBorder: MyTheme.outlinedInputBorderForAllTextFields,
        border: MyTheme.outlinedInputBorderForAllTextFields,
        focusedBorder: MyTheme.focusBorderForAllTextFields,
        isDense: true,
        contentPadding:
        EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.2.h),
        errorStyle: MyTheme.textFieldErrorStyle,
        errorBorder: MyTheme.outlinedErrorBorderForAllTextFields,
        focusedErrorBorder: MyTheme.outlinedErrorBorderForAllTextFields,
        counterText: '',
      ),
      buttonStyleData: ButtonStyleData(
        padding: EdgeInsets.zero,
        height: 5.5.h,
      ),
      dropdownStyleData: DropdownStyleData(
        //maxHeight: 200,
        decoration: BoxDecoration(
          color: ColorUtils.white,
          borderRadius: BorderRadius.circular(10),
        ),
        //offset: const Offset(0, -5),
        elevation: 4,
        isOverButton: false,
      ),
      menuItemStyleData: MenuItemStyleData(
        padding: EdgeInsets.symmetric(horizontal: 3.w),
      ),
    );
  }
}
