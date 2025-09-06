// ignore_for_file: file_names, avoid_print

import 'dart:async';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

import '../models/my_auth_model.dart';

class PrefrencesViewModel extends BaseViewModel {
  Userinfo? userDetail;
  String? checkLogin;
  SharedPreferences? share;
  MyAuth? myAuth;
  int? languageValue;

  Future saveUserData(Userinfo userData) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    Map<String, dynamic> userDataToJson = userData.toJson();
    String result = jsonEncode(userDataToJson);
    sharedPreferences.setString("userData", result);
    userDetail = userData;
    notifyListeners();
  }

  Future setLocalLanguage() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    if (sharedPreferences.getInt("language") != null) {
      languageValue = sharedPreferences.getInt("language") ?? 0;
      print(languageValue);
    }
  }

  Future getUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    if (sharedPreferences.get("userData") != null) {
      userDetail = Userinfo.fromJson(
          jsonDecode(sharedPreferences.getString("userData")!));
      print(userDetail?.apiToken);
      notifyListeners();
    }
  }

  Future removeUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    //sharedPreferences.clear();
    await sharedPreferences.remove("data");
    await sharedPreferences.remove("userData");
    await sharedPreferences.remove("authData");
    //sharedPreferences.remove("data");
    userDetail = null;
    myAuth = null;

    notifyListeners();
  }

  void removeUserInfo() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    userDetail = null;
    await sharedPreferences.remove("userData");
    await sharedPreferences.remove("myList");
    notifyListeners();
  }
  // Future createCacheInstance() async {
  //   cacheManager = DefaultCacheManager();
  // }
}
