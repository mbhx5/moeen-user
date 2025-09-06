// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';
import 'package:moeen_user/widgets/decoration_widget/bottom_sheet_divider.dart';
import 'package:moeen_user/widgets/decoration_widget/custom_line.dart';
import 'package:moeen_user/widgets/decoration_widget/modal_bottom_sheet_template.dart';
import 'package:moeen_user/widgets/text_widgets/textLocalizationWidget.dart';
import 'package:moeen_user/widgets/text_widgets/text_widget.dart';
import '../../models/material_type_model.dart';
 import 'package:moeen_user/models/material_type_model.dart';
typedef SelectedIndex = void Function(int index);

class MaterialTypeBottomSheet extends StatefulWidget {
  const MaterialTypeBottomSheet({
    super.key,
    required this.stringList,
    required this.selectedIndex,
    this.showSearch = false,
    this.showTitle = false,
  });

  final List<MaterialTypeModel>? stringList;
  final SelectedIndex selectedIndex;
  final bool showSearch;
  final bool showTitle;

  @override
  State<MaterialTypeBottomSheet> createState() =>
      _MaterialTypeBottomSheetState();
}

class _MaterialTypeBottomSheetState extends State<MaterialTypeBottomSheet> {
  // List localList = [];
  TextEditingController textController = TextEditingController();

  // void searchFunction() {
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     setState(() {
  //       localList = widget.stringList
  //           .where((element) => element
  //               .toString()
  //               .toLowerCase()
  //               .contains(textController.text.toLowerCase()))
  //           .toList();
  //     });
  //   });
  // }

  String languageCode = "en";

  @override
  void didChangeDependencies() {
    Locale myLocale = Localizations.localeOf(context);
    print('my locale $myLocale');
    languageCode = myLocale.languageCode;
    super.didChangeDependencies();
  }

  @override
  void initState() {
    super.initState();
    // localList = List.from(widget.stringList);
  }

  @override
  Widget build(BuildContext context) {
    return ModalBottomSheetTemplate(
        childWidget: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 1.h,
        ),
        const BottomSheetDividerWidget(),
        SizedBox(
          height: 1.h,
        ),

        // if (widget.stringList.length > 8)
        //   widget.showSearch
        //       ? CustomTextFieldWithIcons(
        //           textController: textController,
        //           hintText: "Search",
        //           onChanged: (String val) {
        //             print("Original List");
        //             print(widget.stringList);

        //             localList = widget.stringList
        //                 .where((element) => element
        //                     .toString()
        //                     .toLowerCase()
        //                     .contains(val.toLowerCase()))
        //                 .toList();
        //             searchFunction();
        //             print("Filtered List");
        //             print(localList);
        //           },
        //         )
        //       : const SizedBox(),
        widget.showTitle
            ? TextLocalizationWidget(
                text: AppLocalizations.of(context)!.selectMaterialType,
                fontSize: 24,
                color: ColorUtils.primaryColor,
                fontWeight: FontWeight.w600,
                fontFamily: FontUtils.balooBhaijaanRegular,
              )
            : const SizedBox(),
        // search box
        SizedBox(
          height: widget.stringList!.length > 5 ? 39.h : null,
          child: ListView.separated(
            itemCount: widget.stringList?.length ?? 0,
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(vertical: 1.h),
            itemBuilder: (context, index) {
              return Material(
                color: ColorUtils.white,
                child: InkWell(
                  onTap: () {
                    int originalListIndex = index;
                    widget.selectedIndex(originalListIndex);
                    Navigator.of(context).pop();
                  },
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 1.h, horizontal: 2.w),
                    child: TextWidget(
                        text: widget.stringList?[index].name ?? "",
                        fontSize: 14,
                        fontFamily: FontUtils.balooBhaijaanRegular,
                        color: ColorUtils.paragraphColor),
                  ),
                ),
              );
            },
            separatorBuilder: (context, index) {
              return CustomLineGrey(
                height: 0.5.h,
              );
            },
          ),
        ),
      ],
    ));
  }
}
