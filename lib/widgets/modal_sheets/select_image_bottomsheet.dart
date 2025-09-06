import 'package:flutter/material.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../utils/color_utils.dart';
import '../../utils/dimensions.dart';
import '../../utils/font_utils.dart';
import '../decoration_widget/bottom_sheet_divider.dart';
import '../decoration_widget/custom_line.dart';
import '../decoration_widget/modal_bottom_sheet_template.dart';
import '../text_widgets/textLocalizationWidget.dart';

typedef SelectedIndex = void Function(int index);

class SelectImageUploadSheet extends StatelessWidget {
  SelectImageUploadSheet({
    super.key,
    required this.selectedIndex,
  });
  final SelectedIndex selectedIndex;
  final List<String> imageOptions = [
    AppLocalizations.of(StackedService.navigatorKey!.currentState!.context)!
        .camera,
    AppLocalizations.of(StackedService.navigatorKey!.currentState!.context)!
        .gallery
  ];
  @override
  Widget build(BuildContext context) {
    return ModalBottomSheetTemplate(
        childWidget: Column(
      children: [
        SizedBox(
          height: 2.h,
        ),
        const BottomSheetDividerWidget(),
        ListView.separated(
          itemCount: imageOptions.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(
              horizontal: Dimensions.horizontalPadding, vertical: 1.h),
          itemBuilder: (context, index) {
            return Material(
              color: ColorUtils.white,
              child: InkWell(
                onTap: () {
                  selectedIndex(index);
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 1.5.h),
                  child: TextLocalizationWidget(
                    text: imageOptions[index],
                    color: ColorUtils.paragraphColor,
                    fontFamily: FontUtils.balooBhaijaanRegular,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            );
          },
          separatorBuilder: (context, index) {
            return CustomLineGrey(
              height: 1.h,
            );
          },
        ),
      ],
    ));
  }
}
