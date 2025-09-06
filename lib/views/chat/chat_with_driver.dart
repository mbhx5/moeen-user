import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';
import 'package:moeen_user/app/locator.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/constants.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';
import 'package:moeen_user/view_models/main_view_model.dart';
import 'package:moeen_user/widgets/back_button.dart';
import 'package:moeen_user/widgets/custom_text_fields/custom_text_field_icons.dart';
import 'package:moeen_user/widgets/loader.dart';
import 'package:moeen_user/widgets/text_widgets/text_widget.dart';
import 'package:stacked/stacked.dart';
import '../../utils/image_utils.dart';

class ChatWithDriver extends StatefulWidget {

  int bookingId;
  String vehicleMake;
  String vehicleModel;
  String vehicleReg;
  String driverName;

  ChatWithDriver({super.key,
    required this.bookingId,
    required this.vehicleMake,
    required this.vehicleModel,
    required this.vehicleReg,
    required this.driverName,
  });

  @override
  State<ChatWithDriver> createState() => _ChatWithDriverState();
}

class _ChatWithDriverState extends State<ChatWithDriver> with SingleTickerProviderStateMixin{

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
      onViewModelReady: (model) async {
        print("Booking Id: ${widget.bookingId}");
        model.getMessages(widget.bookingId);
      },
      disposeViewModel: false,
      builder: (context, model, child) {
        return Scaffold(
          backgroundColor: ColorUtils.white,
          body: Directionality(
            textDirection: languageCode == "ar"
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: Column(
              //mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(height: 1.h),

                Padding(
                  padding: EdgeInsets.only(left: 3.w, top: 4.h),
                  child: BackButtonWidget(
                    languageCode: "en",
                    popUntil: false,
                  ),
                ),

                SizedBox(height: 2.h),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Image.asset(
                              ImageUtils.defaultProfile,
                              height: 12.i,
                              width: 12.i,
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextWidget(
                                  text: widget.driverName,
                                  color: ColorUtils.secondaryColor,
                                  fontSize: 2.2.t,
                                  fontFamily: FontUtils.balooBhaijaanSemiBold,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [

                                    Text(
                                        "• ",
                                        style: TextStyle(
                                          color: ColorUtils.primaryColor,
                                          fontSize: 3.t,
                                          fontFamily: FontUtils.balooBhaijaanBold,
                                          height: .5
                                        )
                                    ),

                                    TextWidget(
                                      text: "Online",
                                      color: ColorUtils.primaryColor,
                                      fontSize: 1.6.t,
                                      fontFamily: FontUtils.balooBhaijaanRegular,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: (){},
                            icon: SvgPicture.asset(
                              ImageUtils.callIcon,
                              height: 8.i,
                              width: 8.i,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  height: 10,
                ),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: TextWidget(
                    text: "${widget.vehicleMake} ${widget.vehicleModel} | ${widget.vehicleReg}",
                    color: ColorUtils.grayColor,
                    fontSize: 1.8.t,
                    fontFamily: FontUtils.balooBhaijaanRegular,
                  ),
                ),

                SizedBox(height: 1.h),

                Container(
                  height: 2,
                  width: MediaQuery.of(context).size.width,
                  color: ColorUtils.separatorColor,
                  margin: EdgeInsets.symmetric(vertical: 1.h),
                ),

                SizedBox(height: 2.h),

                StreamBuilder<QuerySnapshot>(
                    stream: model.firestore.collection(Constants.bookingsCollection).doc(widget.bookingId.toString()).collection(Constants.chatsCollection).orderBy('createdAt', descending: true).snapshots(),
                    builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot){
                      return Expanded(
                        child: snapshot.connectionState == ConnectionState.waiting ? Loader() :
                        !snapshot.hasData ? Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [

                                // Image.asset(
                                //   Assets.noMessageIcon,
                                //   height: 35.i,
                                // ),

                                Text(
                                    "...Oops you don't have any message yet!",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        color: ColorUtils.secondaryColor,
                                        fontSize: 2.t,
                                        fontFamily: FontUtils.balooBhaijaanRegular,
                                        height: 1.5
                                    )
                                ),

                                SizedBox(height: 8.h,)
                              ],
                            )
                        ) : ListView(
                          reverse: true,
                          children: model.generateMessages(context, snapshot),
                        ),
                      );
                    }
                ),

                SizedBox(height: 1.h),

                Container(
                  height: 2,
                  width: MediaQuery.of(context).size.width,
                  color: ColorUtils.separatorColor,
                  margin: EdgeInsets.symmetric(vertical: 1.h),
                ),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3.w),
                  child: Row(
                    children: [

                      Expanded(
                        child: CustomTextFieldWithIcons(
                          textController: model.chatController,
                          focusNode: model.chatFocus,
                          hintText: AppLocalizations.of(context)!.type_here,
                          textInputType: TextInputType.text,
                          textInputAction: TextInputAction.done,
                          textCapitalization: TextCapitalization.sentences,
                          // validator: (value) {
                          //   return model.validateLoginEmail();
                          // },
                          contentPadding: EdgeInsets.symmetric(vertical: 1.5.h, horizontal: 0),
                          //prefixIcon1: Container(),
                        ),
                      ),

                      SizedBox(width: 2.w,),

                      IconButton(
                        onPressed: (){
                          if(model.chatController.text.isNotEmpty){
                            model.sendText(model.chatController.text, widget.bookingId);
                          }
                        },
                        icon: SvgPicture.asset(
                          ImageUtils.sendIcon,
                          // height: 8.i,
                          // width: 8.i,
                        ),
                        padding: EdgeInsets.zero,
                      ),

                    ],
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
