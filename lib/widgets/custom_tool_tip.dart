import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:moeen_user/utils/image_utils.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';

import '../utils/font_utils.dart';

class CustomToolTip extends StatelessWidget {

  String message;
  CustomToolTip({Key? key, required this.message}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Tooltip(
        message: message,
        textStyle: TextStyle(
            color: ColorUtils.secondaryColor,
            fontFamily: FontUtils.balooBhaiRegular,
            fontSize: 1.6.t
        ),
        triggerMode: TooltipTriggerMode.tap,
        decoration: BoxDecoration(
            color: ColorUtils.lightgreen,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
                color: ColorUtils.buttonColor,
                width: 1
            )
        ),
        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
        child: SvgPicture.asset(ImageUtils.infoIcon)
    );
  }
}
