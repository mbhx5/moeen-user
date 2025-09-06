import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:moeen_user/utils/image_utils.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/widgets/custom_buttons/custom_button_new.dart';
import 'package:moeen_user/widgets/custom_buttons/outline_button.dart';

import '../../utils/font_utils.dart';
import '../custom_buttons/custom_button.dart';

class FilePickerDialog extends StatelessWidget {

  final Function()? onCameraTap;
  final Function()? onGalleryTap;

  const FilePickerDialog({super.key, this.onCameraTap, this.onGalleryTap});

  @override
  Widget build(BuildContext context) {

    return AlertDialog(
      backgroundColor: ColorUtils.bgColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      //contentPadding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 10.w),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          SvgPicture.asset(ImageUtils.uploadedIcon),

          SizedBox(height: 1.h),

          Text(
            "Select Image",
            style: TextStyle(
              color: ColorUtils.secondaryColor,
              fontSize: 2.t,
              fontFamily: FontUtils.balooBhaiBold,
            ),
          ),

          SizedBox(height: 1.h),

          Text(
            "Choose an option to upload your image.",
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
                child: CustomButtonNew(
                  buttonName: "Gallery",
                  onPressed: onGalleryTap,
                ),
              ),

              SizedBox(width: 10,),

              Expanded(
                child: CustomButtonNew(
                  buttonName: "Camera",
                  onPressed: onCameraTap,
                ),
              ),
            ],
          ),


        ],
      ),
    );
  }
}
