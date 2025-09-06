
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moeen_user/models/body_type_model.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/views/towing_booking_management/towing_book.dart';
import 'package:moeen_user/widgets/custom_buttons/custom_button_new.dart';
import 'package:stacked/stacked.dart';
import '../../app/locator.dart';
import '../../utils/api_url.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../utils/theme.dart';
import '../../view_models/main_view_model.dart';
import '../../widgets/custom_text_fields/edit_text_field.dart';
import '../../widgets/loader.dart';

class TowingGeneralInformation extends StatefulWidget {

  const TowingGeneralInformation({super.key});

  @override
  State<TowingGeneralInformation> createState() => _TowingGeneralInformationState();
}

class _TowingGeneralInformationState extends State<TowingGeneralInformation> {

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  BodyTypeModel? selectedBodyType;
  String selectedIssue = "";
  String error = "";

  TextEditingController regNumController = TextEditingController();
  TextEditingController passengerController = TextEditingController();
  FocusNode regNumFocus = FocusNode();
  FocusNode passengerFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    regNumController.clear();
    passengerController.clear();
    regNumFocus.unfocus();
    passengerFocusNode.unfocus();
  }

  @override
  void dispose() {
    super.dispose();
    regNumController.dispose();
    passengerController.dispose();
    regNumFocus.dispose();
    passengerFocusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) async {
          model.getBodyTypes();
        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return Scaffold(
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
            bottomNavigationBar: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
              child: CustomButtonNew(
                  buttonName: "Next",
                  onPressed: (){

                    if(selectedBodyType == null){
                      error = "Vehicle body type is required!";
                      setState(() {});
                      return;
                    }

                    bool isValidated = formKey.currentState!.validate();
                    if (isValidated) {
                      model.navigationService.navigateTo(to: TowingBook(
                          selectedBodyType: selectedBodyType!,
                          regNum: regNumController.text,
                          passenger: passengerController.text,
                          issue: selectedIssue,
                      ));
                    }
                  }
              ),
            ),
            body: SingleChildScrollView(
              //padding: const EdgeInsets.all(16.0),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                    SizedBox(height: 3.h),

                    //Select the vehicule type
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: Row(
                        children: [

                          Text(
                            "Select the vehicle type",
                            style: TextStyle(
                                fontFamily: FontUtils.balooBhaiSemiBold,
                                fontSize: 1.8.t,
                                color: ColorUtils.secondaryColor
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 1.h),

                    //Select the vehicule type
                    SizedBox(
                      height: 18.h,
                      child: model.bodyTypesLoading ?
                          Center(child: Loader()) :
                      ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: model.bodyTypes.length,
                        separatorBuilder: (context, index) => SizedBox(width: 3.w),
                        itemBuilder: (context, index) {
                          final item = model.bodyTypes[index];
                          final isFirst = index == 0;
                          final isLast = index == model.bodyTypes.length - 1;

                          return Container(
                              width: MediaQuery.of(context).size.width * 0.35,
                              // height: 10.h,
                              margin: EdgeInsets.only(
                                left: isFirst ? 4.w : 0.0,
                                right: isLast ? 4.w : 0.0,
                              ),
                              decoration: BoxDecoration(
                                color: ColorUtils.lightColor,
                                borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color: ColorUtils.borderColor,
                                    width: 1,
                                  )
                              ),
                              child: InkWell(
                                onTap: (){
                                  selectedBodyType = item;
                                  error = "";
                                  setState(() {});
                                },
                                borderRadius: BorderRadius.circular(15),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [

                                      SizedBox(
                                        //width: MediaQuery.of(context).size.width * 0.35,
                                        height: 12.i,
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
                                        style: TextStyle(
                                            color: ColorUtils.secondaryColor,
                                            fontSize: 1.5.t,
                                            fontFamily: FontUtils.balooBhaiRegular
                                        ),
                                      ),

                                      SizedBox(height: 1.h),

                                      Container(
                                        height: 5.i,
                                        width: 5.i,
                                        decoration: BoxDecoration(
                                          color: selectedBodyType == item ? ColorUtils.lightGreen2 : ColorUtils.transparent,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: ColorUtils.darkGrayColor,
                                            width: 2
                                          )
                                        ),
                                      ),

                                    ],
                                  ),
                                ),
                              )
                          );
                        },
                      ),
                    ),

                    if(error.isNotEmpty)
                      SizedBox(height: .8.h),

                    if(error.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [

                            Expanded(
                              child: Text(
                                error,
                                style: TextStyle(
                                  color: ColorUtils.errorColor,
                                  fontFamily: FontUtils.balooBhaiRegular,
                                  fontSize: 1.5.t,
                                ),
                              ),
                            ),

                          ],
                        ),
                      ),

                    SizedBox(height: 3.h),

                    //Registration number
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6.w),
                      child: Row(
                        children: [

                          Text(
                            "Registration number",
                            style: TextStyle(
                              fontSize: 1.6.t,
                              fontFamily: FontUtils.balooBhaiRegular,
                              color: ColorUtils.paragraphColor,
                            ),
                          ),

                        ],
                      ),
                    ),

                    SizedBox(height: .5.h),

                    //Registration number
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6.w),
                      child: EditTextField(
                        textController: regNumController,
                        focusNode: regNumFocus,
                        hintText: "",
                        textInputType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        maxLength: 10,
                        textCapitalization: TextCapitalization.words,
                        validator: (value) {
                          if (regNumController.text.isEmpty) {
                            return "Registration number is required!";
                          }
                          return null;
                        },
                      ),
                    ),

                    SizedBox(height: 3.h),

                    //Number of passengers
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6.w),
                      child: Row(
                        children: [

                          Text(
                            "Number of passengers",
                            style: TextStyle(
                              fontSize: 1.6.t,
                              fontFamily: FontUtils.balooBhaiRegular,
                              color: ColorUtils.paragraphColor,
                            ),
                          ),

                        ],
                      ),
                    ),

                    SizedBox(height: .5.h),

                    //Number of passengers
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6.w),
                      child: EditTextField(
                        textController: passengerController,
                        focusNode: passengerFocusNode,
                        hintText: "",
                        textInputType: TextInputType.number,
                        textInputAction: TextInputAction.done,
                        validator: (value) {
                          if (passengerController.text.isEmpty) {
                            return "Number of passengers is required!";
                          }
                          return null;
                        },
                      ),
                    ),

                    SizedBox(height: 3.h,),

                    //Issue
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6.w),
                      child: Row(
                        children: [

                          Text(
                            "Issue",
                            style: TextStyle(
                              fontSize: 1.6.t,
                              fontFamily: FontUtils.balooBhaiRegular,
                              color: ColorUtils.paragraphColor,
                            ),
                          ),

                        ],
                      ),
                    ),

                    SizedBox(height: .5.h),

                    //Issue
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6.w),
                      child: Row(
                        children: [

                          Expanded(
                            child: DropdownButtonFormField(
                                items: [
                                  ...model.towingIssues.map((value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Row(
                                        children: [
                                          Text(
                                            "${value}",
                                            style: MyTheme.textFieldStyle,
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ],
                                onChanged: (data) async{
                                  selectedIssue = data!;
                                  setState(() {});
                                },
                                validator: (value) {
                                  if (selectedIssue.isEmpty) {
                                    return "Issue is required!";
                                  }
                                  return null;
                                },
                                icon: Align(
                                    alignment: Alignment.centerRight,
                                    child: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: ColorUtils.fillColor,
                                    )),
                                style: MyTheme.textFieldStyle,
                                decoration: InputDecoration(
                                  // hintText: AppLocalizations.of(context)!.promo_code,
                                  hintStyle: TextStyle(
                                    color: ColorUtils.fillColor,
                                    fontFamily: FontUtils.balooBhaijaanRegular,
                                    fontSize: 1.2.t,
                                  ),
                                  filled: true,
                                  fillColor: ColorUtils.transparent,
                                  enabledBorder: MyTheme.outlinedInputBorderForAllTextFields,
                                  border: MyTheme.outlinedInputBorderForAllTextFields,
                                  focusedBorder: MyTheme.focusBorderForAllTextFields,
                                  isDense: true,
                                  contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
                                  errorStyle: MyTheme.textFieldErrorStyle,
                                  errorBorder: MyTheme.outlinedErrorBorderForAllTextFields,
                                  focusedErrorBorder: MyTheme.outlinedErrorBorderForAllTextFields,
                                  counterText: '',
                                )
                            ),
                          )
                        ],
                      ),
                    ),

                    SizedBox(height: 3.h),

                  ],
                ),
              ),
            ),
          );
        });
  }
}
