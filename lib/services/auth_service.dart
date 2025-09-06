
import 'package:dio/dio.dart';
import 'package:moeen_user/services/prefrence_viewModel.dart';

import '../app/locator.dart';
import '../utils/api_url.dart';
import 'dio_service.dart';

class AuthService {

  DioService dioService = locator<DioService>();

  PrefrencesViewModel prefViewModel = locator<PrefrencesViewModel>();

  Future loginPost(Map<String, dynamic> loginData) async {
    try {
      var response = await dioService.dio
          .post(ApiUrls.login_api, data: FormData.fromMap(loginData));
      if (response.data["success"] == 1) {
        print(response.data["data"]["userinfo"]);
        //await prefViewModel.saveUserData(Userinfo.fromJson(response.data["data"]["userinfo"]));
        dioService.updateOptions();
      }
      return response;
    } on DioException catch (e) {
      return e.response;
    }
  }

  Future forgotPassPost(Map<String, dynamic> forgotData) async {
    try {
      var response = await dioService.dio.post(
        ApiUrls.forgot_pass,
        data: FormData.fromMap(forgotData),
      );
      return response;
    } on DioException catch (e) {
      return e.response;
    }
  }

  Future changePasswordPost(Map<String, dynamic> changePasswordData) async {
    try {
      dioService.dio.options.headers['Authorization'] =
          "Bearer ${prefViewModel.userDetail?.apiToken}";
      var response = await dioService.dio.post(ApiUrls.change_Pass,
          data: FormData.fromMap(changePasswordData));
      return response;
    } on DioException catch (e) {
      return e.response;
    }
  }

  Future editProfilePost(Map<String, dynamic> editProfileData) async {
    try {
      dioService.dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
      var response = await dioService.dio
          .post(ApiUrls.edit_Profile, data: FormData.fromMap(editProfileData));

      return response;
    } on DioException catch (e) {
      return e.response;
    }
  }

  Future verifyEmailPost(Map<String, dynamic> resetPasswordData) async {
    try {
      var response = await dioService.dio.post(ApiUrls.verify_email,
          data: FormData.fromMap(resetPasswordData));
      return response;
    } on DioException catch (e) {
      return e.response;
    }
  }

  Future fcmtoken(Map<String, dynamic> notification) async {
    try {
      // Set the required headers
      dioService.dio.options.headers = {'Authorization': "Bearer ${prefViewModel.userDetail?.apiToken}"};

      // Make the POST request
      var response = await dioService.dio.post(
        ApiUrls.notification,
        data: notification,
      );

      return response;
    } on DioException catch (e) {
      return e.response;
    }
  }

  Future rideHistory(String type) async {
  try {
    dioService.dio.options.headers['Authorization'] = "Bearer ${prefViewModel.userDetail?.apiToken}";
    var response = await dioService.dio.get(
      ApiUrls.rideHistory,
      queryParameters: {
        "type": type,
      },
    );

    return response;
  } on DioException catch (e) {
    print("Error: ${e.response?.data ?? e.message}");
    return e.response;
  } catch (e) {
    print("Unexpected Error: ${e.toString()}");
    return null;
  }
}

}
