import 'package:flutter/material.dart';

import 'package:moeen_user/utils/image_utils.dart';
import 'package:lottie/lottie.dart';



class NoDataFound extends StatelessWidget {

  double height;

  NoDataFound({Key? key, required this.height}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Lottie.asset(ImageUtils.noDataIcon, height: height),
    );
  }
}
