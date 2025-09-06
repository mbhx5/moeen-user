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
import '../../utils/image_utils.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../view_models/main_view_model.dart';
import '../../widgets/custom_buttons/custom_button.dart';
import '../../widgets/custom_buttons/custom_button_new.dart';
import '../../widgets/modal_sheets/payment_method_bottom_sheet.dart';
import '../../widgets/modal_sheets/promo_code_bottom_sheet.dart';
import '../../widgets/text_widgets/textLocalizationWidget.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';

class ChooseRideHailingBottomSheet extends StatefulWidget {

  bool isSchedule;
  String date;
  String time;
  ChooseRideHailingBottomSheet({super.key, required this.isSchedule, required this.date, required this.time});

  @override
  State<ChooseRideHailingBottomSheet> createState() => _ChooseRideHailingBottomSheetState();
}

class _ChooseRideHailingBottomSheetState extends State<ChooseRideHailingBottomSheet> {

  VehicleTypeModel? selectedVehicle;
  double? selectedFare;
  VoucherModel? selectedVoucher;
  double distanceInKmtax = 0;
  String selectedGender = "Male";
  String selectedPaymentMethod = "";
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
      viewModelBuilder: () => locator<MainViewModel>(),
      onViewModelReady: (model) async{
        await model.getVehicleTypes(context);
        distanceInKmtax = model.calculateDistance(
          model.pickupLocation?.latitude,
          model.pickupLocation?.longitude,
          model.dropOffLocation?.latitude,
          model.dropOffLocation?.longitude,
        );
        print("Total Distance: $distanceInKmtax");
        await model.getMyVouchers(context);
        //model.notifyListeners();
      },
      disposeViewModel: false,
      builder: (context, model, child) {
        return Container(
          //height: MediaQuery.sizeOf(context).height * .6,
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Directionality(
            textDirection: languageCode == "ar"
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              //crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(height: 2.5.h),

                TextWidget(
                  text: "Choose your trip",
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

                SizedBox(height: 2.h),

                model.vehicleTypesLoading ?
                  Center(child: Loader(),) :
                  ListView.separated(
                  itemCount: model.vehicleTypes.where((e) => e.isHeavy == 0).length,
                  shrinkWrap: true,
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  itemBuilder: ((context, index) {

                    final vehicle = model.vehicleTypes.where((e) => e.isHeavy == 0).toList()[index];

                    return InkWell(
                      onTap: () {
                        selectedVehicle = vehicle;
                        //selectedFare = finalFare;
                        selectedFare = model.calculateFare(vehicle, distanceInKmtax, 0, selectedVoucher == null ? 0 : selectedVoucher!.value, selectedVoucher == null ? "" : selectedVoucher!.type);
                        model.selectedVehicle = vehicle.displayname ?? "";
                        model.selectedVehicleId = int.parse(vehicle.id.toString());
                        model.distanceInKmtax = model.calculateDistance(
                          model.pickupLocation?.latitude,
                          model.pickupLocation?.longitude,
                          model.dropOffLocation?.latitude,
                          model.dropOffLocation?.longitude,
                        );
                        setState(() {});
                      },
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.5.h),
                        decoration: BoxDecoration(
                          color: selectedVehicle == vehicle ? ColorUtils.lightBlue : ColorUtils.transparent,
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [

                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: CachedNetworkImage(
                                imageUrl: "${vehicle.icon}",
                                height: 12.i,
                                width: 20.i,
                                fit: BoxFit.contain,
                                placeholder: (context, url) =>
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 5.w),
                                      color: ColorUtils.dividerColor,
                                      child: Center(
                                        child: Image.asset(ImageUtils.noImage, scale: 20,),
                                      ),
                                    ),
                                errorWidget: (context, url, error) =>
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 5.w),
                                      color: ColorUtils.dividerColor,
                                      child: Center(
                                        child: Image.asset(ImageUtils.noImage, scale: 20,),
                                      ),
                                    ),
                              ),
                            ),

                            SizedBox(width: 2.w),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [

                                      Row(
                                        children: [
                                          TextWidget(
                                            text: "${vehicle.displayname}",
                                            color: ColorUtils.secondaryColor,
                                            fontSize: 2.t,
                                            fontFamily: FontUtils.balooBhaiSemiBold,
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(bottom: 3),
                                            child: SvgPicture.asset(
                                              ImageUtils.iconsPersonIcon,
                                              height: 3.5.i,
                                              color: ColorUtils.secondaryColor,
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 3,
                                          ),
                                          TextWidget(
                                            text: "${vehicle.capacity}",
                                            color: ColorUtils.darkGrayColor,
                                            fontSize: 1.8.t,
                                            fontFamily: FontUtils.balooBhaiRegular,
                                          ),
                                        ],
                                      ),

                                      TextWidget(
                                        text: "${model.calculateFare(vehicle, distanceInKmtax, 0, selectedVoucher == null ? 0 : selectedVoucher!.value, selectedVoucher == null ? "" : selectedVoucher!.type)} LYD",
                                        color: ColorUtils.secondaryColor,
                                        fontSize: 2.t,
                                        fontFamily: FontUtils.balooBhaiSemiBold,
                                      ),
                                    ],
                                  ),

                                  Row(
                                    children: [

                                      Expanded(
                                        child: TextWidget(
                                          text: "10 km . 4min",
                                          color: ColorUtils.darkGrayColor,
                                          fontSize: 1.7.t,
                                          fontFamily: FontUtils.balooBhaiRegular,
                                        ),
                                      ),

                                      if(selectedVoucher != null)
                                        Text(
                                          "${model.calculateFare(vehicle, distanceInKmtax, 0, 0, "")} LYD",
                                          style: TextStyle(
                                              color: ColorUtils.darkGrayColor,
                                              fontSize: 1.8.t,
                                              fontFamily: FontUtils.balooBhaiRegular,
                                              decoration: TextDecoration.lineThrough,
                                            decorationColor: ColorUtils.darkGrayColor
                                          ),
                                        ),

                                    ],
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(width: 2.w),
                          ],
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

                SizedBox(height: 1.h,),

                Container(
                  height: 1,
                  width: MediaQuery.of(context).size.width,
                  color: const Color(0xffEDEDED),
                ),

                SizedBox(height: 2.h,),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                  child: InkWell(
                    onTap: () async{
                      selectedPaymentMethod = await showModalBottomSheet(
                          context: context,
                          backgroundColor: ColorUtils.white,
                          showDragHandle: false,
                          isScrollControlled: true,
                          builder: (context) {
                            return PaymentMethodBottomSheet();
                          });
                      setState(() {});
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          ImageUtils.cardIcon,
                          height: 6.i,
                        ),

                        SizedBox(width: 6.w),

                        Expanded(
                          child: Text(
                            selectedPaymentMethod.isEmpty ? "Add payment method" : selectedPaymentMethod,
                            style: MyTheme.textFieldStyle,
                          ),
                        ),

                        SizedBox(width: 6.w),

                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: ColorUtils.arrowcolor,
                          size: 5.i,
                        )
                      ],
                    ),
                  ),
                ),

                Container(
                  height: 1,
                  width: MediaQuery.of(context).size.width,
                  color: const Color(0xffEDEDED),
                  margin: EdgeInsets.symmetric(vertical: 1.5.h, horizontal: 6.w),
                ),

                //Promo Code
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                  child: InkWell(
                    onTap: () async{
                      selectedVoucher = await showModalBottomSheet(
                          context: context,
                          backgroundColor: ColorUtils.white,
                          showDragHandle: false,
                          isScrollControlled: true,
                          builder: (context) {
                            return PromoCodeBottomSheet();
                          });
                      setState(() {});
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          ImageUtils.promoIcon,
                          height: 6.i,
                        ),

                        SizedBox(width: 6.w),

                        if(selectedVoucher == null)...[
                          Expanded(
                            child: Text(
                              "Promo Code",
                              style: MyTheme.textFieldStyle,
                            ),
                          ),
                        ]
                        else...[
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Row(
                                  children: [

                                    Text(
                                      "${selectedVoucher!.value}",
                                      style: TextStyle(
                                        fontFamily: FontUtils.balooBhaiSemiBold,
                                        fontSize: 1.8.t,
                                        color: ColorUtils.secondaryColor,
                                      ),
                                    ),

                                    Text(
                                      selectedVoucher!.type == "percent" ? "% discount" : "LYD discount",
                                      style: TextStyle(
                                        fontFamily: FontUtils.balooBhaiSemiBold,
                                        fontSize: 1.8.t,
                                        color: ColorUtils.secondaryColor,
                                      ),
                                    )
                                  ],
                                ),

                                Text(
                                  selectedVoucher!.name!,
                                  style: MyTheme.textFieldStyle,
                                ),

                              ],
                            )
                          ),
                        ],

                        SizedBox(width: 6.w),

                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: ColorUtils.arrowcolor,
                          size: 5.i,
                        )
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 2.h),

                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                    child: CustomButtonNew(
                      onPressed: () {
                        model.validateLocationsAndProceed(context, selectedVehicle, selectedFare, selectedVoucher, selectedGender, selectedPaymentMethod, widget.isSchedule, widget.date, widget.time);
                      },
                      textColor: Colors.white,
                      buttonName: "Find offers",
                      isLoading: model.rideHailingLoading,
                    ),
                  ),
                ),

                SizedBox(height: 1.h),

              ],
            ),
          ),
        );
      },
    );

  }

}

