import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:moeen_user/app/locator.dart';
import 'package:moeen_user/utils/image_utils.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';
import 'package:moeen_user/view_models/main_view_model.dart';
import 'package:moeen_user/widgets/custom_buttons/custom_button_new.dart';
import 'package:stacked/stacked.dart';

class TopUpWallet extends StatefulWidget {
  const TopUpWallet({super.key});

  @override
  State<TopUpWallet> createState() => _TopUpWalletState();
}

class _TopUpWalletState extends State<TopUpWallet> {

  int selectedIndex = 0;
  List<int> amountList = [30, 50, 60, 70, 80, 90, 100, 300];
  String languageCode = "en";

  @override
  void didChangeDependencies() {
    Locale myLocale = Localizations.localeOf(context);
    print('my locale $myLocale');
    languageCode = myLocale.languageCode;
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) async{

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
                        "Amount",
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
            bottomNavigationBar: Padding(
              padding: EdgeInsets.only(left: 4.w, right: 4.w, bottom: 1.h, top: 1.h),
              child: CustomButtonNew(
                buttonName: "Top Up",
                isLoading: model.paymentTokenLoading,
                onPressed: () async {
                  model.generatePaymentToken(amountList[selectedIndex]);
                },
              ),
            ),
            body: Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  SizedBox(height: 1.h),

                  Text(
                    "Choose the prepaid voucher you want, or keep the minimum 30 LYD and top up.",
                    style: TextStyle(
                        color: ColorUtils.darkGrayColor,
                        fontFamily: FontUtils.balooBhaiRegular,
                        fontSize: 2.t
                    ),
                  ),

                  SizedBox(height: 2.h),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
                    decoration: BoxDecoration(
                        color: ColorUtils.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: ColorUtils.borderColor,
                          width: 1,
                        )
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        SvgPicture.asset(ImageUtils.amountIcon),

                        SizedBox(height: 1.h),

                        Text(
                          'Minimum Top-Up',
                          style: TextStyle(
                              color: ColorUtils.darkGrayColor,
                              fontSize: 1.8.t,
                              fontFamily: FontUtils.balooBhaiRegular
                          ),
                        ),

                        SizedBox(height: 1.h),

                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            Text(
                              '${amountList[selectedIndex]} ',
                              style: TextStyle(
                                  color: ColorUtils.secondaryColor,
                                  fontSize: 3.5.t,
                                  fontFamily: FontUtils.balooBhaiBold,
                                height: 1
                              ),
                            ),

                            Text(
                              'LYD',
                              style: TextStyle(
                                  color: ColorUtils.secondaryColor,
                                  fontSize: 2.5.t,
                                  fontFamily: FontUtils.balooBhaiSemiBold,
                                  height: 1
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 4.h),

                  Expanded(
                    child: GridView.builder(
                      itemCount: amountList.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4, // 4 items per row
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1.2
                      ),
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              selectedIndex = index;
                              setState(() {});
                            },
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 2.w),
                              decoration: BoxDecoration(
                                  color: ColorUtils.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: selectedIndex == index ? ColorUtils.chatButtonColor : ColorUtils.borderColor,
                                    width: 1,
                                  )
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [

                                  Text(
                                    '${amountList[index]} ',
                                    style: TextStyle(
                                        color: selectedIndex == index ? ColorUtils.secondaryColor : ColorUtils.darkGrayColor,
                                        fontSize: 2.2.t,
                                        fontFamily: FontUtils.balooBhaiBold
                                    ),
                                  ),

                                  Text(
                                    'LYD',
                                    style: TextStyle(
                                      color: selectedIndex == index ? ColorUtils.secondaryColor : ColorUtils.darkGrayColor,
                                      fontSize: 1.8.t,
                                      fontFamily: FontUtils.balooBhaiRegular
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                      }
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
