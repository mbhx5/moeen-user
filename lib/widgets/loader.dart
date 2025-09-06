import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:moeen_user/utils/image_utils.dart';
import 'package:moeen_user/utils/color_utils.dart';

class Loader extends StatelessWidget {

  Loader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Lottie.asset(
        ImageUtils.loader,
        delegates: LottieDelegates(
          values: [
            ValueDelegate.color(
              const ['**'], // Applies to all color key paths
              value: ColorUtils.primaryColor, // Change to your desired color
            ),
          ],
        ),
      ),
    );
  }
}
