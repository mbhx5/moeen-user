
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/widgets/text_widgets/text_widget.dart';

import '../utils/font_utils.dart';

class ProfileWidget extends StatelessWidget {
  final String textType;
  final String text;
  final String image;
  final bool verified;
  final dynamic onButtonTap;

  const ProfileWidget(
      {super.key,
      required this.textType,
      required this.text,
      this.onButtonTap,
      required this.image,
      this.verified = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onButtonTap,
          child: Container(
            color: Colors.transparent,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      height: 12.i,
                      width: 12.i,
                      decoration: const BoxDecoration(
                          color: Color(0xffE5FCF2), shape: BoxShape.circle),
                      child: Center(child: SvgPicture.asset(image)),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextWidget(
                          text: textType,
                          color: Colors.black,
                          fontFamily: FontUtils.balooBhaijaanRegular,
                          fontSize: 1.8.t,
                        ),
                        TextWidget(
                          text: text,
                          color: const Color(0xff808080),
                          fontSize: 1.8.t,
                          fontFamily: FontUtils.balooBhaiSemiBold,
                        ),
                      ],
                    )
                  ],
                ),
                if (textType == "Change Password" ||
                    textType == "تغيير كلمة المرور")
                  Icon(
                    textType == "Change Password"
                        ? Icons.keyboard_arrow_right_outlined
                        : Icons.keyboard_arrow_left_outlined,
                    color: const Color(0xff767676),
                  )
              ],
            ),
          ),
        ),
        if (textType != "Change Password")
          SizedBox(
            height: 25,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  height: 1,
                  color: const Color(0xffEDEDED),
                  width: MediaQuery.of(context).size.width * 0.83,
                )
              ],
            ),
          ),
      ],
    );
  }
}
