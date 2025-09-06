import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../utils/color_utils.dart';
import '../../utils/extensions.dart';
import '../../utils/font_utils.dart';
import '../../utils/theme.dart';

class CustomTextFieldWithIcons extends StatefulWidget {

  final TextEditingController textController;
  final FocusNode? focusNode;
  String hintText;
  final TextInputType? textInputType;
  final TextInputAction? textInputAction;
  final TextCapitalization? textCapitalization;
  final String? labelText;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final dynamic isReadOnly;
  final Widget? prefixIcon1;
  final Widget? suffixIcon1;
  final Widget? suffixIcon2;
  final bool vb;
  final FormFieldValidator? validator;
  final bool obscureText;
  final Color? fillColor;
  final EdgeInsetsGeometry? contentPadding;
  final BoxConstraints? prefixIconConstraints;
  final Function()? onTap;
  final Function(String)? onChanged;
  final Function(String)? onFieldSubmitted;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final TextAlignVertical? textAlignVertical;
  final List<TextInputFormatter>? textInputFormatter;

  CustomTextFieldWithIcons({
    super.key,
    required this.textController,
    this.textInputFormatter,
    this.focusNode,
    this.vb = true,
    required this.hintText,
    this.textInputType,
    this.textInputAction,
    this.textCapitalization,
    this.isReadOnly = false,
    this.prefixIcon1,
    this.textAlignVertical = TextAlignVertical.bottom,
    this.suffixIcon1,
    this.suffixIcon2,
    this.validator,
    this.obscureText = false,
    this.labelText,
    this.fillColor,
    this.minLines,
    this.maxLines = 1,
    this.floatingLabelBehavior,
    this.contentPadding,
    this.prefixIconConstraints,
    this.onTap,
    this.onChanged,
    this.onFieldSubmitted,
    this.maxLength,
  });

  @override
  State<CustomTextFieldWithIcons> createState() =>
      _CustomTextFieldWithIconsState();
}

class _CustomTextFieldWithIconsState extends State<CustomTextFieldWithIcons> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
        maxLength: widget.maxLength,
        maxLines: widget.maxLines,
        minLines: widget.minLines,
        controller: widget.textController,
        focusNode: widget.focusNode,
        inputFormatters: widget.textInputFormatter,
        cursorColor: ColorUtils.primaryColor,
        keyboardType: widget.textInputType,
        textInputAction: widget.textInputAction,
        textCapitalization: widget.textCapitalization ?? TextCapitalization.none,
        style: MyTheme.textFieldStyle,
        validator: widget.validator,
        readOnly: widget.isReadOnly,
        obscureText: widget.obscureText,
        autovalidateMode: AutovalidateMode.disabled,
        onChanged: widget.onChanged,
        onFieldSubmitted: widget.onFieldSubmitted,
        textAlignVertical: widget.textAlignVertical,
        onTap: widget.onTap ??
            () {
              widget.focusNode?.requestFocus();
            },
        decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: TextStyle(
              color: ColorUtils.placeHolderColor,
              fontFamily: FontUtils.balooBhaiRegular,
              fontWeight: FontWeight.w400,
              fontSize: 1.8.t,
            ),
            labelText: widget.labelText,
            errorMaxLines: 2,
            floatingLabelBehavior: widget.floatingLabelBehavior,
            // suffixIconConstraints: BoxConstraints(
            //     maxHeight: 4.5.h,
            //     maxWidth: widget.suffixIcon2 == null ? 11.w : 18.w),
            prefixIconConstraints: widget.prefixIconConstraints ??
                BoxConstraints(maxHeight: 4.5.h, maxWidth: 10.w),
            filled: true,
            counterText: "",
            prefixIcon: Padding(
              padding: EdgeInsets.only(
                left: 4.w,
              ),
              child: widget.prefixIcon1,
            ),
            suffixIcon: widget.suffixIcon1 == null
                ? null
                :
                // Row(
                //     children: [
                Padding(
                    padding: EdgeInsets.only(right: 1.w,),
                    child: widget.suffixIcon1!
                ),
            // widget.suffixIcon2 == null
            //     ? Container()
            //     : widget.suffixIcon2!,
            //    ],
            //  ),
            fillColor: widget.fillColor ?? ColorUtils.white,
            enabledBorder: MyTheme.outlinedInputBorderForAllTextFields,
            border: MyTheme.outlinedInputBorderForAllTextFields,
            focusedBorder: widget.isReadOnly
                ? MyTheme.outlinedInputBorderForAllTextFields
                : MyTheme.focusBorderForAllTextFields,
            isDense: true,
            contentPadding: widget.contentPadding ?? EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.8.h),
            prefix: Padding(padding: EdgeInsets.only(left: 2.w)),
            errorStyle: MyTheme.textFieldErrorStyle,
            errorBorder: MyTheme.outlinedErrorBorderForAllTextFields,
            focusedErrorBorder: MyTheme.outlinedErrorBorderForAllTextFields)
    );
  }
}
