import 'package:flutter/material.dart';

import '../../utils/color_utils.dart';

class BottomSheetDividerWidget extends StatelessWidget {
  const BottomSheetDividerWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Container(
        width: 50,
        height: 5,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: ColorUtils.lightGrayColor,
            borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
