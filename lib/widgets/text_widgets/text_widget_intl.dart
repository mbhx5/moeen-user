import 'package:flutter/material.dart';

class TextIntlConstWidget extends StatefulWidget {
  const TextIntlConstWidget({
    Key? key,
    required this.text,
    this.style,
    this.textOverFlow,
    this.maxLines,
    this.textDirection,
    this.textAlign,
  }) : super(key: key);
  final String text;
  final TextStyle? style;
  final TextOverflow? textOverFlow;
  final TextDirection? textDirection;
  final TextAlign? textAlign;
  final int? maxLines;
  @override
  State<TextIntlConstWidget> createState() => _TextIntlConstWidgetState();
}

class _TextIntlConstWidgetState extends State<TextIntlConstWidget> {
  @override
  Widget build(BuildContext context) {
    return Text(
      widget.text,
      style: widget.style,
      overflow: widget.textOverFlow,
      maxLines: widget.maxLines,
      textDirection: widget.textDirection,
      textAlign: widget.textAlign,
    );
  }
}
