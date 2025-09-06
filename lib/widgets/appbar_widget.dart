// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:moeen_user/widgets/back_button.dart';
import 'package:moeen_user/widgets/text_widgets/text_widget_intl.dart';

import '../utils/theme.dart';

class AppBarWidget extends StatefulWidget {
  final String? text;
  final bool popUntil;
  final Color? color;
  const AppBarWidget({
    super.key,
    this.text,
    this.color = const Color(0xFF00E181),
    this.popUntil = false,
  });

  @override
  State<AppBarWidget> createState() => _AppBarWidgetState();
}

class _AppBarWidgetState extends State<AppBarWidget> {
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
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Directionality(
        textDirection:
            languageCode != "ar" ? TextDirection.ltr : TextDirection.rtl,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            BackButtonWidget(
              languageCode: languageCode,
              popUntil: widget.popUntil,
            ),
            const SizedBox(),
            TextIntlConstWidget(
              text: widget.text ?? "",
              style: MyTheme.semiHeadingThemeColor24px
                  .copyWith(fontWeight: FontWeight.w600, color: widget.color),
            ),
            const SizedBox(),
            const SizedBox(),
            const SizedBox()
          ],
        ),
      ),
    );
  }
}
