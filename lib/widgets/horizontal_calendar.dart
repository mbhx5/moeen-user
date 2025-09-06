import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';

class HorizontalCalendar extends StatefulWidget {
  final Function(DateTime) onDateSelected;

  HorizontalCalendar({required this.onDateSelected});

  @override
  _HorizontalCalendarState createState() => _HorizontalCalendarState();
}

class _HorizontalCalendarState extends State<HorizontalCalendar> {
  final DateTime today = DateTime.now();
  DateTime? selectedDate;

  List<DateTime> _generateDates() {
    final List<DateTime> dates = [];
    for (int i = 0; i <= 30; i++) {
      dates.add(today.add(Duration(days: i)));
    }
    return dates;
  }

  @override
  void initState() {
    super.initState();
    selectedDate = today; // default selection
  }

  @override
  Widget build(BuildContext context) {
    final dates = _generateDates();
    return Container(
      height: 9.h,
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      decoration: BoxDecoration(
          color: ColorUtils.bgColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: ColorUtils.outlineColor,
          )
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: dates.length,
        padding: EdgeInsets.symmetric(horizontal: 3.w),
        itemBuilder: (context, index) {
          final date = dates[index];
          final isSelected = date.day == selectedDate?.day &&
              date.month == selectedDate?.month &&
              date.year == selectedDate?.year;

          return InkWell(
            onTap: () {
              setState(() {
                selectedDate = date;
              });
              widget.onDateSelected(date);
            },
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 1.h, horizontal: 1.w),
              padding: EdgeInsets.symmetric(horizontal: 1.8.w),
              decoration: BoxDecoration(
                  color: isSelected ? ColorUtils.buttonColor : ColorUtils.transparent,
                  borderRadius: BorderRadius.circular(20)
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [

                  SizedBox(height: .3.h),

                  Text(
                    DateFormat('E').format(date).substring(0, 2), // Mon
                    style: TextStyle(
                        fontFamily: FontUtils.balooBhaiRegular,
                        fontSize: 1.8.t,
                        color: isSelected ? ColorUtils.white : ColorUtils.darkGrayColor,
                        height: 1
                    ),
                  ),

                  SizedBox(height: .5.h),

                  Text(
                    DateFormat('d').format(date), // 3
                    style: TextStyle(
                        fontFamily: isSelected ? FontUtils.balooBhaiSemiBold : FontUtils.balooBhaiRegular,
                        fontSize: 2.t,
                        color: isSelected ? ColorUtils.white : ColorUtils.darkGrayColor
                    ),
                  ),
                  //SizedBox(height: .3.h),
                  // Text(
                  //   DateFormat('MMM').format(date), // Jul
                  //   style: TextStyle(
                  //       fontFamily: FontUtils.balooBhaijaanRegular,
                  //       fontSize: 1.8.t,
                  //       color: ColorUtils.darkGrayColor,
                  //     height: 1
                  //   ),
                  // ),
                ],
              ),
            ),
          );
        },
        separatorBuilder: (context, index) {
          return SizedBox(width: 2.w);
        },
      ),
    );
  }
}
