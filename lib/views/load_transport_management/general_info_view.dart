import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/widgets/custom_buttons/custom_button_new.dart';
import 'package:moeen_user/widgets/custom_text_fields/edit_text_field.dart';
import 'package:stacked/stacked.dart';

import '../../app/locator.dart';
import '../../models/material_type_model.dart';
import '../../utils/api_url.dart';
import '../../utils/image_utils.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../utils/theme.dart';
import '../../view_models/main_view_model.dart';
import '../../widgets/custom_dropdown.dart';
import '../../widgets/custom_tool_tip.dart';
import '../../widgets/loader.dart';

class GeneralInfoView extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
      viewModelBuilder: () => locator<MainViewModel>(),
      disposeViewModel: false,
      onViewModelReady: (model) {
        model.getMaterialTypes();
      },
      builder: (context, model, child) => Scaffold(
        backgroundColor: ColorUtils.white,
        appBar: PreferredSize(
            preferredSize: Size.fromHeight(kToolbarHeight + .5.h),
            child: AppBar(
              elevation: 0,
              backgroundColor: ColorUtils.white,
              automaticallyImplyLeading: false,
              centerTitle: true,
              title: Text(
                "General Information",
                style: TextStyle(
                    color: ColorUtils.secondaryColor,
                    fontFamily: FontUtils.balooBhaiSemiBold,
                    fontSize: 2.2.t
                ),
              ),
              leading: Padding(
                padding: EdgeInsets.only(left: 4.w), // adjust as needed
                child: InkWell(
                  onTap: () => model.navigationService.navigateBack(),
                  borderRadius: BorderRadius.circular(30),
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: ColorUtils.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        )
                      ],
                    ),
                    child: Icon(Icons.arrow_back_rounded, size: 5.i, color: ColorUtils.secondaryColor),
                  ),
                ),
              ),

            )
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SizedBox(height: 2.h),

              //Type of Load
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        "Type of Load",
                        style: TextStyle(
                            color: ColorUtils.secondaryColor,
                            fontFamily: FontUtils.balooBhaiSemiBold,
                            fontSize: 1.8.t
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 1.h),

              //Type of Load List
              SizedBox(
                height: 15.h,
                child: model.materialTypesLoading ?
                Center(child: Loader()) :
                ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: model.materialTypes.length,
                  separatorBuilder: (context, index) => SizedBox(width: 3.w),
                  itemBuilder: (context, index) {
                    final item = model.materialTypes[index];
                    final isFirst = index == 0;
                    final isLast = index == model.materialTypes.length - 1;
                    final isSelected = model.selectedLoadTypeIndex == index;

                    return Container(
                        width: MediaQuery.of(context).size.width * 0.35,
                        // height: 10.h,
                        margin: EdgeInsets.only(
                          left: isFirst ? 4.w : 0.0,
                          right: isLast ? 4.w : 0.0,
                        ),
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: ColorUtils.lightColor,
                            borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: isSelected ? ColorUtils.lighBlue : ColorUtils.borderColor, width: 1),
                        ),
                        child: InkWell(
                          onTap: () => model.selectLoadType(index),
                          borderRadius: BorderRadius.circular(15),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [

                                Expanded(
                                  child: CachedNetworkImage(
                                    imageUrl: "${ApiUrls.image_base_url}/${item.image}",
                                    placeholder: (context, url) => Center(child: Loader()),
                                    errorWidget: (context, url, error) => Icon(Icons.image_not_supported),
                                    fit: BoxFit.cover,
                                  ),
                                ),

                                SizedBox(height: 1.h),

                                Text(
                                  "${item.name}",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: ColorUtils.secondaryColor,
                                      fontSize: 1.8.t,
                                      fontFamily: FontUtils.balooBhaiRegular
                                  ),
                                ),

                                SizedBox(height: .5.h),

                                if (isSelected)
                                  Icon(Icons.check_box_rounded, color: ColorUtils.secondaryColor, size: 6.i)
                                else
                                  Icon(Icons.check_box_outline_blank_rounded, color: ColorUtils.secondaryColor, size: 6.i)

                              ],
                            ),
                          ),
                        )
                    );
                  },
                ),
              ),

              SizedBox(height: 2.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Column(
                  children: [

                    //Number of items
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Number of items",
                          style: TextStyle(
                              color: ColorUtils.darkGrayColor,
                              fontFamily: FontUtils.balooBhaiRegular,
                              fontSize: 1.6.t
                          ),
                        ),

                        SizedBox(width: 2.w),

                        CustomToolTip(
                          message: "Enter the total number of items you want to transport",
                        ),
                      ],
                    ),

                    SizedBox(height: .5.h),

                    //Number of items text field
                    EditTextField(
                      textController: model.itemCountController,
                      hintText: '',
                      textInputType: TextInputType.number,
                    ),

                    SizedBox(height: 2.h),

                    //Pickup Floor
                    if(model.selectedMaterialType.isFloorPickup == 1)
                      Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Pickup Floor",
                          style: TextStyle(
                              color: ColorUtils.darkGrayColor,
                              fontFamily: FontUtils.balooBhaiRegular,
                              fontSize: 1.6.t
                          ),
                        ),

                        SizedBox(width: 2.w),

                        CustomToolTip(
                          message: "This is the floor where the items will be picked up from",
                        ),
                      ],
                    ),

                    if(model.selectedMaterialType.isFloorPickup == 1)
                      SizedBox(height: .5.h),

                    //Pickup Floor Dropdown
                    if(model.selectedMaterialType.isFloorPickup == 1)
                      CustomDropdown<int>(
                      items: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9],
                      value: model.selectedFloor,
                      onChanged: model.setFloor,
                      hintText: "Select items",
                    ),

                    if(model.selectedMaterialType.isFloorPickup == 1)
                      SizedBox(height: 2.h),

                    //Main type of items
                    if(model.selectedMaterialType.subTypes != null)
                      Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            "Main type of items",
                            style: TextStyle(
                                color: ColorUtils.darkGrayColor,
                                fontFamily: FontUtils.balooBhaiRegular,
                                fontSize: 1.6.t
                            ),
                          ),
                        ),
                      ],
                    ),

                    if(model.selectedMaterialType.subTypes != null)
                      SizedBox(height: .5.h),

                    //Main type of items Dropdown
                    if(model.selectedMaterialType.subTypes != null)
                      CustomDropdown<String>(
                      items: model.selectedMaterialType.subTypes!,
                      value: model.selectedItemType,
                      onChanged: model.setItemType,
                      hintText: "",
                    ),

                    if(model.selectedMaterialType.subTypes != null)
                      SizedBox(height: 2.h),

                    //Is there an elevator available?
                    if(model.selectedMaterialType.isFloorPickup == 1)
                      Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Checkbox(
                          value: model.elevatorAvailable,
                          onChanged: model.setElevatorAvailable,
                          activeColor: ColorUtils.secondaryColor,
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity.compact,
                        ),
                        SizedBox(width: 8), // small gap between checkbox & text
                        Expanded(
                          child: Text(
                            "Is there an elevator available?",
                            style: TextStyle(
                                color: ColorUtils.secondaryColor,
                                fontFamily: FontUtils.balooBhaiRegular,
                                fontSize: 1.8.t
                            ),
                          ),
                        ),
                      ],
                    ),

                    if(model.selectedMaterialType.isFloorPickup == 1)
                      SizedBox(height: 1.h),

                    //Are there any items to be disassembled?
                    if(model.selectedMaterialType.isFloorPickup == 1)
                      Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Checkbox(
                          value: model.needsDisassembly,
                          onChanged: model.setNeedsDisassembly,
                          activeColor: ColorUtils.secondaryColor,
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity.compact,
                        ),
                        SizedBox(width: 8), // small gap between checkbox & text
                        Expanded(
                          child: Text(
                            "Are there any items to be disassembled?",
                            style: TextStyle(
                                color: ColorUtils.secondaryColor,
                                fontFamily: FontUtils.balooBhaiRegular,
                                fontSize: 1.8.t
                            ),
                          ),
                        ),
                      ],
                    ),

                    if(model.selectedMaterialType.isFloorPickup == 1)
                      SizedBox(height: 1.h),

                    //Divider
                    if(model.selectedMaterialType.isFloorPickup == 1)
                      Container(
                      height: 1,
                      width: MediaQuery.of(context).size.width,
                      color: ColorUtils.separatorColor,
                      //margin: EdgeInsets.symmetric(vertical: 2.h),
                    ),

                    if(model.selectedMaterialType.isFloorPickup == 1)
                      SizedBox(height: 2.h),

                    //Weight
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            "Weight",
                            style: TextStyle(
                                color: ColorUtils.darkGrayColor,
                                fontFamily: FontUtils.balooBhaiRegular,
                                fontSize: 1.6.t
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: .5.h),

                    //Weight Dropdown
                    CustomDropdown<String>(
                      items: model.weightOptions,
                      value: model.selectedWeight,
                      onChanged: model.setWeight,
                      hintText: "",
                    ),

                    SizedBox(height: 2.h),

                    DottedBorderPlaceholder(),

                    SizedBox(height: 3.h),

                    //Need assistance?
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            "Need assistance?",
                            style: TextStyle(
                                color: ColorUtils.secondaryColor,
                                fontFamily: FontUtils.balooBhaiSemiBold,
                                fontSize: 1.8.t
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 1.h),

                    //I need help with loading/unloading
                    Row(
                      children: [
                        Checkbox(
                          value: model.needAssistance,
                          onChanged: model.setNeedAssistance,
                          activeColor: ColorUtils.secondaryColor,
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity.compact,
                        ),
                        SizedBox(width: 8), // small gap between checkbox & text
                        Expanded(
                          child: Text(
                            "I need help with loading/unloading",
                            style: TextStyle(
                                color: ColorUtils.secondaryColor,
                                fontFamily: FontUtils.balooBhaiRegular,
                                fontSize: 1.8.t
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 2.h),

                    // ✅ Show if checked
                    if (model.needAssistance) ...[
                      Row(
                        children: [
                          Text(
                            "Number of workers",
                            style: TextStyle(
                                color: ColorUtils.secondaryColor,
                                fontFamily: FontUtils.balooBhaiSemiBold,
                                fontSize: 1.8.t
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 8),

                      Row(
                        children: [
                          // Minus button
                          InkWell(
                            onTap: model.decreaseWorkers,
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: EdgeInsets.all(8),
                              child: Icon(Icons.remove, color: ColorUtils.secondaryColor),
                            ),
                          ),
                          // Worker count box
                          Expanded(
                            child: Container(
                              margin: EdgeInsets.symmetric(horizontal: 3.w),
                              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade400),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  model.numberOfWorkers.toString(),
                                  style: TextStyle(
                                      color: ColorUtils.secondaryColor,
                                      fontFamily: FontUtils.balooBhaiSemiBold,
                                      fontSize: 1.8.t
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Plus button
                          InkWell(
                            onTap: model.increaseWorkers,
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: EdgeInsets.all(8),
                              child: Icon(Icons.add, color: ColorUtils.secondaryColor),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 2.h),

                      Row(
                        children: [
                          Text.rich(
                            TextSpan(
                              text: "Price  ",
                              style: TextStyle(
                                  color: ColorUtils.secondaryColor,
                                  fontFamily: FontUtils.balooBhaiSemiBold,
                                  fontSize: 1.8.t
                              ),
                              children: [
                                TextSpan(
                                  text: "${model.calculatePrice()} LYD",
                                  style: TextStyle(
                                      color: ColorUtils.secondaryColor,
                                      fontFamily: FontUtils.balooBhaiSemiBold,
                                      fontSize: 1.8.t
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],

                    SizedBox(height: 3.h),

                    CustomButtonNew(
                      buttonName: "Next",
                      onPressed: model.onNext,
                    ),
                  ],
                ),
              ),

              SizedBox(height: 2.h),

            ],
          ),
        ),
      ),
    );
  }
}

class DottedBorderPlaceholder extends StatefulWidget {
  const DottedBorderPlaceholder({Key? key}) : super(key: key);

  @override
  State<DottedBorderPlaceholder> createState() =>
      _DottedBorderPlaceholderState();
}

class _DottedBorderPlaceholderState extends State<DottedBorderPlaceholder> {
  final List<XFile> _images = [];
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _images.add(pickedFile);
      });
    }
  }

  Widget _buildImageTile(XFile xfile, int index) {
    return Stack(
      children: [
        DottedBorder(
          options: RoundedRectDottedBorderOptions(
              dashPattern: [5, 2],
              strokeWidth: 1,
              color: ColorUtils.borderColor,
              radius: Radius.circular(10)
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.file(
              File(xfile.path),
              width: 25.i,
              height: 25.i,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: GestureDetector(
            onTap: () {
              setState(() {
                _images.removeAt(index);
              });
            },
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.black54,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(4),
              child: const Icon(
                Icons.close,
                color: Colors.white,
                size: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddPhotoTile() {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        height: 25.i,
        width: 25.i,
        decoration: BoxDecoration(
          color: ColorUtils.lightColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: DottedBorder(
          options: RoundedRectDottedBorderOptions(
              dashPattern: [5, 2],
              strokeWidth: 1,
              color: ColorUtils.borderColor,
              radius: Radius.circular(10)
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(CupertinoIcons.add, color: ColorUtils.secondaryColor),
                SizedBox(height: 6),
                Text(
                  "Add Photo",
                  style: TextStyle(
                    color: ColorUtils.secondaryColor,
                    fontFamily: FontUtils.balooBhaiRegular,
                    fontSize: 1.7.t,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _images.isEmpty ?
    GestureDetector(
      onTap: _pickImage,
      child: Container(
        height: 15.h,
        decoration: BoxDecoration(
          color: ColorUtils.lightColor,
          borderRadius: BorderRadius.circular(15),
        ),
        child: DottedBorder(
          options: RoundedRectDottedBorderOptions(
              dashPattern: [5, 2],
              strokeWidth: 1,
              color: ColorUtils.borderColor,
              radius: Radius.circular(15)
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(ImageUtils.imagePickerIcon),
                SizedBox(height: 6),
                GestureDetector(
                  onTap: _pickImage,
                  child: Text.rich(
                    TextSpan(
                      text: "Take a photo or upload from ",
                      style: TextStyle(
                        color: ColorUtils.secondaryColor,
                        fontFamily: FontUtils.balooBhaiRegular,
                        fontSize: 1.7.t,
                      ),
                      children: [
                        TextSpan(
                          text: "here",
                          style: TextStyle(
                            color: ColorUtils.buttonColor,
                            fontFamily: FontUtils.balooBhaiRegular,
                            fontSize: 1.7.t,
                            decoration: TextDecoration.underline,
                            decorationColor: ColorUtils.buttonColor,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Add up to 3 photos to help us verify the load type",
                  style: TextStyle(
                    color: ColorUtils.darkGrayColor,
                    fontFamily: FontUtils.balooBhaiRegular,
                    fontSize: 1.5.t,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    ) :
    SizedBox(
      height: 25.i,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          ..._images.asMap().entries.map((entry) {
            final index = entry.key;
            final xfile = entry.value;
            return Padding(
              padding: EdgeInsets.only(right: 3.w),
              child: _buildImageTile(xfile, index),
            );
          }),
          if (_images.length < 3)
            Padding(
              padding: EdgeInsets.only(right: 3.w),
              child: _buildAddPhotoTile(),
            ),
        ],
      ),
    );
  }
}

