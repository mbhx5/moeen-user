import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../utils/dimensions.dart';
import '../../utils/extensions.dart';
import '../../utils/image_utils.dart';

class CustomButton extends StatefulWidget {

  final String buttonName;
  final TextStyle? buttonTextStyle;
  final VoidCallback? onPressed;
  final Color buttonInsideColor;
  final Color buttonBorderColor;
  final Color? arrowRightColor;
  final Color textColor;
  final dynamic buttonHeight;
  final Widget? differentChild;
  final double? elevation;
  final bool showArrowRight;
  bool isLoading;

  CustomButton({
    Key? key,
    required this.buttonName,
    required this.onPressed,
    this.buttonTextStyle,
    this.buttonInsideColor = ColorUtils.primaryColor,
    this.buttonBorderColor = ColorUtils.primaryColor,
    this.buttonHeight = 40.0,
    this.differentChild,
    this.arrowRightColor = Colors.black,
    this.elevation,
    this.textColor = Colors.black,
    this.showArrowRight = true,
    this.isLoading = false,
  }) : super(key: key);

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: widget.buttonInsideColor,
        foregroundColor: widget.buttonTextStyle == null
            ? ColorUtils.white
            : widget.buttonTextStyle!.color,
        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Dimensions.buttonRoundCorner),
          side: BorderSide(color: widget.buttonBorderColor),
        ),
        elevation: widget.elevation ?? 2,
      ),

//       ButtonStyle(
//         backgroundColor: MaterialStateProperty.all(widget.buttonInsideColor),
//         foregroundColor: MaterialStateProperty.all(ColorUtils.white),
//
// splashFactory: ,        shape: MaterialStateProperty.all(
//           RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(Dimensions.roundCorner),
//             side: BorderSide(color: widget.buttonBorderColor),
//           ),
//         ),
//         elevation: MaterialStateProperty.all(2),
//       ),

      onPressed: widget.isLoading ? (){} : widget.onPressed,
      child: SizedBox(
        height: widget.buttonHeight,
        child: widget.isLoading ? widget.differentChild ?? LoadingAnimationWidget.staggeredDotsWave(
          color: ColorUtils.secondaryColor,
          size: 5.i,
        ) : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.buttonName,
                  textAlign: TextAlign.center,
                  style: widget.onPressed == null
                      ? TextStyle(
                          fontFamily: FontUtils.balooBhaiBold,
                          fontSize: 16,
                          color: ColorUtils.white)
                      : widget.buttonTextStyle ??
                          TextStyle(
                              fontFamily: FontUtils.balooBhaiSemiBold,
                              fontSize: 16,
                              color: widget.textColor),
                ),
                Visibility(
                  visible: widget.showArrowRight,
                  child: SizedBox(
                    width: 2.w,
                  ),
                ),
                Visibility(
                  visible: widget.showArrowRight,
                  child: SvgPicture.asset(ImageUtils.iconsArrowRight,
                      colorFilter: ColorFilter.mode(
                          widget.onPressed == null
                              ? ColorUtils.white
                              : widget.arrowRightColor ?? Colors.transparent,
                          BlendMode.srcIn)),
                )
              ],
            ),
      ),
    );
  }
}
