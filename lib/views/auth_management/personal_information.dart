import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';
import 'package:moeen_user/utils/image_utils.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';
import 'package:moeen_user/utils/theme.dart';
import 'package:moeen_user/view_models/main_view_model.dart';
import 'package:moeen_user/widgets/app_bar_new.dart';
import 'package:moeen_user/widgets/custom_buttons/custom_button_new.dart';
import 'package:moeen_user/widgets/custom_text_fields/edit_text_field.dart';
import 'package:moeen_user/widgets/text_widgets/textLocalizationWidget.dart';
import 'package:stacked/stacked.dart';
import '../../app/locator.dart';

class PersonalInformation extends StatefulWidget {
  const PersonalInformation({super.key});

  @override
  State<PersonalInformation> createState() => _PersonalInformationState();
}

class _PersonalInformationState extends State<PersonalInformation> {

  final formKey = GlobalKey<FormState>();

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
        onViewModelReady: (model) {
          model.firstNameController.clear();
          model.lastNameController.clear();
          model.emailController.clear();
          model.referCodeController.clear();

          model.firstNameFocus.unfocus();
          model.lastNameFocus.unfocus();
          model.emailFocus.unfocus();
          model.referCodeFocus.unfocus();
        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return GestureDetector(
            onTap: () => context.unFocus(),
            child: Scaffold(
              backgroundColor: ColorUtils.bgColor,
              appBar: PreferredSize(
                  preferredSize: Size.fromHeight(kToolbarHeight + .5.h),
                  child: AppBarNew(showBackButton: true)
              ),
              bottomNavigationBar: Padding(
                padding: EdgeInsets.only(left: 4.w, right: 4.w, bottom: 3.h, top: .5.h),
                child: CustomButtonNew(
                  buttonName: AppLocalizations.of(context)!.continues,
                  isLoading: model.registerLoading,
                  onPressed: () async {
                    bool isValidated = formKey.currentState!.validate();
                    if (isValidated) {
                      await model.signupUser();
                      await model.updateFcmToken(await model.getFCMToken());
                    }
                  },
                ),
              ),
              body: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      TextLocalizationWidget(
                        text: "Personal Information",
                        fontSize: 2.2.t,
                        fontFamily: FontUtils.balooBhaiBold,
                        color: ColorUtils.secondaryColor,
                      ),

                      SizedBox(height: 4.h),

                      //First Name
                      Row(
                        children: [

                          Text(
                            "First Name",
                            style: TextStyle(
                              fontSize: 1.6.t,
                              fontFamily: FontUtils.balooBhaiRegular,
                              color: ColorUtils.paragraphColor,
                            ),
                          ),

                        ],
                      ),

                      SizedBox(height: .5.h),

                      //First Name
                      EditTextField(
                        textController: model.firstNameController,
                        focusNode: model.firstNameFocus,
                        hintText: "Enter first name here",
                        textInputType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        maxLength: 20,
                        textInputFormatter: [
                          FilteringTextInputFormatter.allow(
                              RegExp(r'[a-zA-Z ]'))
                        ],
                        textCapitalization: TextCapitalization.words,
                        validator: (value) {
                          if (model.firstNameController.text.isEmpty) {
                            return "First name is required!";
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 3.h),

                      //Last Name
                      Row(
                        children: [

                          Text(
                            "Last Name",
                            style: TextStyle(
                              fontSize: 1.6.t,
                              fontFamily: FontUtils.balooBhaiRegular,
                              color: ColorUtils.paragraphColor,
                            ),
                          ),

                        ],
                      ),

                      SizedBox(height: .5.h),

                      //Last Name
                      EditTextField(
                        textController: model.lastNameController,
                        focusNode: model.lastNameFocus,
                        hintText: "Enter last name here",
                        textInputType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        maxLength: 20,
                        textInputFormatter: [
                          FilteringTextInputFormatter.allow(
                              RegExp(r'[a-zA-Z ]'))
                        ],
                        textCapitalization: TextCapitalization.words,
                        validator: (value) {
                          if (model.lastNameController.text.isEmpty) {
                            return "Last name is required!";
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 3.h),

                      //Email
                      Row(
                        children: [

                          Text(
                            "Email",
                            style: TextStyle(
                              fontSize: 1.6.t,
                              fontFamily: FontUtils.balooBhaiRegular,
                              color: ColorUtils.paragraphColor,
                            ),
                          ),

                        ],
                      ),

                      SizedBox(height: .5.h),

                      //Email Controller
                      EditTextField(
                        textController: model.emailController,
                        focusNode: model.emailFocus,
                        hintText: "example@domain.com",
                        textInputType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          return model.validateSignupEmail();
                        },
                      ),

                      SizedBox(height: 3.h),

                      //Refer Code
                      Row(
                        children: [

                          Text(
                            "Refer Code",
                            style: TextStyle(
                              fontSize: 1.6.t,
                              fontFamily: FontUtils.balooBhaiRegular,
                              color: ColorUtils.paragraphColor,
                            ),
                          ),

                        ],
                      ),

                      SizedBox(height: .5.h),

                      //Refer Code Controller
                      EditTextField(
                        textController: model.referCodeController,
                        focusNode: model.referCodeFocus,
                        hintText: "Enter code here",
                        textInputType: TextInputType.text,
                        textInputAction: TextInputAction.done,
                        // validator: (value) {
                        //   if (model.referCodeController.text.isEmpty) {
                        //     return "Last name is required!";
                        //   }
                        //   return null;
                        // },
                      ),

                      SizedBox(height: 2.h),
                    ],
                  ),
                ),
              ),
            ),
          );
        });
  }

}
