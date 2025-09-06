// ignore_for_file: file_names

import 'package:flutter/material.dart';

class TextErrorLocalizationWidget extends StatefulWidget {
  const TextErrorLocalizationWidget({
    Key? key,
    required this.text,
    this.style,
    this.textOverFlow,
    this.maxLines,
    this.textDirection,
    this.textAlign,
    this.textDecoration,
    required this.fontWeight,
    required this.fontFamily,
    this.textDecorationColor,
    required this.fontSize,
    required this.color,
  }) : super(key: key);
  final String text;
  final double fontSize;
  final Color color;
  final TextStyle? style;
  final TextOverflow? textOverFlow;
  final TextDirection? textDirection;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextDecoration? textDecoration;
  final FontWeight fontWeight;
  final String fontFamily;
  final Color? textDecorationColor;
  @override
  State<TextErrorLocalizationWidget> createState() => _TextErrorLocalizationWidgetState();
}

class _TextErrorLocalizationWidgetState extends State<TextErrorLocalizationWidget> {
  String languageCode = "en";
  @override
  void didChangeDependencies() {
    Locale myLocale = Localizations.localeOf(context);
    languageCode = myLocale.languageCode;
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: languageCode != "ar"
          ? WrapCrossAlignment.start
          : WrapCrossAlignment.end,
      children: [
        Text(
          widget.text,
          style: TextStyle(
            decoration: widget.textDecoration,
            decorationColor: widget.textDecorationColor,
            fontSize: widget.fontSize,
            color: widget.color,
            fontFamily: widget.fontFamily,
            fontWeight: widget.fontWeight,
          ),
          overflow: widget.textOverFlow,
          maxLines: widget.maxLines,
          textDirection: widget.textDirection,
          textAlign: widget.textAlign,
        ),
      ],
    );
  }
}
