// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';

import 'package:moeen_user/widgets/text_widgets/text_widget.dart';

class PickDropWidget extends StatefulWidget {
  String? address1;
  String? address;
  Axis? scrollDirection;
  PickDropWidget({super.key, this.address, this.address1, this.scrollDirection});

  @override
  State<PickDropWidget> createState() => _PickDropWidgetState();
}

class _PickDropWidgetState extends State<PickDropWidget> {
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
      padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 7),
      child: widget.scrollDirection == Axis.vertical
          ? Directionality(
              textDirection:
                  languageCode != "ar" ? TextDirection.ltr : TextDirection.rtl,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(
                    width: 15,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const SizedBox(height: 5),
                      Container(
                        height: 12,
                        width: 12,
                        decoration: const BoxDecoration(
                            shape: BoxShape.circle, color: Color(0xff00E181)),
                      ),
                      const SizedBox(
                        height: 1,
                      ),
                      Container(
                        height: 50,
                        width: 2,
                        color: const Color(0xffE4DFDF),
                      ),
                      const SizedBox(
                        height: 1,
                      ),
                      Container(
                        height: 12,
                        width: 12,
                        decoration: const BoxDecoration(
                          color: Color(0xff00E181),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.75,
                            child: TextWidget(
                              text: AppLocalizations.of(context)!.pickup_location,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.75,
                            child: TextWidget(
                              text: "${widget.address}",
                              fontWeight: FontWeight.w400,
                              color: Color(0xff767676),
                              fontSize: 12,
                              textOverFlow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.75,
                            child: TextWidget(
                              text: AppLocalizations.of(context)!.drop_off_location,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.6,
                                child: TextWidget(
                                  text: "${widget.address1}",
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff767676),
                                  fontSize: 12,
                                  textOverFlow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            )
          : Directionality(
              textDirection:
                  languageCode != "ar" ? TextDirection.ltr : TextDirection.rtl,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(
                    width: 15,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      //const SizedBox(height: 5),
                      Container(
                        height: 12,
                        width: 12,
                        decoration: const BoxDecoration(
                            shape: BoxShape.circle, color: Color(0xff00E181)),
                      ),
                      const SizedBox(
                        height: 1,
                      ),
                      Container(
                        height: 60,
                        width: 2,
                        color: const Color(0xffE4DFDF),
                      ),
                      const SizedBox(
                        height: 1,
                      ),
                      Container(
                        height: 12,
                        width: 12,
                        decoration: const BoxDecoration(
                          color: Color(0xff00E181),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              text: AppLocalizations.of(context)!.pickup_location,
                              color: ColorUtils.secondaryColor,
                              fontSize: 2.t,
                              fontFamily: FontUtils.balooBhaijaanSemiBold,
                            ),
                            TextWidget(
                              text: "${widget.address}",
                              color: ColorUtils.fillColor,
                              fontSize: 1.5.t,
                              fontFamily: FontUtils.balooBhaijaanRegular,
                              textOverFlow: TextOverflow.ellipsis,
                              maxLines: 2,
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              text: AppLocalizations.of(context)!.drop_off_location,
                              color: ColorUtils.secondaryColor,
                              fontSize: 2.t,
                              fontFamily: FontUtils.balooBhaijaanSemiBold,
                            ),
                            TextWidget(
                              text: "${widget.address1}",
                              color: ColorUtils.fillColor,
                              fontSize: 1.5.t,
                              fontFamily: FontUtils.balooBhaijaanRegular,
                              textOverFlow: TextOverflow.ellipsis,
                              maxLines: 2,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
