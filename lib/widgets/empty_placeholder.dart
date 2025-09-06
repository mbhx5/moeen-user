import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:moeen_user/Utils/extensions.dart';

import '../utils/image_utils.dart';
import '../utils/color_utils.dart';
import '../utils/font_utils.dart';

class EmptyPlaceholder extends StatelessWidget {

  String message;
  EmptyPlaceholder({Key? key, required this.message}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          Image.asset(ImageUtils.emptyPlaceholderImage, height: 50.i,),

          SizedBox(height: 4.h,),

          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: ColorUtils.secondaryColor,
              fontFamily: FontUtils.balooBhaiSemiBold,
              fontSize: 1.8.t
            ),
          ),

        ],
      ),
    );
  }
}
