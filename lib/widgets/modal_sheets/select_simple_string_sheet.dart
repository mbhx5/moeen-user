// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:moeen_user/utils/extensions.dart';

import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../custom_text_fields/custom_text_field_icons.dart';
import '../decoration_widget/bottom_sheet_divider.dart';
import '../decoration_widget/custom_line.dart';
import '../decoration_widget/modal_bottom_sheet_template.dart';
import '../text_widgets/text_widget.dart';

typedef SelectedIndex = void Function(int index);

class SelectSimpleStringBottomSheet extends StatefulWidget {
  const SelectSimpleStringBottomSheet({
    super.key,
    required this.stringList,
    required this.selectedIndex,
    this.showSearch = false,
    this.showTitle = false,
  });

  final List stringList;
  final SelectedIndex selectedIndex;
  final bool showSearch;
  final bool showTitle;

  @override
  State<SelectSimpleStringBottomSheet> createState() =>
      _SelectSimpleStringBottomSheetState();
}

class _SelectSimpleStringBottomSheetState
    extends State<SelectSimpleStringBottomSheet> {
  List localList = [];
  TextEditingController textController = TextEditingController();

  void searchFunction() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        localList = widget.stringList
            .where((element) => element
                .toString()
                .toLowerCase()
                .contains(textController.text.toLowerCase()))
            .toList();
      });
    });
  }

  @override
  void initState() {
    super.initState();
    localList = List.from(widget.stringList);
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

        if (widget.stringList.length > 8)
          widget.showSearch
              ? CustomTextFieldWithIcons(
                  textController: textController,
                  hintText: "Search",
                  onChanged: (String val) {
                    print("Original List");
                    print(widget.stringList);

                    localList = widget.stringList
                        .where((element) => element
                            .toString()
                            .toLowerCase()
                            .contains(val.toLowerCase()))
                        .toList();
                    searchFunction();
                    print("Filtered List");
                    print(localList);
                  },
                )
              : const SizedBox(),
        widget.showTitle
            ? TextWidget(
                text: "Sort Loads by",
                fontSize: 24,
                color: ColorUtils.primaryColor,
                fontWeight: FontWeight.w600,
                fontFamily: FontUtils.balooBhaijaanRegular,
              )
            : const SizedBox(),
        // search box
        Container(
          constraints: BoxConstraints(
              maxHeight: 64.h,
              minHeight: widget.stringList.length > 8 ? 64.h : 0.0),
          child: ListView.separated(
            itemCount: localList.length,
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(vertical: 1.h),
            itemBuilder: (context, index) {
              return Material(
                color: ColorUtils.white,
                child: InkWell(
                  onTap: () {
                    int originalListIndex = widget.stringList
                        .indexWhere((element) => element == localList[index]);
                    widget.selectedIndex(originalListIndex);
                  },
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 1.h, horizontal: 2.w),
                    child: TextWidget(
                        text: localList[index],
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
