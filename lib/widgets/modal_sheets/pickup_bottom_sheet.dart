import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:moeen_user/utils/constants.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/theme.dart';
import 'package:stacked/stacked.dart';

import '../../app/locator.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../utils/image_utils.dart';
import '../../view_models/main_view_model.dart';
import '../custom_buttons/custom_button.dart';
import '../text_widgets/textLocalizationWidget.dart';
import '../text_widgets/text_widget.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';

class PickUpBottomSheet extends StatefulWidget {

  String pickupAddress;
  PickUpBottomSheet({super.key, required this.pickupAddress});

  @override
  State<PickUpBottomSheet> createState() => _PickUpBottomSheetState();
}

class _PickUpBottomSheetState extends State<PickUpBottomSheet> {

  TextEditingController pickupController = TextEditingController();
  FocusNode pickupFocus = FocusNode();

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
        pickupController.text = widget.pickupAddress;
        pickupFocus.requestFocus();
      },
      disposeViewModel: false,
      builder: (context, model, child) {
        return Container(
          //height: MediaQuery.sizeOf(context).height * .8,
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            right: 4.w,
            left: 4.w,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Row(
                mainAxisAlignment: languageCode == "ar" ? MainAxisAlignment.end : MainAxisAlignment.start,
                children: [
                  TextLocalizationWidget(
                    text: AppLocalizations.of(context)!.pickupDetails,
                    maxLines: 1,
                    color: ColorUtils.secondaryColor,
                    fontSize: 2.5.t,
                    fontFamily: FontUtils.balooBhaijaanSemiBold,
                    fontWeight: FontWeight.normal,
                  ),
                  // InkWell(
                  //     onTap: () {
                  //       //controller.updateCartValue(false, controller.cartLength.string);
                  //       showModalBottomSheet(
                  //           elevation: 0,
                  //           context: context,
                  //           backgroundColor: Colors.transparent,
                  //           clipBehavior: Clip.hardEdge,
                  //           builder: (BuildContext bc) {
                  //             return SizedBox(
                  //                 height: MediaQuery.of(context).size.height *
                  //                     0.35,
                  //                 child: const CalendarRideSheet());
                  //           });
                  //     },
                  //     child: TimeDateSelectWidget()
                  // )
                ],
              ),

              SizedBox(height: 2.h),

              pickUpAutoComplete(model, pickupController, pickupFocus),

            ],
          ),
        );
      },
    );

  }

  Widget pickUpAutoComplete(MainViewModel model, TextEditingController controller, FocusNode focus) {
    return Directionality(
      textDirection: languageCode == "ar"
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: GooglePlaceAutoCompleteTextField(
        textEditingController: controller,
        focusNode: focus,
        googleAPIKey: Constants.kGoogleApiKey,
        inputDecoration: InputDecoration(
          hintText: "",
          hintStyle: TextStyle(
            color: ColorUtils.hintColor,
            fontFamily: FontUtils.balooBhaijaanRegular,
            fontSize: 1.8.t,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(
              width: 1,
              color: ColorUtils.lightGrayColor,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(
              width: 1,
              color: ColorUtils.lightGrayColor,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(
              width: 1,
              color: ColorUtils.lightGrayColor,
            ),
          ),
          isDense: true,
          contentPadding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.6.h),
        ),
        textStyle: TextStyle(
          color: ColorUtils.secondaryColor,
          fontFamily: FontUtils.balooBhaiRegular,
          fontSize: 1.8.t,
        ),
        boxDecoration: BoxDecoration(
          color: ColorUtils.white
        ),
        debounceTime: 300,
        countries: ["pk", "ae", "ly"],
        isLatLngRequired: true,
        getPlaceDetailWithLatLng: (Prediction prediction) async{
          LatLng selectedLocation = LatLng(
            double.parse(prediction.lat ?? "0"),
            double.parse(prediction.lng ?? "0"),
          );
          model.pickupLocation = selectedLocation;
          //model.pickupAddress = await model.getAddress1(model.pickupLocation!);
          model.pickupAddress = prediction.description;
          model.piclLatLng = selectedLocation;
          model.addMarker(
            id: 'pickup',
            position: selectedLocation,
            title: 'Pickup Location',
            assetPath: ImageUtils.myMarker,
          );
          model.setPolyLines();
          // model.notifyListeners();
          // setState(() {});
        },
        itemClick: (Prediction prediction) {
          controller.text = prediction.description ?? "";
          model.piclLatLng = LatLng(
            double.parse(prediction.lat ?? "0"),
            double.parse(prediction.lng ?? "0"),
          );
          controller.selection = TextSelection.fromPosition(TextPosition(offset: prediction.description?.length ?? 0));
          model.navigationService.navigateBack();
        },
        seperatedBuilder: Container(
          color: ColorUtils.secondaryColor,
          height: 1,
        ),
        //containerHorizontalPadding: 10,
        itemBuilder: (context, index, Prediction prediction) {
          return Container(
            padding: EdgeInsets.all(10),
            color: ColorUtils.white,
            child: Row(
              children: [
                Icon(Icons.location_on),
                SizedBox(width: 7),
                Expanded(child: Text(
                    "${prediction.description}",
                  style: TextStyle(
                    fontSize: 1.7.t,
                    color: ColorUtils.secondaryColor,
                    fontFamily: FontUtils.balooBhaijaanRegular
                  ),
                ))
              ],
            ),
          );
        },
        isCrossBtnShown: true,
      ),
    );
  }

}

