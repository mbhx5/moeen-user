import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:moeen_user/models/body_type_model.dart';
import 'package:moeen_user/models/garage_model.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/widgets/custom_buttons/custom_button_new.dart';
import 'package:moeen_user/widgets/modal_sheets/new_user_bottom_sheet.dart';
import 'package:moeen_user/widgets/modal_sheets/schedule_booking_bottom_sheet.dart';
import 'package:page_transition/page_transition.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../app/locator.dart';
import '../../models/my_contact_model.dart';
import '../../utils/api_url.dart';
import '../../utils/image_utils.dart';
import '../../utils/color_utils.dart';
import '../../utils/constants.dart';
import '../../utils/font_utils.dart';
import '../../utils/theme.dart';
import '../../view_models/main_view_model.dart';
import '../../widgets/custom_buttons/custom_button.dart';
import '../../widgets/custom_text_fields/custom_text_field_icons.dart';
import '../../widgets/loader.dart';
import '../ride_hailing_management/choose_ride_hailing_bottom_sheet.dart';
import 'choose_towing_bottom_sheet.dart';
import '../../widgets/modal_sheets/dropoff_bottom_sheet.dart';
import '../../widgets/modal_sheets/pickup_bottom_sheet.dart';
import '../../widgets/text_widgets/textLocalizationWidget.dart';
import '../../widgets/text_widgets/text_widget.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';

class TowingBook extends StatefulWidget {

  BodyTypeModel selectedBodyType;
  String regNum;
  String passenger;
  String issue;

  TowingBook({
    super.key,
    required this.selectedBodyType,
    required this.regNum,
    required this.passenger,
    required this.issue,
  });

  @override
  State<TowingBook> createState() => _TowingBookState();
}

class _TowingBookState extends State<TowingBook> {

  MyContactModel? selectedContact;
  MyContactModel? addNewUserItem;
  GarageModel? selectedGarage;
  String? selectedPickupOption = "Pick up now";
  bool forSelf = true;
  bool isSchedule = false;
  var dateTime;

  LatLng? currentPosition;

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) async {
          model.dropOffAddress = "";
          model.polyLines.clear();
          model.clearMarkers();
          model.getMyAddresses();
          currentPosition = model.initialPosition!;
          model.getMyContacts();
          model.getNearbyServices();

          model.addMarker(
            id: 'pickup',
            position: currentPosition!,
            title: 'Pickup Location',
            assetPath: ImageUtils.myMarker,
          );

        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return Scaffold(
            backgroundColor: ColorUtils.mapColor,
            body: Column(
              children: [

                //Google Map
                Expanded(
                  flex: 2,
                  child: Stack(
                    children: [

                      GoogleMap(
                        onMapCreated: (controller) => model.mapController = controller,
                        initialCameraPosition: CameraPosition(target: model.initialPosition!, zoom: 14),
                        markers: model.markers,
                        polylines: model.polyLines,
                        mapToolbarEnabled: false,
                        zoomControlsEnabled: false,
                        zoomGesturesEnabled: true,
                        mapType: MapType.terrain,
                        myLocationEnabled: false,
                        myLocationButtonEnabled: false,
                      ),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 5.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [

                            FloatingActionButton.small(
                              onPressed: () {
                                model.clearMarkers();
                                model.goToMyLocation();
                                model.navigationService.navigateBack();
                              },
                              elevation: 1,
                              backgroundColor: ColorUtils.white,
                              child: Icon(Icons.arrow_back_rounded, color: ColorUtils.secondaryColor),
                              shape: CircleBorder(),
                            ),

                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  //padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(20),
                        topLeft: Radius.circular(20)
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      SizedBox(height: 2.h),

                      Container(
                        width: 10.w,
                        height: 5,
                        decoration: BoxDecoration(
                            color: ColorUtils.containerBgColor,
                            borderRadius: BorderRadius.circular(20)
                        ),
                      ),

                      SizedBox(height: 1.h),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Text(
                          "Plan your ride",
                          style: TextStyle(
                            color: ColorUtils.secondaryColor,
                            fontSize: 2.2.t,
                            fontFamily: FontUtils.balooBhaiSemiBold,
                          ),
                        ),
                      ),

                      Container(
                        height: 1,
                        width: MediaQuery.of(context).size.width,
                        color: ColorUtils.separatorColor,
                        margin: EdgeInsets.symmetric(vertical: 2.h),
                      ),

                      SizedBox(height: 1.h),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Row(
                          children: [

                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: DropdownButtonFormField2<String>(
                                  value: selectedPickupOption,
                                  onChanged: (value) async{
                                    setState(() {
                                      selectedPickupOption = value;
                                    });

                                    if (value == "Pick up now") {
                                      print("Pick up now option selected");
                                      isSchedule = false;
                                      dateTime = null; // clear the scheduled time
                                      setState(() {});
                                    }

                                    if (value == "Schedule" || value == DateFormat('d MMM, hh:mm a').format(dateTime)) {
                                      print("Schedule option selected");
                                      isSchedule = true;
                                      DateTime? dateResult = await showModalBottomSheet(
                                        context: context,
                                        backgroundColor: ColorUtils.white,
                                        showDragHandle: true,
                                        isScrollControlled: true,
                                        useSafeArea: true,
                                        builder: (_) => ScheduleBookingBottomSheet(),
                                      );

                                      if (dateResult != null) {
                                        // user picked a date
                                        setState(() {
                                          dateTime = dateResult;
                                          selectedPickupOption = DateFormat('d MMM, hh:mm a').format(dateResult);
                                        });
                                        print("Date: $dateResult");
                                      } else {
                                        // user canceled → revert to "Pick up now"
                                        setState(() {
                                          selectedPickupOption = "Pick up now";
                                          isSchedule = false;
                                        });
                                        print("Picker canceled → reverted to Pick up now");
                                      }
                                    }
                                  },
                                  items: [
                                    "Pick up now",
                                    dateTime != null
                                        ? "${DateFormat('d MMM, hh:mm a').format(dateTime!)}"
                                        : "Schedule"
                                  ]
                                      .map((item) => DropdownMenuItem<String>(
                                      value: item,
                                      child: Row(
                                        children: [

                                          Icon(Icons.watch_later_outlined, size: 4.i,),

                                          SizedBox(width: 2.w),

                                          Text(
                                              item.toString(),
                                              style: TextStyle(
                                                color: ColorUtils.darkGrayColor,
                                                fontFamily: FontUtils.balooBhaiRegular,
                                                fontSize: 1.6.t,
                                              )
                                          ),
                                        ],
                                      )
                                  ))
                                      .toList(),
                                  iconStyleData: IconStyleData(
                                    icon: const Icon(Icons.keyboard_arrow_down_rounded),
                                    iconEnabledColor: ColorUtils.arrowcolor,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: "",
                                    hintStyle: TextStyle(
                                      color: ColorUtils.darkGrayColor,
                                      fontFamily: FontUtils.balooBhaiRegular,
                                      fontSize: 1.4.t,
                                    ),
                                    filled: true,
                                    fillColor: ColorUtils.containerBgColor,
                                    enabledBorder: InputBorder.none,
                                    border: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    isDense: true,
                                    contentPadding: EdgeInsets.only(right: 2.w),
                                    errorStyle: MyTheme.textFieldErrorStyle,
                                    errorBorder: InputBorder.none,
                                    focusedErrorBorder: InputBorder.none,
                                    counterText: '',
                                  ),
                                  buttonStyleData: ButtonStyleData(
                                    padding: EdgeInsets.zero,
                                    height: 5.5.h,
                                  ),
                                  dropdownStyleData: DropdownStyleData(
                                    //maxHeight: 200,
                                    decoration: BoxDecoration(
                                      color: ColorUtils.white,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    //offset: const Offset(0, -5),
                                    elevation: 4,
                                    isOverButton: false,
                                  ),
                                  menuItemStyleData: MenuItemStyleData(
                                    padding: EdgeInsets.symmetric(horizontal: 3.w),
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(width: 2.w,),

                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: DropdownButtonFormField2<MyContactModel>(
                                  value: selectedContact,
                                  items: [
                                    DropdownMenuItem<MyContactModel>(
                                      value: MyContactModel(id: 0, name: "For me"),
                                      child: Row(
                                        children: [
                                          Icon(Icons.person_outline_rounded, size: 4.i,),
                                          SizedBox(width: 2.w),
                                          Text(
                                            "For me",
                                            style: TextStyle(
                                              color: ColorUtils.darkGrayColor,
                                              fontFamily: FontUtils.balooBhaiRegular,
                                              fontSize: 1.6.t,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    ...model.myContacts.map((value) {
                                      return DropdownMenuItem<MyContactModel>(
                                        value: value,
                                        child: Row(
                                          children: [
                                            Icon(value.id == -1 ? Icons.add : Icons.person_outline_rounded, size: 4.i,),
                                            SizedBox(width: 2.w),
                                            Text(
                                              "${value.name}",
                                              style: TextStyle(
                                                color: ColorUtils.darkGrayColor,
                                                fontFamily: FontUtils.balooBhaiRegular,
                                                fontSize: 1.6.t,
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),

                                    DropdownMenuItem<MyContactModel>(
                                      value: MyContactModel(id: -1, name: "New user"),
                                      child: Row(
                                        children: [
                                          Icon(Icons.add),
                                          SizedBox(width: 2.w),
                                          Text(
                                            "New user",
                                            style: TextStyle(
                                              color: ColorUtils.darkGrayColor,
                                              fontFamily: FontUtils.balooBhaiRegular,
                                              fontSize: 1.6.t,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                  onChanged: (value) async{
                                    if (value?.id == -1) {
                                      // showModalBottomSheet(
                                      //     context: context,
                                      //     backgroundColor: ColorUtils.white,
                                      //     showDragHandle: false,
                                      //     isScrollControlled: true,
                                      //     builder: (context) {
                                      //       return NewUserBottomSheet();
                                      //     });

                                      final newUser = await showModalBottomSheet<MyContactModel>(
                                        context: context,
                                        isScrollControlled: true,
                                        backgroundColor: Colors.white,
                                        showDragHandle: false,
                                        builder: (context) {
                                          return NewUserBottomSheet();
                                        },
                                      );

                                      if (newUser != null) {
                                        setState(() {
                                          //selectedContact = newUser;
                                          selectedContact = null;
                                        });
                                      }

                                      return;
                                    }
                                    else if (value?.id == 0){
                                      selectedContact = value;
                                      forSelf = true;
                                      setState(() {});
                                    }
                                    else {
                                      selectedContact = value;
                                      forSelf = false;
                                      setState(() {});
                                    }
                                  },
                                  iconStyleData: IconStyleData(
                                    icon: const Icon(Icons.keyboard_arrow_down_rounded),
                                    iconEnabledColor: ColorUtils.arrowcolor,
                                  ),
                                  hint: Row(
                                    children: [
                                      Icon(Icons.person_outline_rounded, size: 5.i,),
                                      SizedBox(width: 2.w),
                                      Text(
                                        "For me",
                                        style: TextStyle(
                                          color: ColorUtils.darkGrayColor,
                                          fontFamily: FontUtils.balooBhaiRegular,
                                          fontSize: 1.8.t,
                                        ),
                                      ),
                                    ],
                                  ),
                                  decoration: InputDecoration(
                                    hintText: "",
                                    hintStyle: TextStyle(
                                      color: ColorUtils.darkGrayColor,
                                      fontFamily: FontUtils.balooBhaiRegular,
                                      fontSize: 1.8.t,
                                    ),
                                    filled: true,
                                    fillColor: ColorUtils.containerBgColor,
                                    enabledBorder: InputBorder.none,
                                    border: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    isDense: true,
                                    contentPadding: EdgeInsets.only(right: 2.w),
                                    errorStyle: MyTheme.textFieldErrorStyle,
                                    errorBorder: InputBorder.none,
                                    focusedErrorBorder: InputBorder.none,
                                    counterText: '',
                                  ),
                                  buttonStyleData: ButtonStyleData(
                                    padding: EdgeInsets.zero,
                                    height: 5.5.h,
                                  ),
                                  dropdownStyleData: DropdownStyleData(
                                    //maxHeight: 200,
                                    decoration: BoxDecoration(
                                      color: ColorUtils.white,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    //offset: const Offset(0, -5),
                                    elevation: 4,
                                    isOverButton: false,
                                  ),
                                  menuItemStyleData: MenuItemStyleData(
                                    padding: EdgeInsets.symmetric(horizontal: 3.w),
                                  ),
                                ),
                              ),
                            ),

                          ],
                        ),
                      ),

                      SizedBox(height: 1.h),

                      Container(
                        padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 2.w),
                        margin: EdgeInsets.symmetric(horizontal: 4.w),
                        decoration: BoxDecoration(
                            color: ColorUtils.containerBgColor,
                            borderRadius: BorderRadius.circular(8)
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [

                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [

                                Icon(Icons.location_on_outlined, size: 5.i, color: ColorUtils.secondaryColor,),

                                Container(
                                  height: 5.h,
                                  width: 1.5,
                                  color: ColorUtils.secondaryColor,
                                ),

                                Icon(Icons.my_location_rounded, size: 4.i, color: ColorUtils.secondaryColor,),
                              ],
                            ),

                            SizedBox(width: 3.w,),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  InkWell(
                                      onTap: () {
                                        showModalBottomSheet(
                                            context: context,
                                            backgroundColor: ColorUtils.white,
                                            showDragHandle: true,
                                            isScrollControlled: true,
                                            useSafeArea: true,
                                            builder: (context) {
                                              return PickUpBottomSheet(pickupAddress: "${model.pickupAddress}");
                                            });
                                      },
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [

                                          Expanded(
                                            child: Text(
                                              model.pickupAddress!.isEmpty ? AppLocalizations.of(context)!.pickup_location : model.pickupAddress!,
                                              style: TextStyle(
                                                color: ColorUtils.secondaryColor,
                                                fontSize: 1.8.t,
                                                fontFamily: FontUtils.balooBhaiRegular,
                                              ),
                                            ),
                                          ),

                                        ],
                                      )
                                  ),

                                  Container(
                                    height: 1,
                                    width: MediaQuery.of(context).size.width,
                                    color: ColorUtils.separatorColor,
                                    margin: EdgeInsets.symmetric(vertical: 1.5.h),
                                  ),

                                  Text(
                                    model.dropOffAddress!.isEmpty ? AppLocalizations.of(context)!.drop_off_location : model.dropOffAddress!,
                                    style: TextStyle(
                                      color: ColorUtils.secondaryColor,
                                      fontSize: 1.8.t,
                                      fontFamily: FontUtils.balooBhaiRegular,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          ],
                        ),
                      ),

                      SizedBox(height: 2.h),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Row(
                          children: [

                            Text(
                              "Nearst garages",
                              style: TextStyle(
                                color: ColorUtils.secondaryColor,
                                fontSize: 1.8.t,
                                fontFamily: FontUtils.balooBhaiSemiBold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: .5.h),

                      model.nearbyServicesLoading ?
                      Center(child: Loader(),) :
                      MediaQuery.removePadding(
                        context: context,
                        removeTop: true,
                        child: ListView.separated(
                          itemCount: model.nearbyServices.length,
                          shrinkWrap: true,
                          primary: false,
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          itemBuilder: ((context, index) {

                            final garage = model.nearbyServices[index];

                            return InkWell(
                              onTap: () {
                                selectedGarage = garage;
                                model.dropOffAddress = garage.address;
                                LatLng selectedLocation = LatLng(
                                  double.parse(garage.latitude!),
                                  double.parse(garage.longitude!),
                                );
                                model.dropOffLocation = selectedLocation;
                                model.droplLatLng = selectedLocation;
                                setState(() {});
                              },
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
                                decoration: BoxDecoration(
                                    color: selectedGarage == garage ? ColorUtils.lightBlue : ColorUtils.transparent,
                                    borderRadius: BorderRadius.circular(10)
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [

                                    Icon(Icons.location_on_outlined, size: 5.i, color: ColorUtils.secondaryColor,),

                                    SizedBox(width: 4.w),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [

                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [

                                              TextWidget(
                                                text: "${garage.name}",
                                                color: ColorUtils.secondaryColor,
                                                fontSize: 1.8.t,
                                                fontFamily: FontUtils.balooBhaiSemiBold,
                                              ),
                                            ],
                                          ),

                                          Row(
                                            children: [

                                              Expanded(
                                                child: TextWidget(
                                                  text: "${garage.address}",
                                                  color: ColorUtils.darkGrayColor,
                                                  fontSize: 1.6.t,
                                                  fontFamily: FontUtils.balooBhaiRegular,
                                                ),
                                              ),

                                            ],
                                          ),
                                        ],
                                      ),
                                    ),

                                    SizedBox(width: 4.w),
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
                              margin: EdgeInsets.symmetric(vertical: .5.h),
                            );
                          }),
                        ),
                      ),

                      if(model.dropOffAddress!.isNotEmpty && model.pickupAddress!.isNotEmpty)
                        SizedBox(height: 4.h),

                      if(model.dropOffAddress!.isNotEmpty && model.pickupAddress!.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6.w),
                        child: CustomButtonNew(
                            buttonName: "Continue",
                            onPressed: (){
                              showModalBottomSheet(
                                  context: context,
                                  backgroundColor: ColorUtils.white,
                                  showDragHandle: false,
                                  isScrollControlled: true,
                                  builder: (context) {
                                    return ChooseTowingBottomSheet(
                                      selectedBodyType: widget.selectedBodyType,
                                      regNum: widget.regNum,
                                      passenger: int.parse(widget.passenger),
                                      issue: widget.issue,
                                      isSchedule: isSchedule,
                                      forSelf: forSelf,
                                      garageId: selectedGarage!.id!,
                                      customerId: forSelf ? 0 : selectedContact!.id!,
                                      dateTime: dateTime,
                                    );
                                  });
                            }
                        ),
                      ),

                      SizedBox(height: 2.h),

                    ],
                  ),
                ),
              ],
            ),
          );
        });
  }
}
