import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/theme.dart';
import 'package:stacked/stacked.dart';

import '../../app/locator.dart';
import '../../utils/color_utils.dart';
import '../../utils/constants.dart';
import '../../utils/font_utils.dart';
import '../../utils/image_utils.dart';
import '../../view_models/main_view_model.dart';
import '../custom_buttons/custom_button.dart';
import '../text_widgets/textLocalizationWidget.dart';
import '../text_widgets/text_widget.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';

class DropOffBottomSheet extends StatefulWidget {

  String dropOffAddress;
  DropOffBottomSheet({super.key, required this.dropOffAddress});

  @override
  State<DropOffBottomSheet> createState() => _DropOffBottomSheetState();
}

class _DropOffBottomSheetState extends State<DropOffBottomSheet> {

  TextEditingController dropOffController = TextEditingController();
  FocusNode dropOffFocus = FocusNode();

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
        dropOffController.text = widget.dropOffAddress;
        dropOffFocus.requestFocus();
      },
      disposeViewModel: false,
      builder: (context, model, child) {
        return Container(
          //height: MediaQuery.sizeOf(context).height * .4,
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
                    text: AppLocalizations.of(context)!.where_to,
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

              dropOffAutoComplete(model, dropOffController, dropOffFocus),

            ],
          ),
        );
      },
    );

  }

  Widget dropOffAutoComplete(MainViewModel model, TextEditingController controller, FocusNode focus) {
    return Directionality(
      textDirection: languageCode == "ar"
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: GooglePlaceAutoCompleteTextField(
        textEditingController: controller,
        focusNode: focus,
        googleAPIKey: Constants.kGoogleApiKey,
        inputDecoration: InputDecoration(
          hintText: AppLocalizations.of(context)!.where_you_want_to_go,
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
        boxDecoration: BoxDecoration(),
        debounceTime: 300,
        countries: ["pk", "ae", "ly"],
        isLatLngRequired: true,
        getPlaceDetailWithLatLng: (Prediction prediction) async{
          LatLng selectedLocation = LatLng(
            double.parse(prediction.lat ?? "0"),
            double.parse(prediction.lng ?? "0"),
          );
          model.dropOffLocation = selectedLocation;
          //model.dropOffAddress = await model.getAddress1(model.dropOffLocation!);
          model.dropOffAddress = prediction.description;
          model.droplLatLng = selectedLocation;
          model.addMarker(
            id: 'drop-off',
            position: selectedLocation,
            title: 'Drop-Off Location',
            assetPath: ImageUtils.destMarker,
          );
          model.setPolyLines();
          // model.notifyListeners();
          // setState(() {});
        },
        itemClick: (Prediction prediction) {
          controller.text = prediction.description ?? "";
          model.droplLatLng = LatLng(
            double.parse(prediction.lat ?? "0"),
            double.parse(prediction.lng ?? "0"),
          );
          controller.selection = TextSelection.fromPosition(TextPosition(offset: prediction.description?.length ?? 0));
          model.navigationService.navigateBack();
        },
        seperatedBuilder: Divider(),
        //containerHorizontalPadding: 10,
        itemBuilder: (context, index, Prediction prediction) {
          return Container(
            padding: EdgeInsets.all(10),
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

