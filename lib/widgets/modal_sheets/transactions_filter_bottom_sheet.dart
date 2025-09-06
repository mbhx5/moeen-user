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

class TransactionsFilterBottomSheet extends StatefulWidget {
  const TransactionsFilterBottomSheet({super.key});

  @override
  State<TransactionsFilterBottomSheet> createState() => _TransactionsFilterBottomSheetState();
}

class _TransactionsFilterBottomSheetState extends State<TransactionsFilterBottomSheet> {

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

                //Transaction Status
                Row(
                  children: [

                    Text(
                      "Transaction Status",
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

                    //Top Up
                    Expanded(
                      child: InkWell(
                        onTap: (){
                          model.selectedTransactionStatus = "Top Up";
                          setState(() {});
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 4.w),
                          decoration: BoxDecoration(
                              color: ColorUtils.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: model.selectedTransactionStatus == "Top Up" ? ColorUtils.buttonColor : ColorUtils.transparent,
                              )
                          ),
                          child: Center(
                            child: Text(
                              "Top Up",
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

                    //Booking | Wallet
                    Expanded(
                      child: InkWell(
                        onTap: (){
                          model.selectedTransactionStatus = "Booking | Wallet";
                          setState(() {});
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 4.w),
                          decoration: BoxDecoration(
                              color: ColorUtils.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: model.selectedTransactionStatus == "Booking | Wallet" ? ColorUtils.buttonColor : ColorUtils.transparent,
                              )
                          ),
                          child: Center(
                            child: Text(
                              "Wallet",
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

                    //Booking | Card
                    Expanded(
                      child: InkWell(
                        onTap: (){
                          model.selectedTransactionStatus = "Booking | Card";
                          setState(() {});
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 4.w),
                          decoration: BoxDecoration(
                              color: ColorUtils.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: model.selectedTransactionStatus == "Booking | Card" ? ColorUtils.buttonColor : ColorUtils.transparent,
                              )
                          ),
                          child: Center(
                            child: Text(
                              "Card",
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
                            model.selectedTransactionStatus = "";
                            model.fromDate = null;
                            model.toDate = null;
                            model.filterTransactionsByStatusAndDate("Clear", null, null);
                          },
                      ),
                    ),

                    SizedBox(width: 10.w),

                    Expanded(
                      child: CustomButtonNew(
                          buttonName: "Apply Filter",
                          onPressed: (){
                            Navigator.pop(context);
                            model.filterTransactionsByStatusAndDate("${model.transactionsStatusMap[model.selectedTransactionStatus]}", model.fromDate, model.toDate);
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

