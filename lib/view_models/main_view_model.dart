import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:moeen_user/models/banner_model.dart';
import 'package:moeen_user/models/garage_model.dart';
import 'package:moeen_user/models/message_data.dart';
import 'package:moeen_user/models/my_address_model.dart';
import 'package:moeen_user/models/my_booking_model.dart';
import 'package:moeen_user/models/my_contact_model.dart';
import 'package:moeen_user/models/transaction_model.dart';
import 'package:moeen_user/models/trip_detail_model.dart';
import 'package:moeen_user/models/trip_list_model.dart';
import 'package:moeen_user/models/vehicle_type_model.dart';
import 'package:moeen_user/models/voucher_model.dart';
import 'package:moeen_user/models/wallet_model.dart';
import 'package:moeen_user/views/auth_management/login_screen.dart';
import 'package:moeen_user/views/auth_management/login_otp_ly.dart';
import 'package:moeen_user/views/auth_management/login_otp_pk.dart';
import 'package:moeen_user/views/auth_management/personal_information.dart';
import 'package:moeen_user/views/home/home_screen.dart';
import 'package:moeen_user/views/towing_booking_management/finding_towing_driver.dart';
import 'package:moeen_user/views/towing_booking_management/towing_driver_heading_dropoff.dart';
import 'package:moeen_user/views/towing_booking_management/towing_driver_hooked.dart';
import 'package:moeen_user/views/towing_booking_management/towing_driver_on_the_way.dart';
import 'package:path_provider/path_provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:moeen_user/app/locator.dart';
import 'package:moeen_user/l10n/l10n.dart';
import 'package:moeen_user/models/material_type_model.dart';
import 'package:moeen_user/models/notification_model.dart';
import 'package:moeen_user/models/my_bookings_model.dart';
import 'package:moeen_user/services/prefrence_viewModel.dart';
import 'package:moeen_user/utils/api_url.dart';
import 'package:moeen_user/utils/constants.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/toast_widget.dart';
import 'package:moeen_user/view_models/local_provider.dart';
import 'package:moeen_user/widgets/loader.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../models/body_type_model.dart';
import '../models/my_auth_model.dart';
import '../services/auth_service.dart';
import '../services/dio_service.dart';
import '../utils/image_utils.dart';
import '../utils/color_utils.dart';
import '../utils/font_utils.dart';
import '../views/auth_management/success_screen.dart';
import '../views/home/payment_web_view.dart';
import '../views/load_transport_management/book_load_transport.dart';
import '../views/load_transport_management/finding_load_transport_driver.dart';
import '../views/load_transport_management/load_transport_complete.dart';
import '../views/load_transport_management/load_transport_driver_arrived.dart';
import '../views/load_transport_management/load_transport_driver_heading_dropoff.dart';
import '../views/load_transport_management/load_transport_driver_loading.dart';
import '../views/load_transport_management/load_transport_driver_on_the_way.dart';
import '../views/load_transport_management/load_transport_driver_unloading.dart';
import '../views/ride_hailing_management/driver_arrived_screen_new.dart';
import '../views/ride_hailing_management/driver_on_the_way_screen_new.dart';
import '../views/ride_hailing_management/finding_taxi_driver_screen_new.dart';
import '../views/ride_hailing_management/on_the_way_screen_new.dart';
import '../views/ride_hailing_management/ride_complete_screen_new.dart';
import '../views/towing_booking_management/towing_complete.dart';
import '../views/towing_booking_management/towing_driver_arrived.dart';
import '../widgets/modal_sheets/select_image_bottomsheet.dart';
import 'navigationService.dart';
import 'package:get/get.dart' as get_route;
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';
import 'package:path/path.dart';
import 'package:get/get.dart' as g;

class MainViewModel extends BaseViewModel {
  Dio dio = Dio();
  late SharedPreferences prefs;
  DioService? dioService;
  ApiUrls? apiUrls;

  AuthService authService = AuthService();
  var navigationService = NavigationViewModel();

  PrefrencesViewModel prefViewModel = locator<PrefrencesViewModel>();

  String? selectedCountryCode = "+218";
  GlobalKey<FormState> formKeyLogin = GlobalKey<FormState>();
  final formKeySignup = GlobalKey<FormState>();
  final formKeyAddCard = GlobalKey<FormState>();
  final formKeyEditProfile = GlobalKey<FormState>();
  final formKeyChangePassword = GlobalKey<FormState>();
  var formKeyBookLoad = GlobalKey<FormState>();
  final formKeyMaterialWeight = GlobalKey<FormState>();

  TextEditingController emailControllerLoginScreen = TextEditingController();
  TextEditingController passwordControllerLoginScreen = TextEditingController();
  FocusNode emailFocusLoginScreen = FocusNode();
  FocusNode passwordFocusLoginScreen = FocusNode();
  TextEditingController subject = TextEditingController();
  TextEditingController reason = TextEditingController();
  FocusNode passwordFocusRegisterScreen = FocusNode();
  String loginEmailError = "";
  String loginPasswordError = "";
  bool isLoginPasswordVisible = false;

  bool isRegisterPasswordVisible = false;
  double? amountValue;

  FocusNode fullNameFocusSignupScreen = FocusNode();
  FocusNode lastNameFocusSignupScreen = FocusNode();
  FocusNode emailFocusSignupScreen = FocusNode();
  FocusNode passwordFocusSignupScreen = FocusNode();
  FocusNode confirmPasswordFocusSignupScreen = FocusNode();
  FocusNode mobileNumberFocus = FocusNode();
  FocusNode genderFocus = FocusNode();

  FocusNode fullNameFocusEPScreen = FocusNode();
  FocusNode lastNameFocusEPScreen = FocusNode();
  FocusNode emailFocusEPScreen = FocusNode();

  TextEditingController fullNameControllerSignupScreen = TextEditingController();
  TextEditingController lastNameControllerSignupScreen = TextEditingController();
  TextEditingController emailControllerSignupScreen = TextEditingController();
  TextEditingController passwordControllerSignupScreen = TextEditingController();
  TextEditingController confirmPasswordControllerSignupScreen = TextEditingController();
  TextEditingController countryControllerSignupScreen = TextEditingController();
  TextEditingController mobileNumberControllerSignupScreen = TextEditingController();
  TextEditingController genderControllerSignupScreen = TextEditingController();

  TextEditingController countryCodeControllerSignupScreen = TextEditingController(text: "+92");

  NotificationModel? fcmtoken;
  bool showSuggesionLoader = false;

  TextEditingController emailControllerFPScreen = TextEditingController();
  FocusNode emailFocusFWScreen = FocusNode();

  final formKeyForgotPassword = GlobalKey<FormState>();
  final formKeyResetPassword = GlobalKey<FormState>();

  String? userIdResertPassword;

  TextEditingController confirmPasswordControllerResetPasswordScreen = TextEditingController();
  FocusNode confirmPasswordFocusResetPasswordScreen = FocusNode();
  bool isForgotPasswordConfirmPasswordVisible = false;

  TextEditingController passwordControllerResetPasswordScreen = TextEditingController();
  FocusNode passwordFocusResetPasswordScreen = FocusNode();
  bool isForgotPasswordVisible = false;
  bool isChangrePasswordVisible = false;

  bool isChangreNewPasswordVisible = false;
  bool isChangePasswordConfirmPasswordVisible = false;

  TextEditingController otpPinControllerOTPVerificationScreen = TextEditingController();
  TextEditingController passwordControllerChangePasswordScreen = TextEditingController();
  TextEditingController passwordControllerNewPasswordScreen = TextEditingController();
  TextEditingController confirmPasswordControllerChangePasswordScreen = TextEditingController();

  FocusNode passwordFocusChangePasswordScreen = FocusNode();
  FocusNode passwordFocusNewChangePasswordScreen = FocusNode();
  FocusNode passwordFocusConfirmChangePasswordScreen = FocusNode();

  TextEditingController fullNameControllerEditProfilrScreen = TextEditingController();
  TextEditingController emailControllerEditProfileScreen = TextEditingController();
  TextEditingController mobileNumberControllerEditProfileScreen = TextEditingController();
  TextEditingController genderControllerEditProfileScreen = TextEditingController();
  TextEditingController countryControllerEditProfileScreen = TextEditingController();
  TextEditingController materialDetail = TextEditingController();
  FocusNode materialDetailf = FocusNode();

  String? homeAdress;

  // LatLng? homeLatLong;
  // HomeModel? homeModel;
  bool showHomeLoader = true;

  int? code;
  int? genderId;

  File? imageFromGallery;
  ImagePicker picker = ImagePicker();
  XFile? pickedFile;
  File? editProfileImageUser;

  bool isTermsAccepted = false;

  List genderList = [
    "Male",
    "Female",
  ];

  List languageOptions = [
    "English",
    "عربي",
  ];

  String? validateLoginEmail() {
    if (emailControllerLoginScreen.text.isEmpty) {
      return AppLocalizations.of(
              StackedService.navigatorKey!.currentState!.context)!
          .enterEmail;
    }
    if (!Helpers.checkEmail(emailControllerLoginScreen.text)) {
      return "Email is not valid";
    }
    if (emailControllerLoginScreen.text.length > 5) {
      if (emailControllerLoginScreen.text.isEmail == false) {
        return AppLocalizations.of(
                StackedService.navigatorKey!.currentState!.context)!
            .enterEmail;
      }
    }
    return null;
  }

  Future updateFcmToken(String fcm) async {
    try {
      // showLoader();
      // final random = Random();
      // final randomNumber =
      // random.nextInt(1000); // Generate a random number between 0 and 999
      // final customRef = "testing${randomNumber}";
      var response = await authService.fcmtoken({
        "user_id": " ${prefViewModel.userDetail?.userId}",
        "fcm_token": fcm,
        // "subject": subject.text,
      });
      print(response.data["success"] == 1);
      if (response.data["success"] == 1) {
        fcmtoken = NotificationModel.fromJson(response.data);

        // navigationService.navigateTo(to: HomePageScreen());
        // );
        // Helpers.showSuccessToast(
        //   StackedService.navigatorKey!.currentState!.context,
        //   AppLocalizations.of(
        //           StackedService.navigatorKey!.currentState!.context)!
        //       .verificationCodeHasBeenResent,
        // );
        // // Open the specific web URL after success
        // String paymentUrl =
        //     "https://webhook.site/#!/view/5ce36f1d-0b95-42fd-989f-7aefc30ae39d/9b211b69-0f06-441b-8259-cf82fad90648";

        // if (await canLaunch(paymentUrl)) {
        //   await launch(paymentUrl); // Open the web URL
        // } else {
        //   print("Could not launch $paymentUrl");
        // } // get_route.navigator!.pop();
        showSuggesionLoader = false;
        notifyListeners();
      } else {
        // Helpers.showErrorToast(
        //     StackedService.navigatorKey!.currentState!.context,
        //     AppLocalizations.of(
        //             StackedService.navigatorKey!.currentState!.context)!
        //         .cancelBooking,
        //     L10n.all[prefViewModel.languageValue ?? 0]);
      }

      notifyListeners();
    } catch (e) {
      print(e.toString());
    }
  }

  Future fcmtokenlogout() async {
    try {
      showLoader();
      // final random = Random();
      // final randomNumber =
      //     random.nextInt(1000); // Generate a random number between 0 and 999
      // final customRef = "testing${randomNumber}";
      var response = await authService.fcmtoken({
        "user_id": " ${prefViewModel.userDetail?.userId}",
        "fcm_token": "",
        // "subject": subject.text,
      });
      print(response.data["success"] == 1);
      if (response.data["success"] == 1) {
        // fcmtoken = notificationmodel.fromJson(response.data);

        // navigationService.navigateTo(to: HomePageScreen());
        // );
        // Helpers.showSuccessToast(
        //   StackedService.navigatorKey!.currentState!.context,
        //   AppLocalizations.of(
        //           StackedService.navigatorKey!.currentState!.context)!
        //       .verificationCodeHasBeenResent,
        // );
        // // Open the specific web URL after success
        // String paymentUrl =
        //     "https://webhook.site/#!/view/5ce36f1d-0b95-42fd-989f-7aefc30ae39d/9b211b69-0f06-441b-8259-cf82fad90648";

        // if (await canLaunch(paymentUrl)) {
        //   await launch(paymentUrl); // Open the web URL
        // } else {
        //   print("Could not launch $paymentUrl");
        // } // get_route.navigator!.pop();
        showSuggesionLoader = false;
        notifyListeners();
      } else {
        // Helpers.showErrorToast(
        //     StackedService.navigatorKey!.currentState!.context,
        //     AppLocalizations.of(
        //             StackedService.navigatorKey!.currentState!.context)!
        //         .cancelBooking,
        //     L10n.all[prefViewModel.languageValue ?? 0]);
      }

      notifyListeners();
    } catch (e) {
      print(e.toString());
    }
  }

  Future resendPass(String email) async {
    try {
      showLoader();
      var response = await authService.forgotPassPost({
        "email": email,
      });
      print(response.data["success"]);
      if (response.data["success"] == 1) {
        get_route.navigator!.pop();
        otpPinControllerOTPVerificationScreen.clear();

        Helpers.showSuccessToast(
            StackedService.navigatorKey!.currentState!.context,
            AppLocalizations.of(
                    StackedService.navigatorKey!.currentState!.context)!
                .verificationCodeHasBeenResent);
      } else {
        get_route.navigator!.pop();

        Helpers.showErrorToast(
            StackedService.navigatorKey!.currentState!.context,
            response.data["message"],
            "en");
      }
      notifyListeners();
    } catch (e) {
      print(e.toString());
    }
  }

  Future emailVerificationResent() async {
    try {
      code = Random().nextInt(9999);
      print("4 digit$code");
      showLoader();
      var response = await authService.verifyEmailPost(
          {"email": emailControllerSignupScreen.text, "code": code});
      print(response.data["success"]);
      //if (response is Response) {
      if (response.data["success"] == 1) {
        get_route.navigator!.pop();

        Helpers.showSuccessToast(
            StackedService.navigatorKey!.currentState!.context,
            AppLocalizations.of(
                    StackedService.navigatorKey!.currentState!.context)!
                .verificationCodeHasBeenResent);
      } else {
        get_route.navigator!.pop();

        Helpers.showErrorToast(
            StackedService.navigatorKey!.currentState!.context,
            response.data["errors"]["email"][0],
            "en");
      }
      notifyListeners();
    } catch (e) {
      print(e.toString());
    }
  }

  String? validateSignupEmail() {
    if (emailController.text.isEmpty) {
      return AppLocalizations.of(
              StackedService.navigatorKey!.currentState!.context)!
          .enterEmail;
    }
    if (emailController.text.isEmail == false) {
      return AppLocalizations.of(
              StackedService.navigatorKey!.currentState!.context)!
          .incorrectEmail;
    }
    return null;
  }

  Future resendOtp(countryCode, mobileNumber) async {
    try {
      showLoader();

      String apiUrl = "";

      if(mobileNumber.toString().startsWith("94") || mobileNumber.toString().startsWith("92")){
        apiUrl = ApiUrls.libyana_otp_base_url + ApiUrls.generate_otp;
      }
      else {
        apiUrl = ApiUrls.madar_otp_base_url + ApiUrls.generate_otp;
      }

      print(apiUrl);
      print(countryCode.toString().substring(1));
      print(mobileNumber);

      dio.options.headers['Content-Type'] = "application/json";
      dio.options.headers['X-API-Key'] = Constants.xApiKey;
      var response = await dio.post(apiUrl, data: {"msisdn": "${countryCode.toString().substring(1)}$mobileNumber"});

      if (response.statusCode == 200) {
        get_route.navigator!.pop();
        Helpers.showSuccessToast(
            StackedService.navigatorKey!.currentState!.context,
            AppLocalizations.of(StackedService.navigatorKey!.currentState!.context)!.otp_resent_successfully
        );
      } else {
        get_route.navigator!.pop();
        Helpers.showErrorToast(
            StackedService.navigatorKey!.currentState!.context,
            response.data["error"], L10n.all[prefViewModel.languageValue ?? 0]);
      }
      notifyListeners();
    } on DioException catch (e) {
      print(e.response!.data["error"]);
      get_route.navigator!.pop();
      Helpers.showErrorToast(
          StackedService.navigatorKey!.currentState!.context,
          e.response!.data["error"], L10n.all[prefViewModel.languageValue ?? 0]);
    }
  }

  validateChangePasswordFields() {
    bool? isValid = formKeyChangePassword.currentState?.validate();
    if (isValid ?? false) {
      changePassword();
    }
  }

  Future changePassword() async {
    try {
      showLoader();
      var response = await authService.changePasswordPost({
        "old_password": passwordControllerChangePasswordScreen.text,
        "new_password": passwordControllerNewPasswordScreen.text,
        "user_id": prefViewModel.userDetail?.userId
      });
      print(response.data["success"]);
      if (response.data["success"] == 1) {
        userIdResertPassword = "";
        prefViewModel.removeUserInfo();
        await prefViewModel.removeUserData();
        navigationService.navigateTo(
            to: SuccessScreen(
          image: ImageUtils.imagesResetPasswordLock,
          buttonText: AppLocalizations.of(
                  StackedService.navigatorKey!.currentState!.context)!
              .loginText,
          onButtonPressed: () async {
            navigationService.navigateToRemoveUntil(
              to: const LoginScreen(),
            );
          },
          subTitle: AppLocalizations.of(
                  StackedService.navigatorKey!.currentState!.context)!
              .yourPasswordHasBeenChangedSuccessfullyUseYourNewPasswordToLogin,
          title: AppLocalizations.of(
                  StackedService.navigatorKey!.currentState!.context)!
              .congratulation,
          onBackPressed: () {
            navigationService.navigateToRemoveUntil(
              to: const LoginScreen(),
            );
          },
        ));
      } else {
        get_route.navigator!.pop();

        Helpers.showErrorToast(
            StackedService.navigatorKey!.currentState!.context,
            response.data["message"],
            "en");
      }
      notifyListeners();
    } catch (e) {
      print(e.toString());
    }
  }

  validateEditProfileFields() {
    bool? isValid = formKeyEditProfile.currentState?.validate();
    if (isValid ?? false) {
      editProfile();
    }
  }

  Future editProfile() async {
    try {
      showLoader();

      var response = await authService.editProfilePost({
        "user_id": prefViewModel.userDetail?.userId,
        "user_name": fullNameControllerEditProfilrScreen.text,
        "emailid": emailControllerEditProfileScreen.text,
        "phone_code": selectedCountryCode,
        "mobno": mobileNumberControllerEditProfileScreen.text,
        "gender": genderId,
        if (editProfileImageUser != null)
          "profile_pic": await MultipartFile.fromFile(
              editProfileImageUser!.path,
              filename: basename(editProfileImageUser!.path)),
        "edit": 1
      });
      print(response.data["success"]);
      if (response.data["success"] == 1) {
        get_route.navigator!.pop();
        prefViewModel.userDetail?.userName =
            fullNameControllerEditProfilrScreen.text;
        prefViewModel.userDetail?.emailid =
            emailControllerEditProfileScreen.text;
        prefViewModel.userDetail?.phoneCode = selectedCountryCode;
        prefViewModel.userDetail?.mobno =
            mobileNumberControllerEditProfileScreen.text;
        if (editProfileImageUser != null) {
          prefViewModel.userDetail?.profilePic =
              response.data["data"]["userinfo"]["profile_pic"];
        }
        prefViewModel.userDetail?.gender = genderId.toString();
        var userData = {
          "user_id": prefViewModel.userDetail?.userId,
          "api_token": prefViewModel.userDetail?.apiToken,
          "user_type": "C",
          "user_name": fullNameControllerEditProfilrScreen.text,
          "mobno": mobileNumberControllerEditProfileScreen.text,
          "phone_code": selectedCountryCode,
          "emailid": emailControllerEditProfileScreen.text,
          "gender": genderId.toString(),
          "status": 1,
          "profile_pic": editProfileImageUser != null
              ? response.data["data"]["userinfo"]["profile_pic"]
              : prefViewModel.userDetail?.profilePic
        };
        await prefViewModel.saveUserData(Userinfo.fromJson(userData));

        Helpers.showSuccessToast(
            StackedService.navigatorKey!.currentState!.context,
            AppLocalizations.of(
                    StackedService.navigatorKey!.currentState!.context)!
                .yourProfileHasBeenUpdatedSuccessfully);
      } else {
        get_route.navigator!.pop();

        Helpers.showErrorToast(
            StackedService.navigatorKey!.currentState!.context,
            response.data["message"],
            "en");
      }
      notifyListeners();
    } catch (e) {
      print(e.toString());
    }
  }

  Future<dynamic> getImageAskIfCamOrGallery(BuildContext context, bool cropType) async {
    imageFromGallery = null;
    notifyListeners();
    debugPrint(imageFromGallery.toString());
    await showModalBottomSheet<void>(
        backgroundColor: Colors.white,
        context: context,
        isScrollControlled: true,
        builder: (BuildContext context) {
          return SelectImageUploadSheet(
            selectedIndex: (int val) {
              getImage1(context, val, cropType);
            },
          );
        });
    print("next 2 line");
    debugPrint(imageFromGallery.toString());
    debugPrint(imageFromGallery?.path.toString());
    return imageFromGallery;
  }

  String? validateEditProfileEmail() {
    if (emailControllerEditProfileScreen.text.isEmpty) {
      return AppLocalizations.of(
              StackedService.navigatorKey!.currentState!.context)!
          .enterEmail;
    }
    if (emailControllerEditProfileScreen.text.isEmail == false) {
      return AppLocalizations.of(
              StackedService.navigatorKey!.currentState!.context)!
          .incorrectEmail;
    }
    return null;
  }

  void getLaguageCode(context) {
    Provider.of<LocaleProvider>(context, listen: false)
        .setLocale(L10n.all[prefViewModel.languageValue ?? 0]);
  }

  Future getImage1(BuildContext context, int type, bool cropStyle, {bool addCropper = true}) async {
    XFile? image;
    // File? imageGot;
    // XFile? pickedFile;

    if (type == 0) {
      image = await picker.pickImage(source: ImageSource.camera);
    } else {
      image = await picker.pickImage(source: ImageSource.gallery);
    }
    pickedFile = image;
    // notifyListeners();
    //profileFileImage = File(_pickedFile!.path);
    debugPrint(pickedFile?.path);
    if (pickedFile?.path == null) {
      //  navigationService.navigateBack();
      return null;
    } else {
      debugPrint("CropImage function Future Work");
      addCropper == true
          ? await cropImage(context, pickedFile!.path, cropStyle)
          : imageFromGallery = File(pickedFile!.path);
      navigationService.navigateBack();
      return imageFromGallery;
    }
  }

  Future<File?> cropImage(BuildContext context, String path, bool cropStyle) async {
    CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: path,
      compressFormat: ImageCompressFormat.png,
      aspectRatio: CropAspectRatio(ratioX: 1, ratioY: 1),
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: ColorUtils.primaryColor,
          toolbarWidgetColor: ColorUtils.white,
          lockAspectRatio: true,
          cropStyle: CropStyle.circle,
          aspectRatioPresets: [
            CropAspectRatioPreset.square,
          ],
        ),
        IOSUiSettings(
          title: 'Crop Image',
          aspectRatioLockEnabled: true,
          cropStyle: CropStyle.circle,
          aspectRatioPresets: [
            CropAspectRatioPreset.square,
          ],
        ),
      ],
    );
    if (croppedFile != null) {
      imageFromGallery = File(croppedFile.path);
      debugPrint("Image Updated");
      debugPrint("$imageFromGallery");
      notifyListeners();
    }
    return imageFromGallery;
  }

  void showLoader() {
    showDialog(
      context: StackedService.navigatorKey!.currentContext!,
      builder: (context) {
        return Loader();
      },
    );
  }

  void showErrorMessage(String msg) async {
    g.Get.snackbar(
      "Failed!",
      msg,
      icon: Icon(
        Icons.cancel_outlined,
        color: ColorUtils.alertColor,
        size: 10.i,
      ),
      snackPosition: g.SnackPosition.TOP,
      //backgroundColor: ColorUtils.greenColor,
      colorText: ColorUtils.black,
      shouldIconPulse: false,
      duration: Duration(seconds: 3),
      padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
      titleText: Text(
        "Failed!",
        style: TextStyle(
            color: ColorUtils.black,
            fontFamily: FontUtils.balooBhaijaanBold,
            fontSize: 2.t,
            height: 1),
      ),
      messageText: Text(
        msg,
        style: TextStyle(
            color: ColorUtils.black,
            fontFamily: FontUtils.balooBhaiRegular,
            fontSize: 1.5.t,
            height: 1),
      ),
    );
  }

  String? selectedWeight;
  String? pickupAddress = "";
  String? dropOffAddress = "";
  LatLng? piclLatLng;
  LatLng? droplLatLng;

  GoogleMapController? mapController;

  List<VehicleTypeModel> vehicleTypes = [];

  bool vehicleTypesLoading = false;

  Future getVehicleTypes(context) async {
    try {
      vehicleTypesLoading = true;
      notifyListeners();

      vehicleTypes.clear();

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      await dio.get(ApiUrls.get_all_vehicle_types).then((value) async {
        if (value.statusCode == 200) {
          print("Success");

          vehicleTypes = value.data["data"].map<VehicleTypeModel>((item) => VehicleTypeModel.fromJson(item)).toList();

          print("Vehicle Types Count: ${vehicleTypes.length}");
          vehicleTypesLoading = false;
          notifyListeners();
        } else {
          print("Failed");
          vehicleTypesLoading = false;
          notifyListeners();
          Helpers.showErrorToast(context, value.data["message"], "en");
        }
      });
    } on DioException catch (e) {
      vehicleTypesLoading = false;
      notifyListeners();
      Helpers.showErrorToast(
          context, e.response!.statusMessage.toString(), "en");
      return e.response;
    }
  }

  double calculateFare(VehicleTypeModel vehicle, totalKms, estimateTime, discount, discountType){

    // print("Distance: $totalKms");

    double baseFare = 0.0;
    double stdFare = 0.0;
    double timeRate = 0.0;
    double otherFee = 0.0;

    for (var fare in vehicle.fares!) {
      if(fare.keyName!.contains("base_fare")){
        baseFare = double.tryParse(fare.keyValue!)!;
      }
      if(fare.keyName!.contains("std_fare")){
        stdFare = double.tryParse(fare.keyValue!)!;
      }
      if(fare.keyName!.contains("time_rate")){
        timeRate = double.tryParse(fare.keyValue!)!;
      }
      if(fare.keyName!.contains("other_fee")){
        otherFee = double.tryParse(fare.keyValue!)!;
      }
    }

    double calculateStdFare = stdFare * totalKms;
    double calculateTimeRate = timeRate * estimateTime;

    double totalAmount = baseFare + calculateStdFare + calculateTimeRate + otherFee;

    if(discount > 0){
      if(discountType == "percent"){
        double discountAmount = (totalAmount * discount) / 100;
        totalAmount = totalAmount - discountAmount;
      }
      else if(discountType == "amount"){
        totalAmount = totalAmount - discount;
      }
    }

    // print("Vehicle Type: ${vehicle.displayname}");
    // print("Base Fare: ${baseFare}");
    // print("Std Fare: ${stdFare}");
    // print("Time Rate: ${calculateTimeRate}");
    // print("Other Fee: ${otherFee}");
    // print("Total Amount: ${totalAmount.toPrecision(2)}");
    return totalAmount.toPrecision(2);

  }

  LatLng? pickupLocation;
  LatLng? dropOffLocation;
  LatLng? _initialPosition;

  LatLng? get initialPosition => _initialPosition;

  Future<void> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _initialPosition = LatLng(37.7749, -122.4194); // Default location
      notifyListeners();
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _initialPosition = LatLng(37.7749, -122.4194);
        notifyListeners();
        return;
      }
    }

    Position position = await Geolocator.getCurrentPosition();
    _initialPosition = LatLng(position.latitude, position.longitude);
    pickupLocation = _initialPosition;
    pickupAddress = await getAddress1(pickupLocation!);
    setPolyLines();

    // Add marker for current location
    markers.clear();
    BitmapDescriptor customIcon = await _getCustomMarker();
    markers.add(
      Marker(
        markerId: MarkerId("marker"),
        position: initialPosition!,
        icon: customIcon,
      ),
    );
    notifyListeners();
  }

  Set<Polyline> polyLines = {};

  void selectLocation(LatLng position) async {
    if (pickupLocation == null) {
      pickupLocation = position;
    } else if (dropOffLocation == null) {
      dropOffLocation = position;
    } else {
      pickupLocation = position;
      dropOffLocation = null;
    }

    if (pickupLocation != null && dropOffLocation != null) {
      polyLines.clear(); // Clear previous polyline before adding new one

      PolylinePoints polylinePoints = PolylinePoints();
      PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
        googleApiKey: Constants.kGoogleApiKey,
        request: PolylineRequest(
          origin:
              PointLatLng(pickupLocation!.latitude, pickupLocation!.longitude),
          destination: PointLatLng(
              dropOffLocation!.latitude, dropOffLocation!.longitude),
          mode: TravelMode.driving,
        ),
      );

      if (result.points.isNotEmpty) {
        List<LatLng> polylineCoordinates = result.points
            .map((point) => LatLng(point.latitude, point.longitude))
            .toList();

        polyLines.add(
          Polyline(
            polylineId: const PolylineId("route"),
            points: polylineCoordinates,
            color: ColorUtils.primaryColor,
            width: 5,
          ),
        );
      } else {
        print("Polyline error: ${result.errorMessage}");
      }
    }

    notifyListeners(); // Update UI
  }

  void setPolyLines() async {
    if (pickupLocation != null && dropOffLocation != null) {
      polyLines.clear(); // Clear previous polyline before adding new one

      PolylinePoints polylinePoints = PolylinePoints();
      PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
        googleApiKey: Constants.kGoogleApiKey,
        request: PolylineRequest(
          origin:
              PointLatLng(pickupLocation!.latitude, pickupLocation!.longitude),
          destination: PointLatLng(
              dropOffLocation!.latitude, dropOffLocation!.longitude),
          mode: TravelMode.driving,
        ),
      );

      if (result.points.isNotEmpty) {
        List<LatLng> polylineCoordinates = result.points
            .map((point) => LatLng(point.latitude, point.longitude))
            .toList();

        polyLines.add(
          Polyline(
            polylineId: const PolylineId("route"),
            points: polylineCoordinates,
            color: ColorUtils.polyLineColor,
            width: 4,
          ),
        );
      } else {
        print("Polyline error: ${result.errorMessage}");
      }
    }
    notifyListeners(); // Update UI
  }

  Future<String> getAddress1(LatLng location) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(location.latitude, location.longitude);

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        return "${place.street}, ${place.locality}, ${place.country}";
      }
    } catch (e) {
      print("Error fetching address: $e");
    }
    return '${location.latitude.toStringAsFixed(4)}, ${location.longitude.toStringAsFixed(4)}';
  }

  double calculateDistance(double? sourceLat, double? sourceLong, double? destLat, double? destLong) {
    if (sourceLat == null ||
        sourceLong == null ||
        destLat == null ||
        destLong == null) {
      throw ArgumentError("Source or Destination coordinates are null");
    }

    double distanceInMeters = Geolocator.distanceBetween(
        sourceLat, // Source Latitude
        sourceLong, // Source Longitude
        destLat, // Destination Latitude
        destLong // Destination Longitude
        );

    double distanceInKm = distanceInMeters / 1000; // Convert meters to kilometers
    print("${distanceInMeters}");

    return double.parse(distanceInKm.toStringAsFixed(2));
  }

  double? distanceInKmtax;
  // bool isLoading = false;
  int? selectedVehicleId;
  String? selectedVehicle;

  StreamSubscription? subscription;
  Timer? timer;

  bool rideHailingLoading = false;

  void validateLocationsAndProceed(context, selectedVehicle, finalFare, selectedVoucher, selectedGender, paymentMethod, bool isSchedule, date, time) {
    if (pickupLocation == null ) {
      Helpers.showError(context, "Pickup is required");
      return;
    }

    if (dropOffLocation == null) {
      Helpers.showError(context, "Drop-off is required");
      return;
    }

    if (selectedVehicle == null) {
      Helpers.showError(context, "Vehicle is required");
      return;
    }

    if (selectedGender.toString().isEmpty) {
      Helpers.showError(context, "Gender is required");
      return;
    }

    if (paymentMethod.toString().isEmpty) {
      Helpers.showError(context, "Payment method is required");
      return;
    }

    if(isSchedule){
      bookScheduledTaxi(
          selectedVehicle.id,
          selectedVoucher,
          paymentMethod.toString(),
          date,
          time
      );
    }
    else{
      navigationService.navigateToPushReplacement(to: FindingTaxiDriverScreenNew(
        sourceAddress: pickupAddress ?? "",
        destAddress: dropOffAddress ?? "",
        sourceLat: pickupLocation!.latitude,
        sourceLng: pickupLocation!.longitude,
        destLat: dropOffLocation!.latitude,
        destLng: dropOffLocation!.longitude,
        vehicleId: selectedVehicleId!,
        selectedVehicle: selectedVehicle,
        totalFare: finalFare,
        selectedVoucher: selectedVoucher,
        gender: selectedGender,
        paymentMethod: paymentMethod,
      ));
    }

  }

  Future<int> bookTaxi(sourceAddress, destAddress, sourceLat, sourceLng, destLat, destLng, vehicleId, selectedVoucher, gender, paymentMethod) async {
    try {
      double distanceInKm = calculateDistance(
        sourceLat,
        sourceLng,
        destLat,
        destLng,
      );

      print("Distance: $distanceInKm km");

      rideHailingLoading = true;
      notifyListeners();

      Map<String, dynamic> requestData = {
        "booking_type": 1,
        "user_id": prefViewModel.userDetail?.userId,
        "source_address": sourceAddress,
        "dest_address": destAddress,
        "source_lat": sourceLat,
        "source_long": sourceLng,
        "dest_lat": destLat,
        "dest_long": destLng,
        "vehicle_typeid": vehicleId,
        "total_kms": distanceInKm,
        "gender": gender,
        "payment_method": paymentMethod.toString().toLowerCase(),
      };

      if (selectedVoucher != null) {
        requestData["promo_code"] = selectedVoucher.code;
      }

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers['Accept'] = "application/json";
      var response = await dio.post(ApiUrls.book_now_industrial,
          data: FormData.fromMap(requestData));

      if (response.statusCode == 200) {
        int bookingId = response.data["data"]["booking_id"];

        await FirebaseFirestore.instance.collection(Constants.bookingsCollection).doc(bookingId.toString()).set({
          'bookingId': bookingId.toString(),
          'userId': prefViewModel.userDetail?.userId,
          'driverId': "",
          'status': "request",
          'createdAt': FieldValue.serverTimestamp(),
          'latitude': 0,
          'longitude': 0,
        });

        rideHailingLoading = false;
        listenForRideAccept(bookingId.toString(), selectedVoucher);
        return bookingId;

      } else {
        rideHailingLoading = false;
        navigationService.navigateBack();
        Helpers.showErrorToast(StackedService.navigatorKey!.currentState!.context, response.data["message"], "en");
        return 0;
      }

    } on DioException catch (e) {
      print(e.response.toString());
      rideHailingLoading = false;
      notifyListeners();
      // Helpers.showErrorToast(
      //   StackedService.navigatorKey!.currentState!.context,
      //   e.response!.data["message"],
      // );
      return 0;
    }
  }

  Future bookScheduledTaxi(vehicleId, selectedVoucher, paymentMethod, date, time) async {
    try {
      rideHailingLoading = true;
      notifyListeners();

      var travelInfo = await getTravelInfo(
        sourceLatLng: "${pickupLocation!.latitude},${pickupLocation!.longitude}",
        destinationLatLng: "${dropOffLocation!.latitude},${dropOffLocation!.longitude}",
      );

      FormData formData = FormData.fromMap({
        "booking_type": 1,
        "user_id": prefViewModel.userDetail?.userId,
        "source_address": pickupAddress,
        "dest_address": dropOffAddress,
        "source_lat": pickupLocation!.latitude,
        "source_long": pickupLocation!.longitude,
        "dest_lat": dropOffLocation!.latitude,
        "dest_long": dropOffLocation!.longitude,
        "vehicle_typeid": vehicleId,
        "payment_method": paymentMethod.toString().toLowerCase(),
        "total_kms": double.parse(travelInfo!['distance'].toStringAsFixed(1)),
        "estimate_time": travelInfo['duration'],
        "gender": "male",
        "schedule": true,
        "journey_date": date,
        "journey_time": time,
      });

      if (selectedVoucher != null) {
        formData.files.add(MapEntry("promo_code", selectedVoucher.code));
      }

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";
      var response = await dio.post(ApiUrls.bookScheduled, data: formData);

      if (response.data["success"] == 1) {

        final bookingIdList = response.data['data']['booking_id'];

        int? bookingId;
        if (bookingIdList is List && bookingIdList.isNotEmpty) {
          bookingId = bookingIdList.first;
        }

        await FirebaseFirestore.instance.collection(Constants.bookingsCollection).doc(bookingId.toString()).set({
          'bookingId': bookingId.toString(),
          'userId': prefViewModel.userDetail!.userId,
          'driverId': "",
          'status': "request",
          'createdAt': FieldValue.serverTimestamp(),
          'latitude': 0,
          'longitude': 0,
        });

        rideHailingLoading = false;
        notifyListeners();
        navigationService.navigateToRemoveUntil(to: HomeScreen());
        Helpers.showSuccess(
            StackedService.navigatorKey!.currentState!.context,
            "Scheduled Trip Requested",
            "Your scheduled trip has been requested. Stay tuned — you’ll receive notifications with updates and further instructions.");

      } else {
        rideHailingLoading = false;
        notifyListeners();
        Helpers.showError(
            StackedService.navigatorKey!.currentState!.context,
            response.data["message"]);
      }
    } on DioException catch (e) {
      print(e.response!.data["message"]);
      rideHailingLoading = false;
      notifyListeners();
      Helpers.showError(
          StackedService.navigatorKey!.currentState!.context,
          e.response!.data["message"].toString());
      return e.response;
    }
  }

  void listenForRideAccept(String bookingId, VoucherModel? selectedVoucher) {

    print("listenForRideAccept");
    subscription = FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(bookingId)
        .snapshots()
        .listen((snapshot) async{
      if (snapshot.exists) {
        String status = snapshot.get("status");
        print("Booking Status: $status");

        // Stop listening if status changes to "completed" or any final state
        if (status == "ongoing") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          timer?.cancel();
          // await getMyCurrentBookingDetails(taxiBookNowModel!.data!.bookingId!);
          await getMyCurrentTrip();
        }
      }
    });

    // Stop after 3 minutes
    timer = Timer(Duration(minutes: 3), () async{
      print("3 minutes passed, stopping listener.");
      Map<String, dynamic> requestData = {
        "type": "C",
        "booking_id": bookingId,
        "reason": "No driver found",
        "subject": "No driver found",
      };
      await dio.post(ApiUrls.cancel_booking, data: FormData.fromMap(requestData));
      subscription?.cancel();
      timer?.cancel();
      Helpers.showErrorToast(
          StackedService.navigatorKey!.currentState!.context,
          AppLocalizations.of(StackedService.navigatorKey!.currentState!.context)!.we_are_unable_to_find_your_driver, L10n.all[prefViewModel.languageValue ?? 0]);
      navigationService.navigateToRemoveUntil(to: HomeScreen());

    });
  }

  void listenForDriverArrive(TripDetailModel trip) {
    subscription = FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(trip.booking!.id.toString())
        .snapshots()
        .listen((snapshot) async{
      if (snapshot.exists) {
        String status = snapshot.get("status");
        print("Booking Status: $status");

        // Stop listening if status changes to "completed" or any final state
        if (status == "arrived") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          navigationService.navigateToPushReplacement(to: DriverArrivedScreenNew(myBooking: trip));
        }
        if (status == "cancel") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          timer?.cancel();
          navigationService.navigateToRemoveUntil(to: HomeScreen());
          Helpers.showError(
              StackedService.navigatorKey!.currentState!.context,
              "Your booking has been cancelled by the driver. Please book your ride again.");
        }
      }
    });
  }

  void listenForRideStart(TripDetailModel trip) {
    subscription = FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(trip.booking!.id.toString())
        .snapshots()
        .listen((snapshot) async{
      if (snapshot.exists) {
        String status = snapshot.get("status");
        print("Booking Status: $status");
        if (status == "start") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          navigationService.navigateToPushReplacement(to: OnTheWayScreenNew(myBooking: trip));
        }
        if (status == "cancel") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          timer?.cancel();
          navigationService.navigateToRemoveUntil(to: HomeScreen());
          Helpers.showError(
              StackedService.navigatorKey!.currentState!.context,
              "Your booking has been cancelled by the driver. Please book your ride again.");
        }
      }
    });
  }

  void listenForRideComplete(TripDetailModel trip) {
    subscription = FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(trip.booking!.id.toString())
        .snapshots()
        .listen((snapshot) async{
      if (snapshot.exists) {
        String status = snapshot.get("status");
        print("Booking Status: $status");
        if (status == "complete") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          navigationService.navigateToPushReplacement(to: RideCompleteScreenNew(myBooking: trip));
        }
        if (status == "cancel") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          timer?.cancel();
          navigationService.navigateToRemoveUntil(to: HomeScreen());
          Helpers.showError(
              StackedService.navigatorKey!.currentState!.context,
              "Your booking has been cancelled by the driver. Please book your ride again.");
        }
      }
    });
  }

  List<MyBookingsModel> industrialBookingsList = [];
  bool industrialBookingLoading = false;
  bool taxiBookingLoading = false;
  bool notificationsLoading = false;
  List<MyBookingModel> myTaxiBookings = [];

  Future getIndustrialBookings() async {
    try {
      industrialBookingLoading = true;
      notifyListeners();

      industrialBookingsList.clear();

      var response = await authService.rideHistory("industrial");

      print("Full Response: ${response?.data}");

      if (response?.data["success"]) {
        industrialBookingsList = (response.data["data"] as List).map((element) => MyBookingsModel.fromJson(element)).toList();

        industrialBookingLoading = false;
        notifyListeners();
      } else {
        print("Data format incorrect or empty list: ${response?.data["data"]}");
        industrialBookingLoading = false;
        notifyListeners();
      }
    } catch (e, stacktrace) {
      print("Error: ${e.toString()}");
      print("Stacktrace: $stacktrace");
      industrialBookingLoading = false;
      notifyListeners();
    }
  }

  Future getTaxiBookings() async {
    try {
      taxiBookingLoading = true;
      notifyListeners();

      myTaxiBookings.clear();

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      var response = await dio.get(ApiUrls.rideHistory, queryParameters: {"type": "taxi"},);

      print("Full Response: ${response.data}");

      if (response.data["success"]) {
        myTaxiBookings = (response.data["data"] as List).map((element) => MyBookingModel.fromJson(element)).toList();

        taxiBookingLoading = false;
        notifyListeners();
      } else {
        print("Data format incorrect or empty list: ${response.data["data"]}");
        taxiBookingLoading = false;
        notifyListeners();
      }
    } catch (e, stacktrace) {
      print("Error: ${e.toString()}");
      print("Stacktrace: $stacktrace");
      taxiBookingLoading = false;
      notifyListeners();
    }
  }

  void makePhoneCall(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      // Handle error if the call cannot be made
      print('Could not launch $phoneUri');
    }
  }

  Set<Polyline> polyLinesriderdetails = {};

  Future<void> polylinesfunction(double originlat, double orginlong, double deslat, double destlong) async {
    polyLinesriderdetails
        .clear(); // Clear previous polyline before adding new one

    PolylinePoints polylinePoints = PolylinePoints();
    PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
      googleApiKey: Constants.kGoogleApiKey,
      request: PolylineRequest(
        origin: PointLatLng(originlat, orginlong),
        destination: PointLatLng(deslat, destlong),
        mode: TravelMode.driving,
      ),
    );

    if (result.points.isNotEmpty) {
      List<LatLng> polylineCoordinates = result.points
          .map((point) => LatLng(point.latitude, point.longitude))
          .toList();

      polyLinesriderdetails.add(
        Polyline(
          polylineId: const PolylineId("route"),
          points: polylineCoordinates,
          color: ColorUtils.polyLineColor, // Use your desired color
          width: 3,
        ),
      );
      notifyListeners();
    } else {
      print("Polyline error: ${result.errorMessage}");
    }
  }

  bool vouchersLoading = false;
  List<VoucherModel> myVouchersList = [];

  Future getMyVouchers(context) async {
    try {
      vouchersLoading = true;
      notifyListeners();

      myVouchersList.clear();

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      await dio.get(ApiUrls.get_my_vouchers).then((value) async {
        if (value.statusCode == 200) {
          print("Success");

          myVouchersList = value.data["data"].map<VoucherModel>((item) => VoucherModel.fromJson(item)).toList();

          print("My Vouchers Count: ${myVouchersList.length}");
          vouchersLoading = false;
          notifyListeners();
        } else {
          print("Failed");
          vouchersLoading = false;
          notifyListeners();
          //Helpers.showErrorToast(context, value.data["message"], "en");
        }
      });
    } on DioException catch (e) {
      vouchersLoading = false;
      notifyListeners();
      //Helpers.showErrorToast(context, e.response!.statusMessage.toString(), "en");
      return e.response;
    }
  }

  List<MessageData> messagesList = [];
  TextEditingController chatController = TextEditingController();
  FocusNode chatFocus = FocusNode();
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  generateMessages(context, AsyncSnapshot<QuerySnapshot> snapshot) {
    return snapshot.data!.docs
        .map<Widget>((doc) => Container(
      child: Row(
        children: doc.get('authorId') != prefViewModel.userDetail!.userId
            ? generateReceiverLayout(context, doc)
            : generateSenderLayout(context, doc),
      ),
    ))
        .toList();
  }

  List<Widget> generateReceiverLayout(context, DocumentSnapshot documentSnapshot) {
    return <Widget>[
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
                margin: EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
                //padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.sizeOf(context).width * .6,
                  minWidth: MediaQuery.sizeOf(context).width * .1,
                ),
                // decoration: BoxDecoration(
                //     color: ColorUtils.lightGrayColor,
                //     borderRadius: BorderRadius.circular(20),
                //     border: Border.all(color: ColorUtils.lightGrayColor, width: 1)
                // ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    if(documentSnapshot.get('type') == "text")
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 4.w),
                        decoration: BoxDecoration(
                            color: ColorUtils.lightGreen,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: ColorUtils.lightGreen, width: 1)
                        ),
                        child: Text(
                          "${documentSnapshot.get('text')}",
                          style: TextStyle(
                            fontFamily: FontUtils.balooBhaijaanRegular,
                            fontSize: 2.t,
                            color: ColorUtils.secondaryColor,
                          ),
                        ),
                      ),

                    SizedBox(height: .5.h),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 3.w),
                      child: Text(
                        documentSnapshot.get('createdAt') == null ? "${DateFormat("EEE, hh:mm a").format(DateTime.now())}" : "${DateFormat("EEE, hh:mm a").format(documentSnapshot.get('createdAt').toDate())}",
                        style: TextStyle(
                          fontFamily: FontUtils.balooBhaijaanRegular,
                          fontSize: 1.5.t,
                          color: ColorUtils.arrowcolor,
                        ),
                      ),
                    ),
                  ],
                )
            ),
          ],
        ),
      ),
    ];
  }

  List<Widget> generateSenderLayout(context, DocumentSnapshot documentSnapshot) {
    return <Widget>[
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            Container(
                margin: EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
                //padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.sizeOf(context).width * .6,
                  minWidth: MediaQuery.sizeOf(context).width * .1,
                ),
                // decoration: BoxDecoration(
                //     color: ColorUtils.lightGrayColor,
                //     borderRadius: BorderRadius.circular(20),
                //     border: Border.all(color: ColorUtils.lightGrayColor, width: 1)
                // ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [

                    if(documentSnapshot.get('type') == "text")
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 4.w),
                        decoration: BoxDecoration(
                            color: ColorUtils.lightGrayColor,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: ColorUtils.lightGrayColor, width: 1)
                        ),
                        child: Text(
                          "${documentSnapshot.get('text')}",
                          style: TextStyle(
                            fontFamily: FontUtils.balooBhaijaanRegular,
                            fontSize: 2.t,
                            color: ColorUtils.secondaryColor,
                          ),
                        ),
                      ),

                    SizedBox(height: .5.h),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 3.w),
                      child: Text(
                        documentSnapshot.get('createdAt') == null ? "${DateFormat("EEE, hh:mm a").format(DateTime.now())}" : "${DateFormat("EEE, hh:mm a").format(documentSnapshot.get('createdAt').toDate())}",
                        style: TextStyle(
                          fontFamily: FontUtils.balooBhaijaanRegular,
                          fontSize: 1.5.t,
                          color: ColorUtils.arrowcolor,
                        ),
                      ),
                    ),
                  ],
                )
            ),
          ],
        ),
      ),
    ];
  }

  Future<void> sendText(String text, bookingId) async {

    chatController.clear();

    var messageId = firestore.collection(Constants.bookingsCollection).doc(bookingId.toString()).collection(Constants.chatsCollection).doc().id;

    MessageData messageData = MessageData(
      id: messageId,
      authorId: prefViewModel.userDetail!.userId,
      text: text,
      type: "text",
      createdAt: FieldValue.serverTimestamp(),
      updatedAt: FieldValue.serverTimestamp(),
    );

    firestore.collection(Constants.bookingsCollection).doc(bookingId.toString()).collection(Constants.chatsCollection).add(messageData.toJson()).then((documentReference) {
      notifyListeners();
    }).catchError((e) {});

    firestore.collection(Constants.bookingsCollection).doc(bookingId).update({"updatedAt" : FieldValue.serverTimestamp()});
  }

  void getMessages(bookingId) async{

    messagesList.clear();

    QuerySnapshot messagesResponse = await firestore.collection(Constants.bookingsCollection).doc(bookingId.toString()).collection(Constants.chatsCollection).get();

    if(messagesResponse.size > 0){
      for (var messagedoc in messagesResponse.docs){
        Map<String, dynamic>? messagedocData = messagedoc.data() as Map<String, dynamic>?;
        MessageData messagedata = MessageData.fromJson(messagedocData!);
        messagesList.add(messagedata);
      }
      print("${messagesList.length}");
      print("success");
      notifyListeners();
    }
    else{
      print("Failed");
      notifyListeners();
    }

  }

  Future<String> getFCMToken() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    String? token = await messaging.getToken();
    print("FCM Token: $token");
    return token!;
  }

  bool isRatingLoading = false;

  List<NotificationModel> notificationsList = [];

  Future getNotifications() async {
    try {
      notificationsLoading = true;
      notifyListeners();

      notificationsList.clear();

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      var response = await dio.get(ApiUrls.getNotifications);

      print("Full Response: ${response.data}");

      if (response.statusCode == 200) {
        notificationsList = (response.data["data"] as List).map((element) => NotificationModel.fromJson(element)).toList();

        notificationsLoading = false;
        notifyListeners();
      } else {
        print("Data format incorrect or empty list: ${response.data["data"]}");
        notificationsLoading = false;
        notifyListeners();
      }
    } catch (e, stacktrace) {
      print("Error: ${e.toString()}");
      print("Stacktrace: $stacktrace");
      notificationsLoading = false;
      notifyListeners();
    }
  }

  bool isCancelLoading = false;

  Future cancelBooking(bookingId, reason, subject) async {
    try {
      isCancelLoading = true;
      notifyListeners();

      Map<String, dynamic> requestData = {
        "type": "C",
        "booking_id": bookingId,
        "reason": reason,
        "subject": subject,
      };

      var response = await dio.post(ApiUrls.cancel_booking, data: FormData.fromMap(requestData));

      if(response.statusCode == 200){
        print("Success");
        isCancelLoading = false;
        subscription?.cancel();
        timer?.cancel();
        notifyListeners();
        navigationService.navigateToRemoveUntil(to: HomeScreen());
        Helpers.showSuccessToast(
            StackedService.navigatorKey!.currentState!.context,
            AppLocalizations.of(
                StackedService.navigatorKey!.currentState!.context)!
                .your_booking_is_cancelled);
      }
      else{
        print("Failed");
        isCancelLoading = false;
        notifyListeners();
        showErrorMessage(response.data["message"]);
      }
    } on DioException catch (e) {
      print(e.response!.toString());
      isCancelLoading = false;
      Helpers.showErrorToast(
          StackedService.navigatorKey!.currentState!.context,
          e.response!.toString(),
          L10n.all[prefViewModel.languageValue ?? 0]);
    }
  }

  Future<bool> checkIfEmailExists(String email) async {
    try {
      final response = await dio.post(
        ApiUrls.check_email,
        data: {'email': email},
        options: Options(
          headers: {'Content-Type': 'application/json'},
        ),
      );

      if (response.statusCode == 200) {
        return response.data['success'] == true;
      } else {
        return false;
      }
    } catch (e) {
      print('Dio error: $e');
      return false;
    }
  }

  Future<bool> checkIfNumberExists(String countryCode, String number) async {
    try {
      final response = await dio.post(
        ApiUrls.check_number,
        data: {'mobile_number': number},
        options: Options(
          headers: {'Content-Type': 'application/json'},
        ),
      );

      if (response.statusCode == 200) {
        return response.data['success'] == true;
      } else {
        return false;
      }
    } catch (e) {
      print('Dio error: $e');
      return false;
    }
  }

  Future<String?> getTravelTime({required String sourceLatLng, required String destinationLatLng,}) async {

    final url = 'https://maps.googleapis.com/maps/api/distancematrix/json';

    try {
      final response = await dio.get(url, queryParameters: {
        'origins': sourceLatLng,
        'destinations': destinationLatLng,
        'key': Constants.kDistanceMatrixApiKey,
      });

      if (response.statusCode == 200) {
        final data = response.data;

        final durationText = data['rows'][0]['elements'][0]['duration']['text'];
        return durationText; // e.g., "12 mins"
      } else {
        print('Request failed: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching travel time: $e');
    }

    return null;
  }

  void requestLocationPermission(BuildContext context) async {
    bool isLocationServiceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!isLocationServiceEnabled) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Enable Location Services"),
          content: Text("Location services are disabled. Please turn on GPS to continue."),
          actions: [
            TextButton(
              onPressed: () {
                Geolocator.openLocationSettings();
                Navigator.pop(context);
              },
              child: Text("Open Settings"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
          ],
        ),
      );
      return;
    }

    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Permission Required"),
          content: Text("Location permission is denied. Please enable it in settings."),
          actions: [
            TextButton(
              onPressed: () {
                Geolocator.openAppSettings();
                Navigator.pop(context);
              },
              child: Text("Open App Settings"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
          ],
        ),
      );
      return;
    }

    print("Location permission granted and GPS is enabled.");
  }

  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController referCodeController = TextEditingController();

  FocusNode firstNameFocus = FocusNode();
  FocusNode lastNameFocus = FocusNode();
  FocusNode emailFocus = FocusNode();
  FocusNode referCodeFocus = FocusNode();

  bool loginLoading = false;
  bool registerLoading = false;
  bool profileImageLoading = false;

  Future loginPakUser(phoneNumber, countryCode) async {
    try {
      loginLoading = true;
      notifyListeners();

      var response = await authService.loginPost({
        "user_type": "C",
        "mobno": phoneNumber.toString().trim(),
        "phone_code": countryCode
      });

      switch(response.data["success"]){
        case 0:{
          loginLoading = false;
          notifyListeners();
          navigationService.navigateTo(
              to: LoginOtpPk(
                user: null,
                countryCode: countryCode,
                mobileNumber: phoneNumber,
                to: PersonalInformation(),
                isNewUser: true,
              ));
          break;
        }
        case 1:{
          loginLoading = false;
          notifyListeners();
          navigationService.navigateTo(
              to: LoginOtpPk(
                user: Userinfo.fromJson(response.data["data"]["userinfo"]),
                countryCode: countryCode,
                mobileNumber: phoneNumber,
                to: HomeScreen(),
                isNewUser: false,
              ));
          break;
        }
        case 2:{
          loginLoading = false;
          notifyListeners();
          Helpers.showError(
              StackedService.navigatorKey!.currentState!.context,
              "This number is registered with driver account. Please try with another number.");
          break;
        }
        default:{
          loginLoading = false;
          notifyListeners();
          Helpers.showError(
              StackedService.navigatorKey!.currentState!.context,
              "Something went wrong. Please try again later.");
          break;
        }
      }
      // if (response.data["success"] == 1) {
      //   loginLoading = false;
      //   notifyListeners();
      //   navigationService.navigateTo(
      //       to: LoginOtpPk(
      //         user: Userinfo.fromJson(response.data["data"]["userinfo"]),
      //         countryCode: countryCode,
      //         mobileNumber: phoneNumber,
      //         to: HomePageScreen(),
      //         isNewUser: false,
      //       ));
      //
      // } else {
      //   loginLoading = false;
      //   notifyListeners();
      //   navigationService.navigateTo(
      //       to: LoginOtpPk(
      //         user: null,
      //         countryCode: countryCode,
      //         mobileNumber: phoneNumber,
      //         to: PersonalInformation(),
      //         isNewUser: true,
      //       ));
      // }

    } on DioException catch (e) {
      print(e.response!.data["error"]);
      loginLoading = false;
      notifyListeners();
      Helpers.showError(
          StackedService.navigatorKey!.currentState!.context,
          e.response!.data["error"]);
    }
  }

  Future loginLibyaUser(phoneNumber, countryCode) async {
    try {
      loginLoading = true;
      notifyListeners();

      var response = await authService.loginPost({
        "user_type": "C",
        "mobno": phoneNumber.toString().trim(),
        "phone_code": countryCode
      });

      switch(response.data["success"]){
        case 0:{
          generateOtpNew(
              countryCode,
              phoneNumber.toString().trim(),
              null,
              true
          );
          break;
        }
        case 1:{
          generateOtpNew(
              countryCode,
              phoneNumber.toString().trim(),
              Userinfo.fromJson(response.data["data"]["userinfo"]),
              false
          );
          break;
        }
        case 2:{
          loginLoading = false;
          notifyListeners();
          Helpers.showError(
              StackedService.navigatorKey!.currentState!.context,
              "This number is registered with driver account. Please try with another number.");
          break;
        }
        default:{
          loginLoading = false;
          notifyListeners();
          Helpers.showError(
              StackedService.navigatorKey!.currentState!.context,
              "Something went wrong. Please try again later.");
          break;
        }
      }
    } on DioException catch (e) {
      print(e.response!.data["error"]);
      loginLoading = false;
      notifyListeners();
      Helpers.showError(
          StackedService.navigatorKey!.currentState!.context,
          e.response!.data["error"]);
    }
  }

  Future generateOtpNew(countryCode, mobileNumber, user, isNewUser) async {
    try {
      String apiUrl = "";

      if(mobileNumber.toString().startsWith("94") || mobileNumber.toString().startsWith("92")){
        apiUrl = ApiUrls.libyana_otp_base_url + ApiUrls.generate_otp;
      }
      else {
        apiUrl = ApiUrls.madar_otp_base_url + ApiUrls.generate_otp;
      }

      dio.options.headers['Content-Type'] = "application/json";
      dio.options.headers['X-API-Key'] = Constants.xApiKey;
      var response = await dio.post(apiUrl, data: {"msisdn": "${countryCode.toString().substring(1)}$mobileNumber"});

      if (response.statusCode == 200) {
        loginLoading = false;
        notifyListeners();
        navigationService.navigateTo(
            to: LoginOtpLy(
              user: user,
              countryCode: countryCode,
              mobileNumber: mobileNumber,
              isNewUser: isNewUser,
            ));
      } else {
        loginLoading = false;
        notifyListeners();
        Helpers.showError(
            StackedService.navigatorKey!.currentState!.context,
            response.data["error"]);
      }
    } on DioException catch (e) {
      print(e.response!.data["error"]);
      loginLoading = false;
      notifyListeners();
      Helpers.showError(
          StackedService.navigatorKey!.currentState!.context,
          e.response!.data["error"]);
    }
  }

  Future verifyOtpNew(countryCode, mobileNumber, otp, user, isNewUser) async {
    try {
      loginLoading = true;
      notifyListeners();
      String apiUrl = "";

      if(mobileNumber.toString().startsWith("94") || mobileNumber.toString().startsWith("92")){
        apiUrl = ApiUrls.libyana_otp_base_url + ApiUrls.verify_otp;
      }
      else {
        apiUrl = ApiUrls.madar_otp_base_url + ApiUrls.verify_otp;
      }

      dio.options.headers['Content-Type'] = "application/json";
      dio.options.headers['X-API-Key'] = Constants.xApiKey;
      var response = await dio.post(apiUrl,
          data: {
            "msisdn": "${countryCode.toString().substring(1)}$mobileNumber",
            "otp": otp,
          });

      if (response.statusCode == 200) {
        loginLoading = false;
        notifyListeners();

        if(isNewUser){
          navigationService.navigateToPushReplacement(to: PersonalInformation());
        }
        else{
          await prefViewModel.saveUserData(user);
          navigationService.navigateToRemoveUntil(to: HomeScreen());
        }
      } else {
        loginLoading = false;
        notifyListeners();
        Helpers.showError(
            StackedService.navigatorKey!.currentState!.context,
            response.data["errors"]["email"][0]);
      }
    } on DioException catch (e) {
      print(e.response!.data["error"]);
      loginLoading = false;
      notifyListeners();
      Helpers.showError(
          StackedService.navigatorKey!.currentState!.context,
          e.response!.data["error"]);
    }
  }

  Future signupUser() async {
    try {
      registerLoading = true;
      notifyListeners();

      dio.options.headers["Accept"] = "application/json";
      var response = await dio.post(ApiUrls.sign_up, data: FormData.fromMap({
        "first_name": firstNameController.text,
        "last_name": lastNameController.text,
        "emailid": emailController.text,
        "phone_code": selectedCountryCode,
        "mobno": mobileNumberControllerSignupScreen.text,
        "gender": 1,
        "mode": 1,
        "user_type": 'C',
      }));
      print("Success Response: ${response.data["success"]}");
      if (response.data["success"]) {
        await prefViewModel.saveUserData(Userinfo.fromJson(response.data["data"]["userinfo"]));
        dioService!.updateOptions();
        registerLoading = false;
        notifyListeners();
        navigationService.navigateToRemoveUntil(to: HomeScreen());
      } else {
        registerLoading = false;
        notifyListeners();
        Helpers.showError(
          StackedService.navigatorKey!.currentState!.context,
          response.data["message"],
        );
      }
    }  on DioException catch (e) {
      registerLoading = false;
      notifyListeners();
      Helpers.showError(
          StackedService.navigatorKey!.currentState!.context,
          e.response!.data["message"]);
    }
  }

  Future<XFile?> getCapturedImage(context) async {
    ImagePicker picker = ImagePicker();
    var result = await picker.pickImage(source: ImageSource.camera);

    if (result != null) {
      XFile originalFile = result;
      int sizeInBytes = await originalFile.length();
      double sizeInMB = sizeInBytes / (1024 * 1024);

      // If under 2MB, return directly
      if (sizeInMB <= 2) return originalFile;

      // If it's an image, try to compress
      String ext = originalFile.path.split('.').last.toLowerCase();
      if (['jpg', 'jpeg', 'png'].contains(ext)) {
        final dir = await getTemporaryDirectory();
        String targetPath = '${dir.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.$ext';

        final compressedFile = await FlutterImageCompress.compressAndGetFile(
          originalFile.path,
          targetPath,
          quality: 50, // You can tweak this
        );

        if (compressedFile != null) {
          return XFile(compressedFile.path);
        }
      }

      // If it's a document or compression failed
      return null;
    }
  }

  Future<XFile?> getMaterialImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['png', 'jpg', 'jpeg'],
      allowMultiple: false,
      allowCompression: true,
      compressionQuality: 80,
    );

    if (result != null) {
      XFile originalFile = result.xFiles.single;
      int sizeInBytes = await originalFile.length();
      double sizeInMB = sizeInBytes / (1024 * 1024);

      // If under 2MB, return directly
      if (sizeInMB <= 2) return originalFile;

      // If it's an image, try to compress
      String ext = originalFile.path.split('.').last.toLowerCase();
      if (['jpg', 'jpeg', 'png'].contains(ext)) {
        final dir = await getTemporaryDirectory();
        String targetPath = '${dir.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.$ext';

        final compressedFile = await FlutterImageCompress.compressAndGetFile(
          originalFile.path,
          targetPath,
          quality: 50, // You can tweak this
        );

        if (compressedFile != null) {
          return XFile(compressedFile.path);
        }
      }

      // If it's a document or compression failed
      return null;
    }

    return null;
  }

  Future updateProfileImage(int userId, XFile file) async {
    try {
      profileImageLoading = true;
      notifyListeners();

      dio.options.headers["Accept"] = "application/json";
      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";

      String fileName = file.name; // from XFile
      String filePath = file.path;

      FormData formData = FormData.fromMap({
        "user_id": userId,
        "image": await MultipartFile.fromFile(filePath, filename: fileName),
      });

      var response = await dio.post(ApiUrls.updateProfileImage, data: formData);

      print("Success Response: ${response.data["success"]}");
      if (response.data["success"]) {
        print("Profile Image Uploaded!");
        print(response);
        await prefViewModel.saveUserData(Userinfo.fromJson(response.data["data"]));
        profileImageLoading = false;
        notifyListeners();
      } else {
        profileImageLoading = false;
        notifyListeners();
        Helpers.showError(
          StackedService.navigatorKey!.currentState!.context,
          response.data["message"],
        );
      }
    } on DioException catch (e) {
      profileImageLoading = false;
      notifyListeners();
      Helpers.showError(
        StackedService.navigatorKey!.currentState!.context,
        e.response?.data["message"] ?? "Something went wrong",
      );
    }
  }

  Future<Map<String, dynamic>?> getTravelInfo({required String sourceLatLng, required String destinationLatLng,}) async {
    final url = 'https://maps.googleapis.com/maps/api/distancematrix/json';

    try {
      final response = await dio.get(url, queryParameters: {
        'origins': sourceLatLng,
        'destinations': destinationLatLng,
        'key': dotenv.env['DISTANCE_MATRIX_API_KEY'],
      });

      if (response.statusCode == 200) {
        final data = response.data;
        final element = data['rows'][0]['elements'][0];

        final distance = element['distance']['value'];
        final duration = element['duration']['value'];

        return {
          'distance': distance/1000,
          'duration': formatDurationInHHmm(duration),
        };
      } else {
        print('Request failed: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching travel info: $e');
    }

    return null;
  }

  String formatDurationInHHmm(int seconds) {
    final duration = Duration(seconds: seconds);
    final hours = duration.inHours.toString().padLeft(2, '0');
    final minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
    return '$hours:$minutes';
  }

  bool scheduledBookingLoading = false;
  bool isWalletLoading = false;
  dynamic walletAmount = 0;
  bool paymentTokenLoading = false;
  bool transactionsLoading = false;
  List<TransactionModel> myTransactions = [];

  Future bookScheduledIndustrial(sourceAddress, destAddress, sourceLat, sourceLng, destLat, destLng, vehicleId, date, time, materialName, materialDesc, weight, materialTypeId, List<dynamic> files) async {
    try {
      scheduledBookingLoading = true;
      notifyListeners();

      List<MultipartFile> documentFiles = [];

      var travelInfo = await getTravelInfo(
        sourceLatLng: "$sourceLat,$sourceLng",
        destinationLatLng: "$destLat,$destLng",
      );

      if(files.isNotEmpty){
        for (File file in files) {
          if (await file.exists()) {
            documentFiles.add(await MultipartFile.fromFile(
              file.path,
              filename: file.path.split('/').last,
            ));
            debugPrint('Added file: ${file.path}');
          } else {
            debugPrint("File does not exist: ${file.path}");
          }
        }
      }

      FormData formData = FormData.fromMap({
        "booking_type": 2,
        "user_id": prefViewModel.userDetail?.userId,
        "source_address": sourceAddress,
        "dest_address": destAddress,
        "fcm_id": null,
        "source_lat": sourceLat,
        "source_long": sourceLng,
        "dest_lat": destLat,
        "dest_long": destLng,
        "vehicle_typeid": vehicleId,
        "total_kms": double.parse(travelInfo!['distance'].toStringAsFixed(1)),
        "payment_method": "cash",
        "material_name": materialName,
        "material_desc": materialDesc,
        "weight": weight,
        "material_type": materialTypeId,
        "estimate_time": travelInfo!['duration'],
        "promo_code": "",
        "gender": "male",
        "schedule": true,
        "datetime[0][journey_date]": date,
        "datetime[0][journey_time]": time,
      });

      if(documentFiles.isNotEmpty){
        for (var file in documentFiles) {
          formData.files.add(MapEntry("images[]", file));
        }
      }

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";
      var response = await dio.post(ApiUrls.bookScheduled, data: formData);
      print(response.data["success"]);
      if (response.data["success"] == 1) {

        final bookingIdList = response.data['data']['booking_id'];

        int? bookingId;
        if (bookingIdList is List && bookingIdList.isNotEmpty) {
          bookingId = bookingIdList.first;
        }

        await FirebaseFirestore.instance.collection(Constants.bookingsCollection).doc(bookingId.toString()).set({
          'bookingId': bookingId.toString(),
          'userId': prefViewModel.userDetail!.userId,
          'driverId': "",
          'status': "request",
          'createdAt': FieldValue.serverTimestamp(),
          'latitude': 0,
          'longitude': 0,
        });

        scheduledBookingLoading = false;
        notifyListeners();
        navigationService.navigateBack();
        Helpers.showSuccess(
            StackedService.navigatorKey!.currentState!.context,
            "Scheduled Trip Requested",
            "Your scheduled trip has been requested. Stay tuned — you’ll receive notifications with updates and further instructions.");

      } else {
        scheduledBookingLoading = false;
        notifyListeners();
        Helpers.showError(
            StackedService.navigatorKey!.currentState!.context,
            response.data["message"]);
      }
    } on DioException catch (e) {
      print(e.response!.data["message"]);
      scheduledBookingLoading = false;
      notifyListeners();
      Helpers.showError(
        StackedService.navigatorKey!.currentState!.context,
        e.response!.data["message"].toString());
      return e.response;
    }
  }

  Future<List<XFile>> getMaterialImages() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['png', 'jpg', 'jpeg'],
      allowMultiple: true,
      allowCompression: true,
      compressionQuality: 80,
    );

    if (result != null) {
      List<XFile> finalFiles = [];

      for (XFile originalFile in result.xFiles) {
        int sizeInBytes = await originalFile.length();
        double sizeInMB = sizeInBytes / (1024 * 1024);

        if (sizeInMB <= 2) {
          finalFiles.add(originalFile);
          continue;
        }

        String ext = originalFile.path.split('.').last.toLowerCase();
        if (['jpg', 'jpeg', 'png'].contains(ext)) {
          final dir = await getTemporaryDirectory();
          String targetPath = '${dir.path}/compressed_${DateTime.now().millisecondsSinceEpoch}_${originalFile.name}';

          final compressedFile = await FlutterImageCompress.compressAndGetFile(
            originalFile.path,
            targetPath,
            quality: 50,
          );

          if (compressedFile != null) {
            finalFiles.add(XFile(compressedFile.path));
          } else {
            // fallback to original if compression fails
            finalFiles.add(originalFile);
          }
        } else {
          // for docs > 2MB, skip or add as-is depending on your policy
          finalFiles.add(originalFile);
        }
      }

      return finalFiles;
    }

    return [];
  }

  Map<String, dynamic> getFileIcon(String filePath) {
    String extension = filePath.split('.').last.toLowerCase();
    Color iconColor;

    IconData icon;

    switch (extension) {
      case 'pdf':
        icon = Icons.picture_as_pdf; // Icon for PDFs
        iconColor = Colors.red; // Color for PDFs
        break;
      case 'doc':
      case 'docx':
        icon = Icons.article; // Icon for Word documents
        iconColor = Colors.blue; // Color for Word documents
        break;
      case 'png':
      case 'jpg':
      case 'jpeg':
        icon = Icons.image; // Icon for Images
        iconColor = ColorUtils.blueText; // Color for Images
        break;
      default:
        icon = Icons.insert_drive_file; // Default file icon
        iconColor = Colors.grey; // Default color for unknown files
    }

    return {
      'icon': icon,
      'color': iconColor
    }; // Return both icon and color in a Map
  }

  String shortenFileName(String fileName) {
    final dotIndex = fileName.lastIndexOf('.');
    if (dotIndex == -1) return fileName;

    final name = fileName.substring(0, dotIndex);
    final extension = fileName.substring(dotIndex);

    final last11 = name.length > 10 ? name.substring(name.length - 10) : name;
    return '$last11$extension';
  }

  WalletModel? myWallet;

  Future getWalletBalance() async {
    try {
      isWalletLoading = true;
      notifyListeners();

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      await dio.get(ApiUrls.getWalletBalance).then((value) async{
        if(value.data["success"]){
          print("Success");
          print("Wallet Amount: ${value.data["data"]["balanced_amount"]}");

          walletAmount = value.data["data"]["balanced_amount"];
          myWallet = WalletModel.fromJson(value.data["data"]);

          isWalletLoading = false;
          notifyListeners();
        }
        else{
          print("Failed");
          isWalletLoading = false;
          notifyListeners();
          //showErrorMessage(value.data["message"]);
        }
      }).onError((error, stackTrace) {
        print(error.toString());
        isWalletLoading = false;
        notifyListeners();
        //showErrorMessage(error.toString());
      });

    } on DioException catch (e) {
      isWalletLoading = false;
      notifyListeners();
      //showErrorMessage(e.response!.statusMessage.toString());
      return e.response;
    }
  }

  Future generatePaymentToken(int amount) async {
    try {
      paymentTokenLoading = true;
      notifyListeners();

      int totalAmount = amount * 1000;
      print("Amount: $totalAmount");

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";
      var response = await dio.post(ApiUrls.generatePaymentToken, data: FormData.fromMap({
        "user_id": prefViewModel.userDetail!.userId,
        "amount": totalAmount,
      }));

      if (response.data["success"]) {
        print("Token: ${response.data["data"]}");
        paymentTokenLoading = false;
        notifyListeners();
        navigationService.navigateTo(to: PaymentWebView(token: response.data["data"], amount: totalAmount, type: "topup"));
      } else {
        paymentTokenLoading = false;
        notifyListeners();
        Helpers.showError(
          StackedService.navigatorKey!.currentState!.context,
          response.data["message"],
        );
      }
    }  on DioException catch (e) {
      print(e.error.toString());
      paymentTokenLoading = false;
      notifyListeners();
      // Helpers.showError(
      //     StackedService.navigatorKey!.currentState!.context,
      //     e.response!.data["message"]);
    }
  }

  Future generateBookingPaymentToken(int amount, bookingId) async {
    try {
      paymentTokenLoading = true;
      notifyListeners();

      // int totalAmount = amount * 1000;
      print("Amount: $amount");

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";
      var response = await dio.post(ApiUrls.generatePaymentToken, data: FormData.fromMap({
        "user_id": prefViewModel.userDetail!.userId,
        "booking_id": bookingId,
        "amount": amount,
      }));

      if (response.data["success"]) {
        print("Token: ${response.data["data"]}");
        paymentTokenLoading = false;
        notifyListeners();
        navigationService.navigateTo(to: PaymentWebView(token: response.data["data"], amount: amount, type: "booking"));
      } else {
        paymentTokenLoading = false;
        notifyListeners();
        Helpers.showError(
          StackedService.navigatorKey!.currentState!.context,
          response.data["message"],
        );
      }
    }  on DioException catch (e) {
      print(e.response.toString());
      paymentTokenLoading = false;
      notifyListeners();
      // Helpers.showError(
      //     StackedService.navigatorKey!.currentState!.context,
      //     e.response!.data["message"]);
    }
  }

  Future getMyTransactions() async {
    try {
      myTransactions.clear();
      filteredTransactions.clear();
      transactionsLoading = true;
      notifyListeners();

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";
      var response = await dio.get(ApiUrls.getMyTransactions, queryParameters: {"status" : 2});

      if (response.statusCode == 200) {

        myTransactions = (response.data["data"]["transactions"] as List).map((element) => TransactionModel.fromJson(element)).toList();
        filteredTransactions.addAll(myTransactions);
        transactionsLoading = false;
        notifyListeners();

      } else {
        print("Data format incorrect or empty list: ${response.data["data"]}");
        transactionsLoading = false;
        notifyListeners();
      }
    }   on DioException catch (e) {
      print(e.error.toString());
      transactionsLoading = false;
      notifyListeners();
      // Helpers.showError(
      //     StackedService.navigatorKey!.currentState!.context,
      //     e.response!.data["message"]);
    }
  }

  String formatDateTime(String isoString) {
    DateTime dateTime = DateTime.parse(isoString).toLocal(); // Convert to local time
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(dateTime);
  }

  Future payWithWallet(amount, bookingId) async {
    try {
      paymentTokenLoading = true;
      notifyListeners();

      // int totalAmount = amount * 1000;
      print("Amount: $amount");

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";
      var response = await dio.post(ApiUrls.payWithWallet, data: FormData.fromMap({
        "booking_id": bookingId,
        "amount": amount,
      }));

      if (response.data["success"]) {
        print("Token: ${response.data["data"]}");
        paymentTokenLoading = false;
        notifyListeners();
        Helpers.showSuccess(
          StackedService.navigatorKey!.currentState!.context,
          "Payment Successful!",
          "You've paid ${amount} LYD for this booking",
        );
        getTaxiBookings();
        getIndustrialBookings();
      } else {
        paymentTokenLoading = false;
        notifyListeners();
        Helpers.showError(
          StackedService.navigatorKey!.currentState!.context,
          response.data["message"],
        );
      }
    }  on DioException catch (e) {
      print(e.toString());
      paymentTokenLoading = false;
      notifyListeners();
      Helpers.showError(
          StackedService.navigatorKey!.currentState!.context,
          e.response!.data["message"]);
    }
  }

  DateTime? fromDate;
  DateTime? toDate;

  Future<void> selectDateRange(BuildContext context) async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now().subtract(Duration(days: 365)),
      lastDate: DateTime.now(),
      initialDateRange: DateTimeRange(
        start: DateTime.now().subtract(Duration(days: 7)),
        end: DateTime.now(),
      ),
    );

    if (picked != null) {
      fromDate = picked.start;
      toDate = picked.end;

      // Now call your filter function
      // filterTripsByStatusAndDate("Completed", fromDate, toDate);
    }
    notifyListeners();
  }

  List<TransactionModel> filteredTransactions = [];
  String selectedStatus = "";

  Map<String, String> statusMap = {
    "Completed" : "complete",
    "Scheduled" : "ongoing",
    "Cancelled" : "cancel",
  };

  String selectedTransactionStatus = "";
  Map<String, String> transactionsStatusMap = {
    "Top Up" : "topup",
    "Booking | Wallet" : "booking_deduction",
    "Booking | Card" : "",
  };

  void filterTransactionsByStatusAndDate(String statusCode, DateTime? fromDate, DateTime? toDate) {
    filteredTransactions = myTransactions.where((transaction) {
      final rideStatus = transaction.type;
      final createdAtStr = transaction.createdAt;

      if (createdAtStr == null) return false;

      final createdAt = DateTime.tryParse(createdAtStr);
      if (createdAt == null) return false;

      final statusMatches = (statusCode == "Clear") || (rideStatus == statusCode);
      final dateMatches = (fromDate == null || !createdAt.isBefore(fromDate)) &&
          (toDate == null || !createdAt.isAfter(toDate));

      return statusMatches && dateMatches;
    }).toList();

    notifyListeners();
  }

  //////Sprint-5

  List<String> towingIssues = ["Engine failure", "Flat tire", "Dead battery", "Overheating", "Brake failure"];
  List<String> reasons = ["Driver is too far", "Driver is taking too long", "Can’t reach the driver", "Wrong pickup location", "I want to change payment method", "Other"];
  bool promotionLoading = false;
  BannerModel? promotion;
  bool nearbyServicesLoading = false;
  List<GarageModel> nearbyServices = [];
  bool tripsLoading = false;
  bool tripLoading = false;
  List<TripListModel> myTrips = [];
  bool bodyTypesLoading = false;
  List<BodyTypeModel> bodyTypes = [];

  Map<String, String> bookingStatusMap = {
    "complete" : "Completed",
    "ongoing" : "Ongoing",
    "cancel" : "Canceled",
    "arrived" : "Arrived",
    "start" : "Started",
  };

  Map<String, String> towingStatusMap = {
    "complete" : "Completed",
    "ongoing" : "Ongoing",
    "cancel" : "Canceled",
    "arrived" : "Arrived",
    "start" : "Started",
    "hooked" : "Hooked",
  };

  Future getPromotions() async {
    try {
      promotionLoading = true;
      notifyListeners();

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";
      var response = await dio.get(ApiUrls.getPromotions);

      if (response.statusCode == 200) {

        promotion = (response.data["data"] as List).map((element) => BannerModel.fromJson(element)).toList().first;
        filteredTransactions.addAll(myTransactions);
        promotionLoading = false;
        notifyListeners();

      } else {
        print("Data format incorrect or empty list: ${response.data["data"]}");
        promotionLoading = false;
        notifyListeners();
      }
    } on DioException catch (e) {
      print(e.error.toString());
      promotionLoading = false;
      notifyListeners();
      // Helpers.showError(
      //     StackedService.navigatorKey!.currentState!.context,
      //     e.response!.data["message"]);
    }
  }

  Future getNearbyServices() async {
    try {
      nearbyServicesLoading = true;
      notifyListeners();

      nearbyServices.clear();

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";
      var response = await dio.get(ApiUrls.getNearbyServices);

      if (response.statusCode == 200) {

        nearbyServices = (response.data["data"] as List).map((element) => GarageModel.fromJson(element)).toList();
        nearbyServicesLoading = false;
        notifyListeners();

      } else {
        print("Data format incorrect or empty list: ${response.data["data"]}");
        nearbyServicesLoading = false;
        notifyListeners();
      }
    }   on DioException catch (e) {
      print(e.error.toString());
      nearbyServicesLoading = false;
      notifyListeners();
      // Helpers.showError(
      //     StackedService.navigatorKey!.currentState!.context,
      //     e.response!.data["message"]);
    }
  }

  TripListModel? tripModel;
  int currentPage = 1;
  bool isPaginating = false;
  bool hasMoreData = true;
  ScrollController scrollController = ScrollController();

  Future getMyTrips({bool loadMore = false}) async {
    if (loadMore) {
      if (isPaginating || !hasMoreData) return;
      isPaginating = true;
      notifyListeners();
      currentPage++;
    } else {
      tripsLoading = true;
      currentPage = 1;
      tripModel = TripListModel(data: []);
      notifyListeners();
    }

    try {
      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";

      var response = await dio.get(
        ApiUrls.getMyTrips,
        queryParameters: {
          "per_page": 10,
          "page": currentPage,
          "orderby": "desc",
        },
      );

      if (response.data["success"]) {
        final fetched = TripListModel.fromJson(response.data);

        if (loadMore) {
          tripModel!.data!.addAll(fetched.data ?? []);
        } else {
          tripModel = fetched;
        }

        // Handle pagination flags
        final pagination = fetched.pagination;
        hasMoreData = (pagination?.currentPage ?? 1) < (pagination?.lastPage ?? 1);
      } else {
        // API failure response
        hasMoreData = false;
      }
    } on DioException catch (e) {
      print("Dio Error: ${e.response?.statusMessage}");
      hasMoreData = false;
    }

    tripsLoading = false;
    isPaginating = false;
    notifyListeners();
  }

  Future<TripDetailModel?> getTripById(int tripId) async {
    try {
      tripLoading = true;
      notifyListeners();

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";

      var response = await dio.get("${ApiUrls.getTripById}/$tripId");

      if (response.data["success"]) {
        TripDetailModel trip = TripDetailModel.fromJson(response.data["data"]);
        tripLoading = false;
        notifyListeners();
        return trip;
      } else {
        tripLoading = false;
        notifyListeners();
        print("Trip fetch failed: ${response.data["message"]}");
        return null;
      }
    } on DioException catch (e) {
      tripLoading = false;
      notifyListeners();
      print("Error fetching trip by ID: ${e.response?.statusMessage}");
      return null;
    }
  }

  bool myContactsLoading = false;
  bool myAddressesLoading = false;
  List<MyContactModel> myContacts = [];
  List<MyAddressModel> myAddresses = [];
  bool currentTripLoading = false;

  Future getMyContacts() async {
    try {
      myContactsLoading = true;
      notifyListeners();

      myContacts.clear();

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";
      var response = await dio.get(ApiUrls.getMyContacts);

      if (response.statusCode == 200) {

        myContacts = (response.data["data"] as List).map((element) => MyContactModel.fromJson(element)).toList();
        myContactsLoading = false;
        notifyListeners();

      } else {
        print("Data format incorrect or empty list: ${response.data["data"]}");
        myContactsLoading = false;
        notifyListeners();
      }
    }   on DioException catch (e) {
      print(e.error.toString());
      myContactsLoading = false;
      notifyListeners();
      // Helpers.showError(
      //     StackedService.navigatorKey!.currentState!.context,
      //     e.response!.data["message"]);
    }
  }

  Future getMyAddresses() async {
    try {
      myAddressesLoading = true;
      notifyListeners();

      myAddresses.clear();

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";
      var response = await dio.get(ApiUrls.getMyAddresses);

      if (response.statusCode == 200) {

        myAddresses = (response.data["data"] as List).map((element) => MyAddressModel.fromJson(element)).toList();
        myAddressesLoading = false;
        notifyListeners();

      } else {
        print("Data format incorrect or empty list: ${response.data["data"]}");
        myAddressesLoading = false;
        notifyListeners();
      }
    }   on DioException catch (e) {
      print(e.error.toString());
      myAddressesLoading = false;
      notifyListeners();
      // Helpers.showError(
      //     StackedService.navigatorKey!.currentState!.context,
      //     e.response!.data["message"]);
    }
  }

  bool newUserLoading = false;

  Future<MyContactModel?> addNewUser(context, name, phone, code) async {
    try {
      newUserLoading = true;
      notifyListeners();

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";

      var response = await dio.post(ApiUrls.addNewUser, data: FormData.fromMap({
        "name": name,
        "phone_number": phone,
        "phone_code": code,
        "is_active": 1,
      }));

      if (response.data["success"]) {
        newUserLoading = false;
        notifyListeners();
        Helpers.showSuccess(context, "Success!", "User added successfully.");

        MyContactModel newUser = MyContactModel.fromJson(response.data["data"]);

        getMyContacts();

        return newUser;
      } else {
        newUserLoading = false;
        notifyListeners();
        Helpers.showError(context, response.data["message"],);
        return null;
      }
    }  on DioException catch (e) {
      newUserLoading = false;
      notifyListeners();
      Helpers.showError(context, e.response!.data["message"]);
      return null;
    }
  }

  TripDetailModel? myBooking;
  
  Future getMyCurrentTrip() async {
    try {
      currentTripLoading = true;
      notifyListeners();

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";

      var response = await dio.get(ApiUrls.getMyCurrentTrip);

      if (response.data["success"]) {

        if(response.data["data"] != null){
          myBooking = TripDetailModel.fromJson(response.data["data"]);

          if(myBooking != null){
            if(myBooking!.booking!.type == "industrial"){
              switch(myBooking!.booking!.status){
                case "ongoing":{
                  navigationService.navigateTo(to: LoadTransportDriverOnTheWay(myBooking: myBooking!));
                  break;
                }
                case "arrived":{
                  navigationService.navigateTo(to: LoadTransportDriverArrived(myBooking: myBooking!));
                  break;
                }
                case "loading_proccess":{
                  navigationService.navigateTo(to: LoadTransportDriverLoading(myBooking: myBooking!));
                  break;
                }
                case "start":{
                  navigationService.navigateTo(to: LoadTransportDriverHeadingDropoff(myBooking: myBooking!));
                  break;
                }
                case "unloading_proccess":{
                  navigationService.navigateTo(to: LoadTransportDriverUnloading(myBooking: myBooking!));
                  break;
                }
                case "cancel":{
                  subscription?.cancel();
                  timer?.cancel();
                  navigationService.navigateToRemoveUntil(to: HomeScreen());
                  Helpers.showError(
                      StackedService.navigatorKey!.currentState!.context,
                      "Your booking has been cancelled by the driver. Please book your ride again.");
                  break;
                }
              }
            }
            else if(myBooking!.booking!.type == "taxi"){
              switch(myBooking!.booking!.status){
                case "ongoing":{
                  navigationService.navigateTo(to: DriverOnTheWayScreenNew(myBooking: myBooking!));
                  break;
                }
                case "arrived":{
                  navigationService.navigateTo(to: DriverArrivedScreenNew(myBooking: myBooking!));
                  break;
                }
                case "start":{
                  navigationService.navigateTo(to: OnTheWayScreenNew(myBooking: myBooking!));
                  break;
                }
                case "cancel":{
                  subscription?.cancel();
                  timer?.cancel();
                  navigationService.navigateToRemoveUntil(to: HomeScreen());
                  Helpers.showError(
                      StackedService.navigatorKey!.currentState!.context,
                      "Your booking has been cancelled by the driver. Please book your ride again.");
                  break;
                }
              }
            }
            else if(myBooking!.booking!.type == "towing"){
              switch(myBooking!.booking!.status){
                case "ongoing":{
                  navigationService.navigateTo(to: TowingDriverOnTheWay(myBooking: myBooking!));
                  break;
                }
                case "arrived":{
                  navigationService.navigateTo(to: TowingDriverArrived(myBooking: myBooking!));
                  break;
                }
                case "hooked":{
                  navigationService.navigateTo(to: TowingDriverHooked(myBooking: myBooking!));
                  break;
                }
                case "start":{
                  navigationService.navigateTo(to: TowingDriverHeadingDropoff(myBooking: myBooking!));
                  break;
                }
                case "cancel":{
                  subscription?.cancel();
                  timer?.cancel();
                  navigationService.navigateToRemoveUntil(to: HomeScreen());
                  Helpers.showError(
                      StackedService.navigatorKey!.currentState!.context,
                      "Your booking has been cancelled by the driver. Please book your ride again.");
                  break;
                }
              }
            }
          }
        }

        currentTripLoading = false;
        notifyListeners();
      } else {
        currentTripLoading = false;
        notifyListeners();
        print("Trip fetch failed: ${response.data["message"]}");
        return null;
      }
    } on DioException catch (e) {
      currentTripLoading = false;
      notifyListeners();
      print("Error fetching trip by ID: ${e.response?.statusMessage}");
      return null;
    }
  }

  Future getBodyTypes() async {
    try {
      bodyTypesLoading = true;
      notifyListeners();

      bodyTypes.clear();

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";
      var response = await dio.get(ApiUrls.getBodyTypes);

      if (response.statusCode == 200) {

        bodyTypes = (response.data["data"] as List).map((element) => BodyTypeModel.fromJson(element)).toList();
        bodyTypesLoading = false;
        notifyListeners();

      } else {
        print("Data format incorrect or empty list: ${response.data["data"]}");
        bodyTypesLoading = false;
        notifyListeners();
      }
    } on DioException catch (e) {
      print(e.error.toString());
      bodyTypesLoading = false;
      notifyListeners();
      // Helpers.showError(
      //     StackedService.navigatorKey!.currentState!.context,
      //     e.response!.data["message"]);
    }
  }

  bool towingLoading = false;

  void validateTowingBooking(context, selectedVehicle, finalFare, selectedVoucher, selectedGender, paymentMethod, regNum, passengers, issue, garageId, bodyTypeId, bool isSchedule, date, time) {
    if (pickupLocation == null ) {
      Helpers.showError(context, "Pickup is required");
      return;
    }

    if (dropOffLocation == null) {
      Helpers.showError(context, "Drop-off is required");
      return;
    }

    if (selectedVehicle == null) {
      Helpers.showError(context, "Vehicle is required");
      return;
    }

    if (selectedGender.toString().isEmpty) {
      Helpers.showError(context, "Gender is required");
      return;
    }

    if (paymentMethod.toString().isEmpty) {
      Helpers.showError(context, "Payment method is required");
      return;
    }

    if(isSchedule){
      scheduleTowing(
        pickupAddress ?? "",
        dropOffAddress ?? "",
        pickupLocation!.latitude,
        pickupLocation!.longitude,
        dropOffLocation!.latitude,
        dropOffLocation!.longitude,
        selectedVehicleId!,
        selectedVoucher,
        paymentMethod,
        regNum,
        passengers,
        issue,
        garageId,
        bodyTypeId,
        date,
        time
      );
    }
    else{
      navigationService.navigateToPushReplacement(to: FindingTowingDriver(
        sourceAddress: pickupAddress ?? "",
        destAddress: dropOffAddress ?? "",
        sourceLat: pickupLocation!.latitude,
        sourceLng: pickupLocation!.longitude,
        destLat: dropOffLocation!.latitude,
        destLng: dropOffLocation!.longitude,
        vehicleId: selectedVehicleId!,
        selectedVehicle: selectedVehicle,
        totalFare: finalFare,
        selectedVoucher: selectedVoucher,
        gender: selectedGender,
        paymentMethod: paymentMethod,
        regNum: regNum,
        passengers: passengers,
        issue: issue,
        garageId: garageId,
        bodyTypeId: bodyTypeId,
      ));
    }

  }

  Future<int> bookTowing(sourceAddress, destAddress, sourceLat, sourceLng, destLat, destLng, vehicleId, selectedVoucher, gender, paymentMethod, regNum, passengers, issue, garageId, bodyTypeId) async {
    try {
      double distanceInKm = calculateDistance(
        sourceLat,
        sourceLng,
        destLat,
        destLng,
      );

      print("Distance: $distanceInKm km");

      towingLoading = true;
      notifyListeners();

      Map<String, dynamic> requestData = {
        "booking_type": 3,
        "user_id": prefViewModel.userDetail?.userId,
        "source_address": sourceAddress,
        "dest_address": destAddress,
        "source_lat": sourceLat,
        "source_long": sourceLng,
        "dest_lat": destLat,
        "dest_long": destLng,
        "vehicle_typeid": vehicleId,
        "total_kms": distanceInKm,
        "gender": gender,
        "payment_method": paymentMethod.toString().toLowerCase(),
        "registration_number": regNum,
        "number_of_passenger": passengers,
        "issue": issue,
        "garage_id": garageId,
        "vehicle_body_type": bodyTypeId,
      };

      if (selectedVoucher != null) {
        requestData["promo_code"] = selectedVoucher.code;
      }

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers['Accept'] = "application/json";
      var response = await dio.post(ApiUrls.book_now_industrial,
          data: FormData.fromMap(requestData));

      if (response.statusCode == 200) {
        int bookingId = response.data["data"]["booking_id"];

        await FirebaseFirestore.instance.collection(Constants.bookingsCollection).doc(bookingId.toString()).set({
          'bookingId': bookingId.toString(),
          'userId': prefViewModel.userDetail?.userId,
          'driverId': "",
          'status': "request",
          'createdAt': FieldValue.serverTimestamp(),
          'latitude': 0,
          'longitude': 0,
        });

        towingLoading = false;
        notifyListeners();
        listenForTowingRideAccept(bookingId.toString(), selectedVoucher);

        return bookingId;

      } else {
        towingLoading = false;
        notifyListeners();
        get_route.navigator!.pop();
        Helpers.showErrorToast(StackedService.navigatorKey!.currentState!.context, response.data["message"], "en");
        return 0;
      }
    } catch (e) {
      towingLoading = false;
      notifyListeners();
      print(e.toString());
      return 0;
    }
  }

  Future scheduleTowing(sourceAddress, destAddress, sourceLat, sourceLng, destLat, destLng, vehicleId, selectedVoucher, paymentMethod, regNum, passengers, issue, garageId, bodyTypeId, date, time) async {
    try {
      double distanceInKm = calculateDistance(
        sourceLat,
        sourceLng,
        destLat,
        destLng,
      );

      print("Distance: $distanceInKm km");

      towingLoading = true;
      notifyListeners();

      Map<String, dynamic> requestData = {
        "booking_type": 3,
        "user_id": prefViewModel.userDetail?.userId,
        "source_address": sourceAddress,
        "dest_address": destAddress,
        "source_lat": sourceLat,
        "source_long": sourceLng,
        "dest_lat": destLat,
        "dest_long": destLng,
        "vehicle_typeid": vehicleId,
        "total_kms": distanceInKm,
        "gender": "male",
        "payment_method": paymentMethod.toString().toLowerCase(),
        "registration_number": regNum,
        "number_of_passenger": passengers,
        "issue": issue,
        "garage_id": garageId,
        "vehicle_body_type": bodyTypeId,
        "journey_date": date,
        "journey_time": time,
        "schedule": true,
      };

      if (selectedVoucher != null) {
        requestData["promo_code"] = selectedVoucher.code;
      }

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers['Accept'] = "application/json";
      var response = await dio.post(ApiUrls.book_now_industrial,
          data: FormData.fromMap(requestData));

      if (response.statusCode == 200) {
        final bookingIdList = response.data['data']['booking_id'];

        int? bookingId;
        if (bookingIdList is List && bookingIdList.isNotEmpty) {
          bookingId = bookingIdList.first;
        }

        await FirebaseFirestore.instance.collection(Constants.bookingsCollection).doc(bookingId.toString()).set({
          'bookingId': bookingId.toString(),
          'userId': prefViewModel.userDetail?.userId,
          'driverId': "",
          'status': "request",
          'createdAt': FieldValue.serverTimestamp(),
          'latitude': 0,
          'longitude': 0,
        });

        towingLoading = false;
        notifyListeners();
        navigationService.navigateToRemoveUntil(to: HomeScreen());
        Helpers.showSuccess(
            StackedService.navigatorKey!.currentState!.context,
            "Scheduled Trip Requested",
            "Your scheduled trip has been requested. Stay tuned — you’ll receive notifications with updates and further instructions.");

      } else {
        towingLoading = false;
        notifyListeners();
        navigationService.navigateBack();
        Helpers.showErrorToast(StackedService.navigatorKey!.currentState!.context, response.data["message"], "en");
      }
    } catch (e) {
      towingLoading = false;
      notifyListeners();
      print(e.toString());
      return 0;
    }
  }

  void listenForTowingRideAccept(String bookingId, VoucherModel? selectedVoucher) {

    print("listenForRideAccept");
    subscription = FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(bookingId)
        .snapshots()
        .listen((snapshot) async{
      if (snapshot.exists) {
        String status = snapshot.get("status");
        print("Booking Status: $status");

        // Stop listening if status changes to "completed" or any final state
        if (status == "ongoing") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          timer?.cancel();
          await getMyCurrentTrip();
        }
      }
    });

    // Stop after 3 minutes
    timer = Timer(Duration(minutes: 3), () async{
      print("3 minutes passed, stopping listener.");
      Map<String, dynamic> requestData = {
        "type": "C",
        "booking_id": bookingId,
        "reason": "No driver found",
        "subject": "No driver found",
      };
      await dio.post(ApiUrls.cancel_booking, data: FormData.fromMap(requestData));
      subscription?.cancel();
      timer?.cancel();
      Helpers.showErrorToast(
          StackedService.navigatorKey!.currentState!.context,
          AppLocalizations.of(StackedService.navigatorKey!.currentState!.context)!.we_are_unable_to_find_your_driver, L10n.all[prefViewModel.languageValue ?? 0]);
      navigationService.navigateToRemoveUntil(to: HomeScreen());

    });
  }

  void listenForTowingDriverArrive(TripDetailModel trip) {
    subscription = FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(trip.booking!.id.toString())
        .snapshots()
        .listen((snapshot) async{
      if (snapshot.exists) {
        String status = snapshot.get("status");
        print("Booking Status: $status");

        // Stop listening if status changes to "completed" or any final state
        if (status == "arrived") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          navigationService.navigateToPushReplacement(to: TowingDriverArrived(myBooking: trip));
        }
        if (status == "cancel") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          timer?.cancel();
          navigationService.navigateToRemoveUntil(to: HomeScreen());
          Helpers.showError(
              StackedService.navigatorKey!.currentState!.context,
              "Your booking has been cancelled by the driver. Please book your ride again.");
        }
      }
    });
  }

  void listenForTowingDriverHooked(TripDetailModel trip) {
    subscription = FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(trip.booking!.id.toString())
        .snapshots()
        .listen((snapshot) async{
      if (snapshot.exists) {
        String status = snapshot.get("status");
        print("Booking Status: $status");

        // Stop listening if status changes to "completed" or any final state
        if (status == "hooked") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          navigationService.navigateToPushReplacement(to: TowingDriverHooked(myBooking: trip));
        }
        if (status == "cancel") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          timer?.cancel();
          navigationService.navigateToRemoveUntil(to: HomeScreen());
          Helpers.showError(
              StackedService.navigatorKey!.currentState!.context,
              "Your booking has been cancelled by the driver. Please book your ride again.");
        }
      }
    });
  }

  void listenForTowingRideStart(TripDetailModel trip) {
    subscription = FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(trip.booking!.id.toString())
        .snapshots()
        .listen((snapshot) async{
      if (snapshot.exists) {
        String status = snapshot.get("status");
        print("Booking Status: $status");
        if (status == "start") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          navigationService.navigateToPushReplacement(to: TowingDriverHeadingDropoff(myBooking: trip));
        }
        if (status == "cancel") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          timer?.cancel();
          navigationService.navigateToRemoveUntil(to: HomeScreen());
          Helpers.showError(
              StackedService.navigatorKey!.currentState!.context,
              "Your booking has been cancelled by the driver. Please book your ride again.");
        }
      }
    });
  }

  void listenForTowingRideComplete(TripDetailModel trip) {
    subscription = FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(trip.booking!.id.toString())
        .snapshots()
        .listen((snapshot) async{
      if (snapshot.exists) {
        String status = snapshot.get("status");
        print("Booking Status: $status");
        if (status == "complete") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          navigationService.navigateToPushReplacement(to: TowingComplete(myBooking: trip));
        }
        if (status == "cancel") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          timer?.cancel();
          navigationService.navigateToRemoveUntil(to: HomeScreen());
          Helpers.showError(
              StackedService.navigatorKey!.currentState!.context,
              "Your booking has been cancelled by the driver. Please book your ride again.");
        }
      }
    });
  }

  Future rateDriver(driverId, bookingId, rating, review, paymentMethod, totalAmount) async {
    try {
      isRatingLoading = true;
      notifyListeners();

      Map<String, dynamic> requestData = {
        "booking_id": bookingId,
        "rating": rating,
        "review": review,
      };

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";
      var response = await dio.post(ApiUrls.give_driver_rating, data: FormData.fromMap(requestData));

      if(response.statusCode == 200){
        print("Success");
        print("Success");
        isRatingLoading = false;
        notifyListeners();

        switch(paymentMethod){
          case "cash":{
            navigationService.navigateToRemoveUntil(to: HomeScreen());
            Helpers.showSuccessToast(
                StackedService.navigatorKey!.currentState!.context,
                AppLocalizations.of(
                    StackedService.navigatorKey!.currentState!.context)!
                    .ride_completed_successfully);
            break;
          }
          case "card":{
            generateBookingPaymentToken((totalAmount!*1000).toInt(), bookingId);
            break;
          }
          case "wallet":{
            payWithWallet(totalAmount, bookingId);
            break;
          }
        }
      }
      else{
        print("Failed");
        isRatingLoading = false;
        notifyListeners();
        showErrorMessage(response.data["message"]);
      }
    } on DioException catch (e) {
      print(e.response.toString());
      print(e.error.toString());
      isRatingLoading = false;
      notifyListeners();
      // Helpers.showErrorToast(
      //     StackedService.navigatorKey!.currentState!.context,
      //     e.response!.data["error"],
      //     L10n.all[prefViewModel.languageValue ?? 0]);
    }
  }

  bool materialTypesLoading = false;
  List<MaterialTypeModel> materialTypes = [];

  Future getMaterialTypes() async {
    try {
      materialTypesLoading = true;
      notifyListeners();

      materialTypes.clear();

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers["Accept"] = "application/json";
      var response = await dio.get(ApiUrls.getMaterialTypes);

      if (response.statusCode == 200) {

        materialTypes = (response.data["data"] as List).map((element) => MaterialTypeModel.fromJson(element)).toList();
        materialTypesLoading = false;
        notifyListeners();

      } else {
        print("Data format incorrect or empty list: ${response.data["data"]}");
        materialTypesLoading = false;
        notifyListeners();
      }
    } on DioException catch (e) {
      print(e.error.toString());
      materialTypesLoading = false;
      notifyListeners();
      // Helpers.showError(
      //     StackedService.navigatorKey!.currentState!.context,
      //     e.response!.data["message"]);
    }
  }

  MaterialTypeModel selectedMaterialType = MaterialTypeModel();
  int selectedLoadTypeIndex = -1;
  TextEditingController itemCountController = TextEditingController();

  int selectedFloor = 0;
  String? selectedItemType;
  bool elevatorAvailable = false;
  bool needsDisassembly = false;
  bool needAssistance = false;

  List<String> itemTypes = ['Table', 'Chair', 'Sofa', 'Bed'];
  List<String> weightOptions = ['0–50kg', '50–100kg', '100–200kg', '200kg+'];

  int numberOfWorkers = 1;
  double pricePerWorker = 50;

  void selectLoadType(int index) {
    selectedLoadTypeIndex = index;
    selectedMaterialType = materialTypes[index];
    selectedItemType = null;
    notifyListeners();
  }

  void setFloor(int? floor) {
    if (floor != null) {
      selectedFloor = floor;
      notifyListeners();
    }
  }

  void setItemType(String? type) {
    selectedItemType = type;
    notifyListeners();
  }

  void setElevatorAvailable(bool? value) {
    elevatorAvailable = value ?? false;
    notifyListeners();
  }

  void setNeedsDisassembly(bool? value) {
    needsDisassembly = value ?? false;
    notifyListeners();
  }

  void setWeight(String? weight) {
    selectedWeight = weight!;
    notifyListeners();
  }

  void setNeedAssistance(bool? value) {
    needAssistance = value ?? false;
    notifyListeners();
  }

  void onNext() {
    // Validation 1: Load type selected
    if (selectedLoadTypeIndex == -1) {
      Helpers.showError(StackedService.navigatorKey!.currentContext!, "Please select a load type.");
      return;
    }

    // Validation 2: Number of items
    if (itemCountController.text.trim().isEmpty ||
        int.tryParse(itemCountController.text.trim()) == null ||
        int.parse(itemCountController.text.trim()) <= 0) {
      Helpers.showError(StackedService.navigatorKey!.currentContext!, "Please enter a valid number of items.");
      return;
    }

    // Validation 3: Pickup floor (only if floor pickup is required)
    if (selectedMaterialType.isFloorPickup == 1 && selectedFloor == 0) {
      Helpers.showError(StackedService.navigatorKey!.currentContext!, "Please select a pickup floor.");
      return;
    }

    // Validation 4: Main type of items
    if (selectedItemType == null) {
      Helpers.showError(StackedService.navigatorKey!.currentContext!, "Please select the main type of items.");
      return;
    }

    // Validation 5: Weight
    if (selectedWeight == null) {
      Helpers.showError(StackedService.navigatorKey!.currentContext!, "Please select a weight option.");
      return;
    }

    // Validation 6: Workers count if need assistance
    if (needAssistance && numberOfWorkers <= 0) {
      Helpers.showError(StackedService.navigatorKey!.currentContext!, "Please select at least 1 worker.");
      return;
    }

    // If all validations pass
    navigationService.navigateTo(to: BookLoadTransport());
  }

  void increaseWorkers() {
    numberOfWorkers++;
    notifyListeners();
  }

  void decreaseWorkers() {
    if (numberOfWorkers > 1) {
      numberOfWorkers--;
      notifyListeners();
    }
  }

  String calculatePrice() {
    return (numberOfWorkers * pricePerWorker).toStringAsFixed(0);
  }

  bool loadTransportLoading = false;

  void validateLoadTransportBooking(context, selectedVehicle, finalFare, selectedVoucher, paymentMethod, bool isSchedule, date, time) {
    if (pickupLocation == null ) {
      Helpers.showError(context, "Pickup is required");
      return;
    }

    if (dropOffLocation == null) {
      Helpers.showError(context, "Drop-off is required");
      return;
    }

    if (selectedVehicle == null) {
      Helpers.showError(context, "Vehicle is required");
      return;
    }

    if (paymentMethod.toString().isEmpty) {
      Helpers.showError(context, "Payment method is required");
      return;
    }

    if(isSchedule){
      scheduleLoadTransport(
          pickupAddress ?? "",
          dropOffAddress ?? "",
          pickupLocation!.latitude,
          pickupLocation!.longitude,
          dropOffLocation!.latitude,
          dropOffLocation!.longitude,
          selectedVehicleId!,
          selectedVoucher,
          paymentMethod,
          date,
          time
      );
    }
    else{
      navigationService.navigateToPushReplacement(to: FindingLoadTransportDriver(
          sourceAddress: pickupAddress ?? "",
          destAddress: dropOffAddress ?? "",
          sourceLat: pickupLocation!.latitude,
          sourceLng: pickupLocation!.longitude,
          destLat: dropOffLocation!.latitude,
          destLng: dropOffLocation!.longitude,
          vehicleId: selectedVehicleId!,
          selectedVehicle: selectedVehicle,
          totalFare: finalFare,
          selectedVoucher: selectedVoucher,
          paymentMethod: paymentMethod
      ));
    }

  }

  Future<int> bookLoadTransport(sourceAddress, destAddress, sourceLat, sourceLng, destLat, destLng, vehicleId, selectedVoucher, paymentMethod) async {
    try {
      double distanceInKm = calculateDistance(
        sourceLat,
        sourceLng,
        destLat,
        destLng,
      );

      loadTransportLoading = true;
      notifyListeners();

      Map<String, dynamic> requestData = {
        "booking_type": 2,
        "user_id": prefViewModel.userDetail?.userId,
        "source_address": pickupAddress,
        "dest_address": dropOffAddress,
        "source_lat": sourceLat,
        "source_long": sourceLng,
        "dest_lat": destLat,
        "dest_long": destLng,
        "vehicle_typeid": vehicleId,
        "total_kms": distanceInKm,
        "payment_method": paymentMethod.toString().toLowerCase(),
        "material_id": selectedMaterialType.id,
        "weight": selectedWeight,
        "number_of_items": itemCountController.text,
        "pickup_floor": selectedFloor,
        "main_type_of_items": selectedItemType,
        "is_elevator": needAssistance ? 1 : 0,
        "items_disassembled": needsDisassembly ? 1 : 0,
        "number_of_worker": numberOfWorkers,
      };

      if (selectedVoucher != null) {
        requestData["promo_code"] = selectedVoucher.code;
      }

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers['Accept'] = "application/json";
      var response = await dio.post(ApiUrls.book_now_industrial,
          data: FormData.fromMap(requestData));

      if (response.statusCode == 200) {
        int bookingId = response.data["data"]["booking_id"];

        await FirebaseFirestore.instance.collection(Constants.bookingsCollection).doc(bookingId.toString()).set({
          'bookingId': bookingId.toString(),
          'userId': prefViewModel.userDetail?.userId,
          'driverId': "",
          'status': "request",
          'createdAt': FieldValue.serverTimestamp(),
          'latitude': 0,
          'longitude': 0,
        });

        loadTransportLoading = false;
        notifyListeners();
        listenForLoadRideAccept(bookingId.toString(), selectedVoucher);
        return bookingId;

      } else {
        loadTransportLoading = false;
        notifyListeners();
        navigationService.navigateBack();
        Helpers.showErrorToast(StackedService.navigatorKey!.currentState!.context, response.data["message"], "en");
        return 0;
      }
    } catch (e) {
      loadTransportLoading = false;
      notifyListeners();
      print(e.toString());
      return 0;
    }
  }

  Future scheduleLoadTransport(sourceAddress, destAddress, sourceLat, sourceLng, destLat, destLng, vehicleId, selectedVoucher, paymentMethod, date, time) async {
    try {
      double distanceInKm = calculateDistance(
        sourceLat,
        sourceLng,
        destLat,
        destLng,
      );

      loadTransportLoading = true;
      notifyListeners();

      Map<String, dynamic> requestData = {
        "booking_type": 2,
        "user_id": prefViewModel.userDetail?.userId,
        "source_address": pickupAddress,
        "dest_address": dropOffAddress,
        "source_lat": sourceLat,
        "source_long": sourceLng,
        "dest_lat": destLat,
        "dest_long": destLng,
        "vehicle_typeid": vehicleId,
        "total_kms": distanceInKm,
        "payment_method": paymentMethod.toString().toLowerCase(),
        "material_id": selectedMaterialType.id,
        "weight": selectedWeight,
        "number_of_items": itemCountController.text,
        "pickup_floor": selectedFloor,
        "main_type_of_items": selectedItemType,
        "is_elevator": needAssistance ? 1 : 0,
        "items_disassembled": needsDisassembly ? 1 : 0,
        "number_of_worker": numberOfWorkers,
        "journey_date": date,
        "journey_time": time,
        "schedule": true,
      };

      if (selectedVoucher != null) {
        requestData["promo_code"] = selectedVoucher.code;
      }

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers['Accept'] = "application/json";
      var response = await dio.post(ApiUrls.book_now_industrial,
          data: FormData.fromMap(requestData));

      if (response.statusCode == 200) {
        final bookingIdList = response.data['data']['booking_id'];

        int? bookingId;
        if (bookingIdList is List && bookingIdList.isNotEmpty) {
          bookingId = bookingIdList.first;
        }

        await FirebaseFirestore.instance.collection(Constants.bookingsCollection).doc(bookingId.toString()).set({
          'bookingId': bookingId.toString(),
          'userId': prefViewModel.userDetail?.userId,
          'driverId': "",
          'status': "request",
          'createdAt': FieldValue.serverTimestamp(),
          'latitude': 0,
          'longitude': 0,
        });

        loadTransportLoading = false;
        notifyListeners();
        navigationService.navigateToRemoveUntil(to: HomeScreen());
        Helpers.showSuccess(
            StackedService.navigatorKey!.currentState!.context,
            "Scheduled Trip Requested",
            "Your scheduled trip has been requested. Stay tuned — you’ll receive notifications with updates and further instructions.");

      } else {
        loadTransportLoading = false;
        notifyListeners();
        navigationService.navigateBack();
        Helpers.showErrorToast(StackedService.navigatorKey!.currentState!.context, response.data["message"], "en");
      }
    } catch (e) {
      loadTransportLoading = false;
      notifyListeners();
      print(e.toString());
    }
  }

  void listenForLoadRideAccept(String bookingId, VoucherModel? selectedVoucher) {

    print("listenForRideAccept");
    subscription = FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(bookingId)
        .snapshots()
        .listen((snapshot) async{
      if (snapshot.exists) {
        String status = snapshot.get("status");
        print("Booking Status: $status");

        // Stop listening if status changes to "completed" or any final state
        if (status == "ongoing") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          timer?.cancel();
          await getMyCurrentTrip();
        }
      }
    });

    // Stop after 3 minutes
    timer = Timer(Duration(minutes: 3), () async{
      print("3 minutes passed, stopping listener.");
      Map<String, dynamic> requestData = {
        "type": "C",
        "booking_id": bookingId,
        "reason": "No driver found",
        "subject": "No driver found",
      };
      await dio.post(ApiUrls.cancel_booking, data: FormData.fromMap(requestData));
      subscription?.cancel();
      timer?.cancel();
      Helpers.showError(
          StackedService.navigatorKey!.currentState!.context,
          "We are unable to find a driver at this time. Please try again later");
      navigationService.navigateToRemoveUntil(to: HomeScreen());

    });
  }

  void listenForLoadDriverArrive(TripDetailModel trip) {
    subscription = FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(trip.booking!.id.toString())
        .snapshots()
        .listen((snapshot) async{
      if (snapshot.exists) {
        String status = snapshot.get("status");
        print("Booking Status: $status");

        // Stop listening if status changes to "completed" or any final state
        if (status == "arrived") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          navigationService.navigateToPushReplacement(to: LoadTransportDriverArrived(myBooking: trip));
        }
        if (status == "cancel") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          timer?.cancel();
          navigationService.navigateToRemoveUntil(to: HomeScreen());
          Helpers.showError(
              StackedService.navigatorKey!.currentState!.context,
              "Your booking has been cancelled by the driver. Please book your ride again.");
        }
      }
    });
  }

  void listenForLoadDriverLoading(TripDetailModel trip) {
    subscription = FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(trip.booking!.id.toString())
        .snapshots()
        .listen((snapshot) async{
      if (snapshot.exists) {
        String status = snapshot.get("status");
        print("Booking Status: $status");

        // Stop listening if status changes to "completed" or any final state
        if (status == "loading_proccess") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          navigationService.navigateToPushReplacement(to: LoadTransportDriverLoading(myBooking: trip));
        }
        if (status == "cancel") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          timer?.cancel();
          navigationService.navigateToRemoveUntil(to: HomeScreen());
          Helpers.showError(
              StackedService.navigatorKey!.currentState!.context,
              "Your booking has been cancelled by the driver. Please book your ride again.");
        }
      }
    });
  }

  void listenForLoadRideStart(TripDetailModel trip) {
    subscription = FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(trip.booking!.id.toString())
        .snapshots()
        .listen((snapshot) async{
      if (snapshot.exists) {
        String status = snapshot.get("status");
        print("Booking Status: $status");
        if (status == "start") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          navigationService.navigateToPushReplacement(to: LoadTransportDriverHeadingDropoff(myBooking: trip));
        }
        if (status == "cancel") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          timer?.cancel();
          navigationService.navigateToRemoveUntil(to: HomeScreen());
          Helpers.showError(
              StackedService.navigatorKey!.currentState!.context,
              "Your booking has been cancelled by the driver. Please book your ride again.");
        }
      }
    });
  }

  void listenForLoadDriverUnloading(TripDetailModel trip) {
    subscription = FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(trip.booking!.id.toString())
        .snapshots()
        .listen((snapshot) async{
      if (snapshot.exists) {
        String status = snapshot.get("status");
        print("Booking Status: $status");

        // Stop listening if status changes to "completed" or any final state
        if (status == "unloading") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          navigationService.navigateToPushReplacement(to: LoadTransportDriverUnloading(myBooking: trip));
        }
        if (status == "cancel") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          timer?.cancel();
          navigationService.navigateToRemoveUntil(to: HomeScreen());
          Helpers.showError(
              StackedService.navigatorKey!.currentState!.context,
              "Your booking has been cancelled by the driver. Please book your ride again.");
        }
      }
    });
  }

  void listenForLoadRideComplete(TripDetailModel trip) {
    subscription = FirebaseFirestore.instance
        .collection(Constants.bookingsCollection)
        .doc(trip.booking!.id.toString())
        .snapshots()
        .listen((snapshot) async{
      if (snapshot.exists) {
        String status = snapshot.get("status");
        print("Booking Status: $status");
        if (status == "complete") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          navigationService.navigateToPushReplacement(to: LoadTransportComplete(myBooking: trip));
        }
        if (status == "cancel") {
          print("Status changed, stopping listener.");
          subscription?.cancel();
          timer?.cancel();
          navigationService.navigateToRemoveUntil(to: HomeScreen());
          Helpers.showError(
              StackedService.navigatorKey!.currentState!.context,
              "Your booking has been cancelled by the driver. Please book your ride again.");
        }
      }
    });
  }

  bool scheduledBookingsLoading = false;
  TripListModel? myScheduledBookings;
  List<bool> showDetailsList = [];

  Future getScheduledBookings(String date, String status) async {
    try {
      scheduledBookingsLoading = true;
      notifyListeners();

      showDetailsList.clear();

      dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      dio.options.headers['Accept'] = "application/json";
      var response = await dio.get(ApiUrls.getScheduledBookings,
          queryParameters: {
            "start_date": date,
            "end_date": date,
          }
      );

      if (response.statusCode == 200) {

        myScheduledBookings = TripListModel.fromJson(response.data);
        // myScheduledBookings = (response.data["data"] as List).map((element) => TripDetailModel.fromJson(element)).toList();
        showDetailsList = List.generate(myScheduledBookings!.data!.length, (_) => false);
        scheduledBookingsLoading = false;
        notifyListeners();

      } else {
        print("Data format incorrect or empty list: ${response.data["data"]}");
        scheduledBookingsLoading = false;
        notifyListeners();
      }
    }
    on DioException catch (e) {
      scheduledBookingsLoading = false;
      notifyListeners();
      print("Error fetching trip by ID: ${e.response}");
      return null;
    }
  }

  String formatUtcTimeToLocalAmPm(String utcTime) {
    // Split the time string
    final parts = utcTime.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);

    // Build a UTC DateTime
    final utcDateTime = DateTime.utc(1970, 1, 1, hour, minute);

    // Convert to local time
    final localDateTime = utcDateTime.toLocal();

    // Format using locale
    final formatter = DateFormat.jm(); // or jm('ur_PK') or your app's locale

    return formatter.format(localDateTime);
  }

  Set<Marker> markers = {};

  Future<BitmapDescriptor> _getCustomMarker() async {
    ByteData byteData = await rootBundle.load(ImageUtils.myMarker);
    Uint8List uint8List = byteData.buffer.asUint8List();
    return BitmapDescriptor.fromBytes(uint8List);
  }

  Future goToMyLocation() async {
    markers.clear();
    BitmapDescriptor customIcon = await _getCustomMarker();
    markers.add(
      Marker(
        markerId: MarkerId("marker"),
        position: initialPosition!,
        icon: customIcon,
      ),
    );
    notifyListeners();
    mapController!.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: initialPosition!,
          zoom: 14,
        ),
      ),
    );
  }

  Future<void> addMarker({
    required String id,
    required LatLng position,
    String? title,
    String? snippet,
    String? assetPath, // for custom marker icon
  }) async {
    ByteData byteData = await rootBundle.load(assetPath!);
    Uint8List uint8List = byteData.buffer.asUint8List();
    BitmapDescriptor icon = BitmapDescriptor.fromBytes(uint8List);

    markers.add(
      Marker(
        markerId: MarkerId(id),
        position: position,
        infoWindow: InfoWindow(
          title: title ?? '',
          snippet: snippet ?? '',
        ),
        icon: icon,
      ),
    );
    notifyListeners();
    mapController!.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: position,
          zoom: 14,
        ),
      ),
    );
  }

  void clearMarkers() {
    markers.clear();
    polyLines.clear();
    notifyListeners();
  }

}
