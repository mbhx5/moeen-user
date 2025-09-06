import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:stacked/stacked.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';

import '../../app/locator.dart';
import '../../utils/image_utils.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../view_models/main_view_model.dart';
import '../custom_buttons/custom_button_new.dart';
import '../custom_buttons/outline_button.dart';

class TripsFilterBottomSheet extends StatefulWidget {
  const TripsFilterBottomSheet({super.key});

  @override
  State<TripsFilterBottomSheet> createState() => _TripsFilterBottomSheetState();
}

class _TripsFilterBottomSheetState extends State<TripsFilterBottomSheet> {

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) {
        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return Container(
            padding: EdgeInsets.only(
              left: 4.w,
              right: 4.w,
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                SizedBox(height: 2.h),

                Text(
                  "Filters",
                  style: TextStyle(
                    color: ColorUtils.buttonColor,
                    fontFamily: FontUtils.balooBhaiBold,
                    fontSize: 2.2.t,
                  ),
                ),

                SizedBox(height: 3.h),

                //Date Range
                Row(
                  children: [

                    Text(
                      "Date Range",
                      style: TextStyle(
                        fontSize: 1.8.t,
                        fontFamily: FontUtils.balooBhaiRegular,
                        color: ColorUtils.darkGrayColor,
                      ),
                    ),

                  ],
                ),

                SizedBox(height: 1.h),

                //Date Range
                InkWell(
                  onTap: (){
                    model.selectDateRange(context);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 1.2.h, horizontal: 4.w),
                    decoration: BoxDecoration(
                        color: ColorUtils.white,
                        borderRadius: BorderRadius.circular(8),
                        // border: Border.all(
                        //   color: ColorUtils.separatorColor,
                        // )
                    ),
                    child: Row(
                      children: [

                        SvgPicture.asset(ImageUtils.calenderIcon),

                        SizedBox(width: 3.w),

                        if(model.fromDate == null && model.toDate == null)
                          Text(
                          "Select a date range",
                          style: TextStyle(
                              color: ColorUtils.secondaryColor,
                              fontFamily: FontUtils.balooBhaiRegular,
                              fontSize: 1.8.t
                          ),
                        ),

                        if(model.fromDate != null && model.toDate != null)
                          Text(
                            "${DateFormat('dd MMM yy').format(model.fromDate!)} - ${DateFormat('dd MMM yy').format(model.toDate!)}",
                            style: TextStyle(
                                color: ColorUtils.secondaryColor,
                                fontFamily: FontUtils.balooBhaiRegular,
                                fontSize: 1.8.t
                            ),
                          ),

                      ],
                    )
                  ),
                ),

                SizedBox(height: 3.h),

                //Ride Status
                Row(
                  children: [

                    Text(
                      "Ride Status",
                      style: TextStyle(
                        fontSize: 1.8.t,
                        fontFamily: FontUtils.balooBhaiRegular,
                        color: ColorUtils.darkGrayColor,
                      ),
                    ),

                  ],
                ),

                SizedBox(height: 1.h),

                Row(
                  children: [

                    //Completed
                    Expanded(
                      child: InkWell(
                        onTap: (){
                          model.selectedStatus = "Completed";
                          setState(() {});
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 4.w),
                          decoration: BoxDecoration(
                              color: ColorUtils.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: model.selectedStatus == "Completed" ? ColorUtils.buttonColor : ColorUtils.transparent,
                              )
                          ),
                          child: Center(
                            child: Text(
                              "Completed",
                              style: TextStyle(
                                  color: ColorUtils.secondaryColor,
                                  fontFamily: FontUtils.balooBhaiRegular,
                                  fontSize: 1.8.t
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(width: 4.w),

                    //Scheduled
                    Expanded(
                      child: InkWell(
                        onTap: (){
                          model.selectedStatus = "Scheduled";
                          setState(() {});
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 4.w),
                          decoration: BoxDecoration(
                              color: ColorUtils.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: model.selectedStatus == "Scheduled" ? ColorUtils.buttonColor : ColorUtils.transparent,
                              )
                          ),
                          child: Center(
                            child: Text(
                              "Scheduled",
                              style: TextStyle(
                                  color: ColorUtils.secondaryColor,
                                  fontFamily: FontUtils.balooBhaiRegular,
                                  fontSize: 1.8.t
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(width: 4.w),

                    //Cancelled
                    Expanded(
                      child: InkWell(
                        onTap: (){
                          model.selectedStatus = "Cancelled";
                          setState(() {});
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 4.w),
                          decoration: BoxDecoration(
                              color: ColorUtils.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: model.selectedStatus == "Cancelled" ? ColorUtils.buttonColor : ColorUtils.transparent,
                              )
                          ),
                          child: Center(
                            child: Text(
                              "Cancelled",
                              style: TextStyle(
                                  color: ColorUtils.secondaryColor,
                                  fontFamily: FontUtils.balooBhaiRegular,
                                  fontSize: 1.8.t
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                  ],
                ),

                SizedBox(height: 4.h),

                //Buttons
                Row(
                  children: [

                    SizedBox(width: 4.w),

                    Expanded(
                      child: OutlineButton(
                          buttonName: "Clear",
                          onPressed: (){
                            Navigator.pop(context);
                            model.selectedStatus = "";
                            model.fromDate = null;
                            model.toDate = null;
                            //model.filterTripsByStatusAndDate("Clear", null, null);
                          },
                      ),
                    ),

                    SizedBox(width: 10.w),

                    Expanded(
                      child: CustomButtonNew(
                          buttonName: "Apply Filter",
                          onPressed: (){
                            Navigator.pop(context);
                            //model.filterTripsByStatusAndDate("${model.statusMap[model.selectedStatus]}", model.fromDate, model.toDate);
                          }
                      ),
                    ),

                    SizedBox(width: 4.w),
                  ],
                ),

                SizedBox(height: 3.h),
              ],
            ),
          );
        });
  }
}

