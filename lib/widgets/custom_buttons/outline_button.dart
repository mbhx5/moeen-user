import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../utils/dimensions.dart';
import '../../utils/extensions.dart';
import '../../utils/image_utils.dart';

class OutlineButton extends StatefulWidget {

  final String buttonName;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final double? elevation;
  bool isLoading;
  final Color outlineColor;
  final Color textColor;

  OutlineButton({
    Key? key,
    required this.buttonName,
    required this.onPressed,
    this.backgroundColor = ColorUtils.buttonColor,
    this.elevation = 0,
    this.isLoading = false,
    this.outlineColor = ColorUtils.outlineColor,
    this.textColor = ColorUtils.secondaryColor,
  }) : super(key: key);

  @override
  State<OutlineButton> createState() => _OutlineButtonState();
}

class _OutlineButtonState extends State<OutlineButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.isLoading ? (){} : widget.onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorUtils.white,
        foregroundColor: ColorUtils.white,
        padding: EdgeInsets.symmetric(horizontal: 0, vertical: 1.6.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(
            color: widget.outlineColor
          )
        ),
        elevation: widget.elevation,
      ),
      child: Container(
        //height: 3.h,
        width: double.infinity,
        child: widget.isLoading ? Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LoadingAnimationWidget.beat(
              color: ColorUtils.white,
              size: 6.i,
            ),
          ],
        ) : Text(
          widget.buttonName,
          textAlign: TextAlign.center,
          style: TextStyle(
                  fontFamily: FontUtils.balooBhaijaanRegular,
                  fontSize: 1.8.t,
                  color: widget.textColor),
        ),
      ),
    );
  }
}
