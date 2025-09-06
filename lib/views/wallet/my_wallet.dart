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
import 'package:moeen_user/views/wallet/wallet_transactions.dart';
import 'package:stacked/stacked.dart';

import '../../widgets/modal_sheets/NodataFound.dart';

class MyWallet extends StatefulWidget {
  const MyWallet({super.key});

  @override
  State<MyWallet> createState() => _MyWalletState();
}

class _MyWalletState extends State<MyWallet> {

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
          model.getWalletBalance();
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
                        "Wallet",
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

                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: ColorUtils.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: ColorUtils.separatorColor,
                        ),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF0039B3),
                          Color(0xFF001E60),
                        ],
                      ),
                    ),
                    child: Stack(
                      children: [

                        Positioned.fill(child: SvgPicture.asset(ImageUtils.walletCardBg, fit: BoxFit.fitWidth)),

                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 6.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [

                                        Text(
                                          "Balance",
                                          style: TextStyle(
                                              color: ColorUtils.white,
                                              fontFamily: FontUtils.balooBhaiRegular,
                                              fontSize: 2.2.t
                                          ),
                                        ),

                                        SizedBox(height: .5.h),

                                        Text(
                                          model.isWalletLoading ? "---- LYD" : "${model.walletAmount} LYD",
                                          style: TextStyle(
                                              color: ColorUtils.white,
                                              fontFamily: FontUtils.balooBhaiSemiBold,
                                              fontSize: 2.5.t
                                          ),
                                        ),

                                      ],
                                    ),
                                  ),

                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      Text(
                                        "Last Update",
                                        style: TextStyle(
                                            color: ColorUtils.white,
                                            fontFamily: FontUtils.balooBhaiRegular,
                                            fontSize: 1.6.t
                                        ),
                                      ),

                                      Text(
                                        model.isWalletLoading ? "" : "${model.formatDateTime(model.myWallet!.updatedAt!)}",
                                        style: TextStyle(
                                            color: ColorUtils.white,
                                            fontFamily: FontUtils.balooBhaiRegular,
                                            fontSize: 1.6.t
                                        ),
                                      ),

                                    ],
                                  ),

                                ],
                              ),

                              SizedBox(height: 2.h),

                              InkWell(
                                onTap: (){
                                  model.navigationService.navigateTo(to: TopUpWallet());
                                },
                                borderRadius: BorderRadius.circular(10),
                                child: Container(
                                  padding: EdgeInsets.symmetric(vertical: 1.5.h),
                                  decoration: BoxDecoration(
                                      color: ColorUtils.chatButtonColor,
                                      borderRadius: BorderRadius.circular(10)
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [

                                      SvgPicture.asset(ImageUtils.addCircleIcon),

                                      SizedBox(width: 2.w),

                                      Text(
                                        "Top Up Wallet",
                                        style: TextStyle(
                                            color: ColorUtils.white,
                                            fontFamily: FontUtils.balooBhaiRegular,
                                            fontSize: 2.t
                                        ),
                                      ),

                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 2.h),

                  if(model.myTransactions.isNotEmpty)
                    Expanded(
                    child: model.transactionsLoading
                        ? Center(child: CircularProgressIndicator(color: ColorUtils.stepperColor))
                        : model.myTransactions.isEmpty ? NoDataFound(height: 40.i)
                        : Container(
                      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                      decoration: BoxDecoration(
                          color: ColorUtils.white,
                          borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [

                              Text(
                                "Latest Transaction",
                                style: TextStyle(
                                  color: ColorUtils.secondaryColor,
                                  fontFamily: FontUtils.balooBhaiSemiBold,
                                  fontSize: 2.t,
                                ),
                              ),

                              InkWell(
                                onTap: (){
                                  model.navigationService.navigateTo(to: WalletTransactions());
                                },
                                child: Text(
                                  "See full history",
                                  style: TextStyle(
                                    color: ColorUtils.darkGrayColor,
                                    fontFamily: FontUtils.balooBhaiRegular,
                                    fontSize: 1.6.t,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 3.h,),

                          Expanded(
                            child: ListView.separated(
                              physics: ClampingScrollPhysics(),
                              itemCount: model.myTransactions.length,
                              //padding: EdgeInsets.only(top: 1.h, bottom: 1.h),
                              itemBuilder: (context, index) {
                                final transaction = model.myTransactions[index];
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

                        ],
                      ),
                    ),
                  ),

                  if(model.myTransactions.isNotEmpty)
                    SizedBox(height: 2.h),
                ],
              )
            ),
          );
        });
  }
}
