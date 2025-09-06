import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:moeen_user/utils/api_url.dart';
import 'package:moeen_user/utils/image_utils.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/widgets/custom_buttons/custom_button_new.dart';
import 'package:moeen_user/widgets/custom_buttons/outline_button.dart';
import 'package:stacked/stacked.dart';

import '../../utils/font_utils.dart';
import '../custom_buttons/custom_button.dart';

class EditImageBottomSheet extends StatelessWidget {

  final Function()? onUpdateTap;
  final Function()? onDeleteTap;
  dynamic file;
  bool isDelete;
  bool isApproved;

  EditImageBottomSheet({super.key, required this.file, this.onUpdateTap, this.onDeleteTap, this.isDelete = true, this.isApproved = false});

  @override
  Widget build(BuildContext context) {
    //print("Image Url: ${ApiUrls.image_base_url}$file");
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      color: ColorUtils.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.max,
            children: [

              IconButton(
                  onPressed: (){
                    Navigator.pop(context);
                  },
                  icon: SvgPicture.asset(ImageUtils.closeIcon)
              ),

            ],
          ),

          if (file is String)
            Image.network(
            "${ApiUrls.image_base_url}/$file",
            // width: 200,
            height: MediaQuery.of(context).size.height * .6,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 50),
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return SizedBox(
                  height: MediaQuery.of(context).size.height * .6,
                  child: Center(child: CircularProgressIndicator(color: ColorUtils.stepperColor)),
                );
              },
          ),

          if (file is XFile)
            Image.file(
            File(file.path),
            // width: 200,
            height: MediaQuery.of(context).size.height * .6,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 50),
          ),

          SizedBox(height: 4.h),

          if(!isApproved)
            CustomButtonNew(
            buttonName: "Update your photo",
            onPressed: onUpdateTap,
          ),

          if(isDelete || !isApproved)
            SizedBox(height: 1.h),

          if(isDelete)
            OutlineButton(
            buttonName: "Delete this photo",
            onPressed: onDeleteTap,
          ),

          SizedBox(height: 1.h),

        ],
      ),
    );
  }
}
