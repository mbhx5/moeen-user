import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/widgets/text_widgets/PickupDropupWidget.dart';
import 'package:stacked/stacked.dart';

import '../../app/locator.dart';
import '../../utils/image_utils.dart';
import '../../utils/font_utils.dart';
import '../../utils/toast_widget.dart';
import '../../view_models/main_view_model.dart';
import '../custom_buttons/custom_button.dart';
import '../custom_buttons/custom_button_new.dart';
import '../custom_text_fields/edit_text_field.dart';
import '../text_widgets/textLocalizationWidget.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';

import '../text_widgets/text_widget.dart';

class BookingCancelBottomSheet extends StatefulWidget {

  dynamic bookingId;
  String source;
  String destination;
  BookingCancelBottomSheet({super.key, this.bookingId, required this.source, required this.destination});

  @override
  State<BookingCancelBottomSheet> createState() => _BookingCancelBottomSheetState();
}

class _BookingCancelBottomSheetState extends State<BookingCancelBottomSheet> {

  TextEditingController subjectController = TextEditingController();
  FocusNode subjectFocus = FocusNode();
  int selectedIndex = -1;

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
    // TODO: implement initState
    super.initState();
    subjectController.clear();
    subjectFocus.unfocus();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    subjectController.dispose();
    subjectFocus.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
      viewModelBuilder: () => locator<MainViewModel>(),
      onViewModelReady: (model) async {
      },
      disposeViewModel: false,
      builder: (context, model, child) {
        return Container(
          height: MediaQuery.of(context).size.height * .8,
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            //crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [

              TextWidget(
                text: "Why are you canceling?",
                color: ColorUtils.secondaryColor,
                fontSize: 2.2.t,
                fontFamily: FontUtils.balooBhaiSemiBold,
              ),

              SizedBox(height: 2.h),

              Container(
                height: 1,
                width: MediaQuery.of(context).size.width,
                color: const Color(0xffEDEDED),
              ),

              SizedBox(height: 3.h),

              Expanded(
                child: ListView.separated(
                  itemCount: model.reasons.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                  itemBuilder: (context, index) {

                    String reason = model.reasons[index];

                    return InkWell(
                      onTap: (){
                        selectedIndex = index;
                        setState(() {});
                      },
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.h),
                        decoration: BoxDecoration(
                          color: selectedIndex == index ? ColorUtils.lightBlue : ColorUtils.transparent,
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [

                            Expanded(
                              child: Text(
                                reason,
                                style: TextStyle(
                                  fontSize: 1.8.t,
                                  fontFamily: FontUtils.balooBhaiRegular,
                                  color: selectedIndex == index ? ColorUtils.secondaryColor : ColorUtils.darkGrayColor,
                                ),
                              ),
                            ),

                            SizedBox(width: 2.w),

                            SvgPicture.asset(selectedIndex == index ? ImageUtils.selectedIcon : ImageUtils.unselectedIcon),

                            SizedBox(width: 2.w),

                          ],
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (context, index){
                    return Container(
                      height: 1,
                      width: MediaQuery.of(context).size.width,
                      color: const Color(0xffEDEDED),
                      margin: EdgeInsets.symmetric(vertical: .5.h),
                    );
                  },
                ),
              ),

              SizedBox(height: 2.h),

              //Comment
              if(selectedIndex == model.reasons.length-1)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                  child: Row(
                    children: [

                      Text(
                        "Comment",
                        style: TextStyle(
                          fontSize: 1.6.t,
                          fontFamily: FontUtils.balooBhaiRegular,
                          color: ColorUtils.darkGrayColor,
                        ),
                      ),
                    ],
                  )
                ),

              if(selectedIndex == model.reasons.length-1)
                SizedBox(height: .5.h),

              //Comment
              if(selectedIndex == model.reasons.length-1)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                  child: EditTextField(
                    textController: subjectController,
                    focusNode: subjectFocus,
                    hintText: "Add comment",
                    textInputType: TextInputType.text,
                    textInputAction: TextInputAction.done,
                    maxLines: 3,
                    textCapitalization: TextCapitalization.sentences,
                    validator: (value) {
                      if (subjectController.text.isEmpty) {
                        return "Comment is required!";
                      }
                      return null;
                    },
                  ),
                ),

              SizedBox(height: 4.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: Row(
                  children: [
                    Expanded(
                      child: CustomButtonNew(
                        buttonName: "Submit",
                        onPressed: () async{
                          print("Booking Id: ${widget.bookingId}");
                          if(selectedIndex != -1){
                            await model.cancelBooking(widget.bookingId, model.reasons[selectedIndex], subjectController.text);
                          }
                          else{
                            Helpers.showError(context, "Comment is required!");
                          }
                        },
                        isLoading: model.isCancelLoading,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 2.h),
            ],
          ),
        );
      },
    );
  }
}

