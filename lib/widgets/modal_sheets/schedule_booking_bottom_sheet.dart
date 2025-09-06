
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/widgets/text_widgets/text_widget.dart';
import 'package:stacked/stacked.dart';
import '../../app/locator.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../view_models/main_view_model.dart';
import '../custom_buttons/custom_button_new.dart';

class ScheduleBookingBottomSheet extends StatefulWidget {

  ScheduleBookingBottomSheet({super.key});

  @override
  State<ScheduleBookingBottomSheet> createState() => _ScheduleBookingBottomSheetState();
}

class _ScheduleBookingBottomSheetState extends State<ScheduleBookingBottomSheet> {

  DateTime selectedDateTime = DateTime.now();
  final now = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
      viewModelBuilder: () => locator<MainViewModel>(),
      onViewModelReady: (model) async{
      },
      disposeViewModel: false,
      builder: (context, model, child) {
        return Container(
          // height: MediaQuery.sizeOf(context).height * .6,
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              TextWidget(
                text: "Schedule",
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

              SizedBox(height: 5.h),

              Container(
                height: 25.h,
                child: CupertinoTheme(
                  data: CupertinoThemeData(
                    textTheme: CupertinoTextThemeData(
                      dateTimePickerTextStyle: TextStyle(
                        fontSize: 2.t,
                        fontFamily: FontUtils.balooBhaiRegular,
                        color: ColorUtils.secondaryColor
                      ),
                    ),
                  ),
                  child: CupertinoDatePicker(
                    itemExtent: 6.h,
                    selectionOverlayBuilder: (context, {required columnCount, required selectedIndex}) {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Divider(
                            height: 5,
                            color: ColorUtils.buttonColor,
                          ),

                          Divider(
                            height: 5,
                            color: ColorUtils.buttonColor,
                          ),
                        ],
                      );
                    },
                    mode: CupertinoDatePickerMode.dateAndTime,
                    initialDateTime: selectedDateTime.isBefore(now) ? now : selectedDateTime, // ✅ Ensure valid initial date
                    minimumDate: now, // ✅ Prevent past dates
                    use24hFormat: false,
                    minuteInterval: 1,
                    showDayOfWeek: false,
                    onDateTimeChanged: (DateTime value) {
                      setState(() {
                        selectedDateTime = value;
                      });
                    },
                  ),
                ),
              ),

              SizedBox(height: 5.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: CustomButtonNew(
                    buttonName: "Confirm",
                    isLoading: false,
                    onPressed: () async{

                      // var selectedDateTime = {
                      //   'date': dateController.text,
                      //   'time': timeController.text,
                      // };

                      Navigator.pop(context, selectedDateTime);

                    }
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

