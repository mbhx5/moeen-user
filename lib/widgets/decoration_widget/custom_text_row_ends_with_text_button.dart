import 'package:flutter/material.dart';
import 'package:moeen_user/Utils/extensions.dart';
import 'package:moeen_user/utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../utils/theme.dart';
import '../../widgets/decoration_widget/custom_text_button_no_padding.dart';
import '../../widgets/text_widgets/text_widget_intl.dart';

class CustomTextRowEndsWithTextButton extends StatelessWidget {
  const CustomTextRowEndsWithTextButton({
    super.key,
    this.mainAxisAlignment = MainAxisAlignment.center,
    this.onTextPressed,
    required this.endText,
    required this.startText,
    required this.color,
  });

  final MainAxisAlignment mainAxisAlignment;
  final String endText;
  final String startText;
  final Color color;
  final Function()? onTextPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextIntlConstWidget(
          text: startText,
          style: TextStyle(
              color: ColorUtils.darkGrayColor,
              fontFamily: FontUtils.balooBhaiRegular,
              fontSize: 1.6.t
          ),
        ),
        CustomTextButtonNoPadding(
          text: TextIntlConstWidget(
            text: endText,
            style: TextStyle(
                color: color,
                fontFamily: FontUtils.balooBhaiRegular,
                fontSize: 1.6.t,
                decorationColor: color,
                decoration: TextDecoration.underline),
          ),
          onTextPressed: onTextPressed,
        )
      ],
    );
  }
}
