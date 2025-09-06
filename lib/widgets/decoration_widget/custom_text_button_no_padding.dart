import 'package:flutter/material.dart';
import '../../utils/extensions.dart';

class CustomTextButtonNoPadding extends StatelessWidget {
  const CustomTextButtonNoPadding({
    super.key,
    this.onTextPressed,
    required this.text,
  });

  final Function()? onTextPressed;
  final Widget text;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
          padding: EdgeInsets.only(left: 1.w),
          minimumSize: const Size(30, 30),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          alignment: Alignment.center),
      onPressed: onTextPressed,
      child: text,
    );
  }
}
