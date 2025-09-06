import 'package:flutter/material.dart';
import 'package:moeen_user/utils/extensions.dart';

import '../../utils/color_utils.dart';
import '../../utils/dimensions.dart';
import '../../utils/font_utils.dart';
import '../../widgets/custom_buttons/custom_button.dart';
import '../../widgets/text_widgets/text_widget.dart';

class SuccessScreen extends StatefulWidget {
  const SuccessScreen({
    super.key,
    required this.title,
    required this.subTitle,
    required this.buttonText,
    required this.onButtonPressed,
    this.onBackPressed,
    required this.image,
  });

  final String image;
  final String title;
  final String subTitle;
  final String buttonText;
  final dynamic onButtonPressed;
  final dynamic onBackPressed;

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {

  String languageCode = "en";

  @override
  void didChangeDependencies() {
    Locale myLocale = Localizations.localeOf(context);
    print('my locale $myLocale');
    languageCode = myLocale.languageCode;
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (widget.onBackPressed != null) {
          widget.onBackPressed();
        }
        return false; // Prevents default back navigation
      },
      child: GestureDetector(
        onTap: () => context.unFocus(),
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          body: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Dimensions.horizontalPadding,
              vertical: Dimensions.verticalPadding,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 2.h,
                  width: double.infinity,
                ),
                if (widget.image != "")
                  SizedBox(
                    height: 35.i,
                    width: 35.i,
                    child: Image.asset(widget.image),
                  ),
                TextWidget(
                  text: widget.title,
                  fontSize: 22,
                  fontFamily: FontUtils.balooBhaiBold,
                  fontWeight: FontWeight.w500,
                  color: ColorUtils.primaryColor,
                ),
                SizedBox(
                  height: 1.5.h,
                ),
                TextWidget(
                  text: widget.subTitle,
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: 3.h,
                ),
              ],
            ),
          ),
          bottomNavigationBar: Container(
            padding: EdgeInsets.symmetric(
              vertical: 2.h,
              horizontal: Dimensions.horizontalPadding,
            ),
            child: CustomButton(
              buttonName: widget.buttonText,
              onPressed: widget.onButtonPressed,
            ),
          ),
        ),
      ),
    );
  }
}
