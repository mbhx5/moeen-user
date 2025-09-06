import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:moeen_user/app/locator.dart';
import 'package:moeen_user/utils/image_utils.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';
import 'package:moeen_user/view_models/main_view_model.dart';
import 'package:moeen_user/views/wallet/top_up_wallet.dart';
import 'package:moeen_user/widgets/empty_placeholder.dart';
import 'package:moeen_user/widgets/loader.dart';
import 'package:stacked/stacked.dart';

import '../../widgets/modal_sheets/NodataFound.dart';
import '../../widgets/modal_sheets/transactions_filter_bottom_sheet.dart';

class WalletTransactions extends StatefulWidget {
  const WalletTransactions({super.key});

  @override
  State<WalletTransactions> createState() => _WalletTransactionsState();
}

class _WalletTransactionsState extends State<WalletTransactions> {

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
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) async{
          model.getMyTransactions();
        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return Scaffold(
            backgroundColor: ColorUtils.bgColor,
            appBar: PreferredSize(
                preferredSize: Size.fromHeight(kToolbarHeight + .5.h),
                child: AppBar(
                  elevation: 0,
                  backgroundColor: ColorUtils.bgColor,
                  automaticallyImplyLeading: false,
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      Text(
                        "Full History",
                        style: TextStyle(
                            color: ColorUtils.secondaryColor,
                            fontFamily: FontUtils.balooBhaiSemiBold,
                            fontSize: 2.5.t
                        ),
                      ),

                      InkWell(
                        onTap: (){
                          model.navigationService.navigateBack();
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            SvgPicture.asset(ImageUtils.backIcon),

                            Text(
                              "Back",
                              style: TextStyle(
                                fontSize: 2.1.t,
                                fontFamily: FontUtils.balooBhaiRegular,
                                color: ColorUtils.secondaryColor,
                              ),
                            )

                          ],
                        ),
                      ),

                    ],
                  ),
                )
            ),
            body: Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  SizedBox(height: 1.h),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            "Recent Transactions",
                            style: TextStyle(
                                color: ColorUtils.secondaryColor,
                                fontFamily: FontUtils.balooBhaiSemiBold,
                                fontSize: 2.t
                            ),
                          ),

                          if(model.fromDate != null || model.toDate != null)
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: .3.h),
                            decoration: BoxDecoration(
                                color: ColorUtils.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: ColorUtils.borderColor,
                                  width: 1,
                                )
                            ),
                            child: Center(
                              child: Text(
                                  "${DateFormat("dd MMM yy").format(model.fromDate!)} - ${DateFormat("dd MMM yy").format(model.toDate!)}",
                                  style: TextStyle(
                                    fontSize: 1.8.t,
                                    fontFamily: FontUtils.balooBhaiRegular,
                                    color: ColorUtils.secondaryColor,
                                  )
                              ),
                            ),
                          ),

                        ],
                      ),

                      IconButton(
                        onPressed: (){
                          showModalBottomSheet(
                            context: context,
                            backgroundColor: ColorUtils.bgColor,
                            isScrollControlled: true,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                            ),
                            builder: (context) {
                              return TransactionsFilterBottomSheet();
                            },
                          );
                        },
                        constraints: BoxConstraints(),
                        icon: SvgPicture.asset(ImageUtils.filterIcon),
                      ),

                    ],
                  ),

                  SizedBox(height: 2.h),

                  Expanded(
                    child: model.transactionsLoading ?
                    Loader() :
                    model.filteredTransactions.isEmpty ?
                    Center(child: EmptyPlaceholder(message: "Looks like you don't have any transactions yet")) :
                    ListView.separated(
                      physics: ClampingScrollPhysics(),
                      itemCount: model.filteredTransactions.length,
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                      itemBuilder: (context, index) {
                        final transaction = model.filteredTransactions[index];
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            SvgPicture.asset(
                                transaction.type == "topup" ?
                                ImageUtils.transactionSuccessIcon :
                                ImageUtils.transactionFailIcon
                            ),

                            SizedBox(width: 4.w),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  Text(
                                    transaction.type == "topup" ?
                                    "Wallet Top up" :
                                    transaction.type == "booking_deduction" ?
                                    "Booking | Wallet" : "Booking | Card",
                                    style: TextStyle(
                                      color: ColorUtils.secondaryColor,
                                      fontFamily: FontUtils.balooBhaiSemiBold,
                                      fontSize: 2.t,
                                    ),
                                  ),

                                  Text(
                                    "${model.formatDateTime(transaction.createdAt!)}",
                                    style: TextStyle(
                                      color: ColorUtils.darkGrayColor,
                                      fontFamily: FontUtils.balooBhaiRegular,
                                      fontSize: 1.8.t,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(width: 3.w),

                            Text(
                              "${transaction.amount} LYD",
                              style: TextStyle(
                                color: ColorUtils.secondaryColor,
                                fontFamily: FontUtils.balooBhaiBold,
                                fontSize: 2.t,
                              ),
                            ),
                          ],
                        );
                      },
                      separatorBuilder: (context, index) {
                        return Container(
                          height: 1,
                          color: ColorUtils.dividerColor,
                          width: double.infinity,
                          margin: EdgeInsets.symmetric(vertical: 1.5.h),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 2.h),
                ],
              )
            ),
          );
        });
  }
}
