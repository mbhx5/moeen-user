import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';

import '../utils/image_utils.dart';

class BackButtonWidget extends StatelessWidget {
  final String languageCode;
  final bool popUntil;
  const BackButtonWidget({
    super.key,
    required this.languageCode,
    this.popUntil = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (popUntil == true) {
          Navigator.of(context).popUntil((route) => route.isFirst);
        } else {
          Navigator.of(context).pop();
        }
      },
      child: Container(
        height: 5.h,
        width: 10.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.25),
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(1, 2), // changes position of shadow
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SvgPicture.asset(
            languageCode != "ar"
                ? ImageUtils.iconsArrowBackIcon
                : ImageUtils.iconsArrowRight,
            colorFilter: const ColorFilter.mode(ColorUtils.secondaryColor, BlendMode.srcIn),
          ),
        ),
      ),
    );
  }
}
