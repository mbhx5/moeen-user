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
import 'package:moeen_user/utils/toast_widget.dart';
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

class PromoCodeBottomSheet extends StatefulWidget {

  PromoCodeBottomSheet({super.key});

  @override
  State<PromoCodeBottomSheet> createState() => _PromoCodeBottomSheetState();
}

class _PromoCodeBottomSheetState extends State<PromoCodeBottomSheet> {

  VoucherModel? selectedPromoCode;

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
                text: "Promo Code",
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

              if (model.vouchersLoading) Center(child: Loader(),) else ListView.separated(
                itemCount: model.myVouchersList.length,
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                itemBuilder: ((context, index) {

                  final voucher = model.myVouchersList[index];

                  return InkWell(
                    onTap: () {
                      selectedPromoCode = voucher;
                      setState(() {});
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
                      decoration: BoxDecoration(
                          color: selectedPromoCode == voucher ? ColorUtils.lightBlue : ColorUtils.transparent,
                          borderRadius: BorderRadius.circular(10)
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 2.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [


                            Row(
                              children: [

                                Text(
                                  "Get ${voucher.value}",
                                  style: TextStyle(
                                    fontFamily: FontUtils.balooBhaiSemiBold,
                                    fontSize: 1.8.t,
                                    color: ColorUtils.secondaryColor,
                                  ),
                                ),

                                Text(
                                  voucher.type == "percent" ? "%" : " LYD",
                                  style: TextStyle(
                                    fontFamily: FontUtils.balooBhaiSemiBold,
                                    fontSize: 1.8.t,
                                    color: ColorUtils.secondaryColor,
                                  ),
                                ),

                                Text(
                                  " discount on your ride",
                                  style: TextStyle(
                                    fontFamily: FontUtils.balooBhaiSemiBold,
                                    fontSize: 1.8.t,
                                    color: ColorUtils.secondaryColor,
                                  ),
                                ),

                              ],
                            ),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [

                                Text(
                                  "${voucher.name}",
                                  style: TextStyle(
                                    fontFamily: FontUtils.balooBhaiRegular,
                                    fontSize: 1.8.t,
                                    color: ColorUtils.secondaryColor,
                                  ),
                                ),

                                Text(
                                  "${voucher.code}",
                                  style: TextStyle(
                                    fontFamily: FontUtils.balooBhaiSemiBold,
                                    fontSize: 1.8.t,
                                    color: ColorUtils.buttonColor,
                                  ),
                                ),
                              ],
                            ),


                          ],
                        ),
                      ),
                    ),
                  );
                }),
                separatorBuilder: ((context, index) {
                  return Container(
                    height: 1,
                    width: MediaQuery.of(context).size.width,
                    color: const Color(0xffEDEDED),
                    margin: EdgeInsets.symmetric(vertical: 1.h),
                  );
                }),
              ),

              SizedBox(height: 5.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                child: CustomButtonNew(
                  onPressed: () {
                    if(selectedPromoCode == null){
                      Helpers.showError(context, "Promo code is required!");
                    }
                    else{
                      Navigator.pop(context, selectedPromoCode);
                    }
                  },
                  textColor: Colors.white,
                  buttonName: "Apply",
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

