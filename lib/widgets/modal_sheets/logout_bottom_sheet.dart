import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:moeen_user/utils/image_utils.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/widgets/custom_buttons/custom_button_new.dart';
import 'package:moeen_user/widgets/custom_buttons/outline_button.dart';

import '../../utils/font_utils.dart';
import '../custom_buttons/custom_button.dart';

class LogoutBottomSheet extends StatelessWidget {
  final Function()? onYesTap;

  const LogoutBottomSheet({super.key, this.onYesTap});

  @override
  Widget build(BuildContext context) {

    return AlertDialog(
      backgroundColor: ColorUtils.bgColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      contentPadding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 4.w),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          SvgPicture.asset(ImageUtils.alertIcon),

          SizedBox(height: 1.h),

          Text(
            "Securely Log Out",
            style: TextStyle(
              color: ColorUtils.secondaryColor,
              fontSize: 2.t,
              fontFamily: FontUtils.balooBhaiBold,
            ),
          ),

          SizedBox(height: 1.h),

          Text(
            "Logging out will end your current session.\nYou can always log back in at any time.",
            style: TextStyle(
              color: ColorUtils.darkGrayColor,
              fontSize: 1.6.t,
              fontFamily: FontUtils.balooBhaiRegular,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(
            height: 20,
          ),

          Row(
            children: [

              Expanded(
                child: OutlineButton(
                  buttonName: "Stay Logged In",
                  onPressed: (){
                    Navigator.pop(context);
                  },
                ),
              ),

              SizedBox(width: 10,),

              Expanded(
                child: CustomButtonNew(
                  buttonName: "log out",
                  onPressed: onYesTap,
                ),
              ),
            ],
          ),


        ],
      ),
    );
  }
}
