import 'package:flutter/material.dart';

class TextWidget extends StatelessWidget {
  const TextWidget({
    Key? key,
    required this.text,
    this.textOverFlow,
    this.maxLines,
    this.textDirection,
    this.textAlign,
    this.fontSize = 14,
    this.color = Colors.black,
    this.fontWeight = FontWeight.w400,
    this.fontFamily = "balooBhaijaanRegular",
    this.textDecoration,
    this.textDecorationColor = Colors.black,
  }) : super(key: key);
  final String text;
  final double fontSize;
  final Color color;
  final TextOverflow? textOverFlow;
  final TextDirection? textDirection;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextDecoration? textDecoration;
  final FontWeight fontWeight;
  final String fontFamily;
  final Color textDecorationColor;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
          decoration: textDecoration,
          decorationColor: textDecorationColor,
          fontSize: fontSize,
          color: color,
          fontFamily: fontFamily,
          fontWeight: fontWeight),
      overflow: textOverFlow,
      maxLines: maxLines,
      textDirection: textDirection,
      textAlign: textAlign,
    );
  }
}
