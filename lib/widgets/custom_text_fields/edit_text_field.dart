import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';
import 'package:moeen_user/utils/theme.dart';

class EditTextField extends StatefulWidget {

  final TextEditingController textController;
  final FocusNode? focusNode;
  String hintText;
  final TextInputType? textInputType;
  final TextInputAction? textInputAction;
  final TextCapitalization? textCapitalization;
  final String? errorText;
  final String? labelText;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final dynamic isReadOnly;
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

  EditTextField({
    super.key,
    required this.textController,
    this.textInputFormatter,
    this.focusNode,
    required this.hintText,
    this.textInputType,
    this.textInputAction,
    this.textCapitalization,
    this.errorText,
    this.isReadOnly = false,
    this.textAlignVertical = TextAlignVertical.center,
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
  State<EditTextField> createState() =>
      _EditTextFieldState();
}

class _EditTextFieldState extends State<EditTextField> {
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
            hintStyle: MyTheme.hintStyle,
            labelText: widget.labelText,
            errorMaxLines: 2,
            floatingLabelBehavior: widget.floatingLabelBehavior,
            filled: true,
            counterText: "",
            fillColor: ColorUtils.white,
            enabledBorder: MyTheme.outlinedInputBorderForAllTextFields,
            border: MyTheme.outlinedInputBorderForAllTextFields,
            focusedBorder: widget.isReadOnly
                ? MyTheme.outlinedInputBorderForAllTextFields
                : MyTheme.focusBorderForAllTextFields,
            isDense: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
            errorStyle: MyTheme.textFieldErrorStyle,
            errorBorder: MyTheme.outlinedErrorBorderForAllTextFields,
            focusedErrorBorder: MyTheme.outlinedErrorBorderForAllTextFields));
  }
}
