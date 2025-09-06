class MyAuth {
  int? success;
  String? message;
  Data? data;

  MyAuth({this.success, this.message, this.data});

  MyAuth.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  Userinfo? userinfo;

  Data({this.userinfo});

  Data.fromJson(Map<String, dynamic> json) {
    userinfo =
        json['userinfo'] != null ? Userinfo.fromJson(json['userinfo']) : null;
  }
}

class Userinfo {
  int? userId;
  String? apiToken;
  // Null fcmId;
  // Null deviceToken;
  // Null socialmediaUid;
  String? userName;
  String? userType;
  String? mobno;
  String? phoneCode;
  String? emailid;
  String? gender;
  String? password;
  String? profilePic;

  Userinfo({
    this.userId,
    this.apiToken,
    // this.fcmId,
    // this.deviceToken,
    // this.socialmediaUid,
    this.userName,
    this.userType,
    this.mobno,
    this.phoneCode,
    this.emailid,
    this.gender,
    this.password,
    this.profilePic,
  });

  Userinfo.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    apiToken = json['api_token'];
    // fcmId = json['fcm_id'];
    // deviceToken = json['device_token'];
    // socialmediaUid = json['socialmedia_uid'];
    userName = json['user_name'];
    userType = json['user_type'];
    mobno = json['mobno'];
    phoneCode = json['phone_code'];
    emailid = json['emailid'];
    gender = json['gender'].toString();
    password = json['password'];
    profilePic = json['profile_pic'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['api_token'] = apiToken;
    // data['fcm_id'] = this.fcmId;
    // data['device_token'] = this.deviceToken;
    // data['socialmedia_uid'] = this.socialmediaUid;
    data['user_name'] = userName;
    data['user_type'] = userType;
    data['mobno'] = mobno;
    data['phone_code'] = phoneCode;
    data['emailid'] = emailid;
    data['gender'] = gender;
    data['profile_pic'] = profilePic;
    return data;
  }
}
