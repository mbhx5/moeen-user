import 'package:flutter/material.dart';
import '../../utils/color_utils.dart';
import '../../utils/extensions.dart';

class CustomLineGrey extends StatelessWidget {
  const CustomLineGrey({
    super.key,
    this.height,
  });

  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 4.h,
      // color: ColorUtils.themeColor,
      margin: EdgeInsets.only(bottom: 2.h),
      child: OverflowBox(
        maxWidth: MediaQuery.of(context).size.width,
        child: const Center(
          child: Divider(
            color: ColorUtils.grayColor,
            thickness: 0.4,
          ),
        ),
      ),
    );
  }
}

class CustomLineGreyHeight2h extends StatelessWidget {
  const CustomLineGreyHeight2h({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 2.h,
      child: OverflowBox(
        maxWidth: MediaQuery.of(context).size.width,
        child: const Center(
          child: Divider(
            color: ColorUtils.grayColor,
            thickness: 0.4,
          ),
        ),
      ),
    );
  }
}

class CustomLineGreyNoOverFlow extends StatelessWidget {
  const CustomLineGreyNoOverFlow({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 3.h,
      child: const Divider(
        color: ColorUtils.grayColor,
        thickness: 0.4,
      ),
    );
  }
}
