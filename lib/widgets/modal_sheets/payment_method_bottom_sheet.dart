import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:moeen_user/models/vehicle_type_model.dart';
import 'package:moeen_user/models/voucher_model.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/theme.dart';
import 'package:moeen_user/widgets/loader.dart';
import 'package:moeen_user/widgets/text_widgets/text_widget.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../app/locator.dart';
import '../../models/body_type_model.dart';
import '../../utils/image_utils.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../view_models/main_view_model.dart';
import '../../views/towing_booking_management/finding_towing_driver.dart';
import '../custom_buttons/custom_button.dart';
import '../custom_buttons/custom_button_new.dart';
import '../text_widgets/textLocalizationWidget.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';

class PaymentMethodBottomSheet extends StatefulWidget {

  PaymentMethodBottomSheet({
    super.key,
  });

  @override
  State<PaymentMethodBottomSheet> createState() => _PaymentMethodBottomSheetState();
}

class _PaymentMethodBottomSheetState extends State<PaymentMethodBottomSheet> {

  int _selectedIndex = -1; // Default selected "Card"

  final List<PaymentOption> options = [
    PaymentOption(icon: Icons.attach_money, title: "Cash"),
    PaymentOption(icon: Icons.credit_card, title: "Card"),
    PaymentOption(icon: Icons.account_balance_wallet, title: "Wallet"),
  ];

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
      viewModelBuilder: () => locator<MainViewModel>(),
      onViewModelReady: (model) async{
        await model.getMyVouchers(context);
      },
      disposeViewModel: false,
      builder: (context, model, child) {
        return Container(
          //height: MediaQuery.sizeOf(context).height * .6,
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            //crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SizedBox(height: 2.5.h),

              TextWidget(
                text: "Payment Method",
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

              ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                itemCount: options.length,
                primary: false,
                shrinkWrap: true,
                separatorBuilder: (_, __) => Container(
                  height: 1,
                  width: MediaQuery.of(context).size.width,
                  color: const Color(0xffEDEDED),
                  margin: EdgeInsets.symmetric(vertical: .5.h),
                ),
                itemBuilder: (context, index) {
                  final option = options[index];
                  final isSelected = _selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedIndex = index;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 1.h),
                      decoration: BoxDecoration(
                        color: isSelected ? ColorUtils.lightBlue : ColorUtils.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [

                          SizedBox(width: 3.w),

                          Icon(option.icon, size: 5.i, color: ColorUtils.darkGrayColor),

                          SizedBox(width: 5.w),

                          Expanded(
                            child: Text(
                              option.title,
                              style: TextStyle(
                                  fontSize: 1.8.t,
                                  fontFamily: FontUtils.balooBhaiRegular,
                                  color: ColorUtils.secondaryColor,
                              ),
                            ),
                          ),

                          Radio<int>(
                            value: index,
                            groupValue: _selectedIndex,
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            activeColor: ColorUtils.secondaryColor,
                            onChanged: (val) {
                              setState(() {
                                _selectedIndex = val!;
                              });
                            },
                          ),

                          SizedBox(width: 1.w),
                        ],
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: 5.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                child: CustomButtonNew(
                  onPressed: () {
                    final selectedPaymentMethod = options[_selectedIndex].title;
                    Navigator.pop(context, selectedPaymentMethod);
                  },
                  textColor: Colors.white,
                  buttonName: "Done",
                ),
              ),

              SizedBox(height: 1.h),

            ],
          ),
        );
      },
    );
  }
}

class PaymentOption {
  final IconData icon;
  final String title;

  PaymentOption({required this.icon, required this.title});
}

