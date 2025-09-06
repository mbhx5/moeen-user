class CurrentBookingModel {
  Bookings? bookings;
  DriverInfo? driverInfo;
  UserInfo? userInfo;
  VehicleInfo? vehicleInfo;

  CurrentBookingModel(
      {this.bookings, this.driverInfo, this.userInfo, this.vehicleInfo});

  CurrentBookingModel.fromJson(Map<String, dynamic> json) {
    bookings = json['trips_management'] != null
        ? new Bookings.fromJson(json['trips_management'])
        : null;
    driverInfo = json['driver_info'] != null
        ? new DriverInfo.fromJson(json['driver_info'])
        : null;
    userInfo = json['user_info'] != null
        ? new UserInfo.fromJson(json['user_info'])
        : null;
    vehicleInfo = json['vehicle_info'] != null
        ? new VehicleInfo.fromJson(json['vehicle_info'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.bookings != null) {
      data['trips_management'] = this.bookings!.toJson();
    }
    if (this.driverInfo != null) {
      data['driver_info'] = this.driverInfo!.toJson();
    }
    if (this.userInfo != null) {
      data['user_info'] = this.userInfo!.toJson();
    }
    if (this.vehicleInfo != null) {
      data['vehicle_info'] = this.vehicleInfo!.toJson();
    }
    return data;
  }
}

class Bookings {
  int? id;
  int? checkoutId;
  int? customerId;
  dynamic userId;
  dynamic vendorId;
  int? vehicleId;
  int? driverId;
  dynamic pickup;
  dynamic dropoff;
  dynamic duration;
  String? pickupAddr;
  String? destAddr;
  dynamic note;
  int? travellers;
  int? cancellation;
  String? type;
  int? status;
  int? payment;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  dynamic reason;
  dynamic subject;
  MetaData? metaData;

  Bookings(
      {this.id,
        this.checkoutId,
        this.customerId,
        this.userId,
        this.vendorId,
        this.vehicleId,
        this.driverId,
        this.pickup,
        this.dropoff,
        this.duration,
        this.pickupAddr,
        this.destAddr,
        this.note,
        this.travellers,
        this.cancellation,
        this.type,
        this.status,
        this.payment,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.reason,
        this.subject,
        this.metaData});

  Bookings.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    checkoutId = json['checkout_id'];
    customerId = json['customer_id'];
    userId = json['user_id'];
    vendorId = json['vendor_id'];
    vehicleId = json['vehicle_id'];
    driverId = json['driver_id'];
    pickup = json['pickup'];
    dropoff = json['dropoff'];
    duration = json['duration'];
    pickupAddr = json['pickup_addr'];
    destAddr = json['dest_addr'];
    note = json['note'];
    travellers = json['travellers'];
    cancellation = json['cancellation'];
    type = json['type'];
    status = json['status'];
    payment = json['payment'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    reason = json['reason'];
    subject = json['subject'];
    metaData = json['meta_data'] != null
        ? new MetaData.fromJson(json['meta_data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['checkout_id'] = this.checkoutId;
    data['customer_id'] = this.customerId;
    data['user_id'] = this.userId;
    data['vendor_id'] = this.vendorId;
    data['vehicle_id'] = this.vehicleId;
    data['driver_id'] = this.driverId;
    data['pickup'] = this.pickup;
    data['dropoff'] = this.dropoff;
    data['duration'] = this.duration;
    data['pickup_addr'] = this.pickupAddr;
    data['dest_addr'] = this.destAddr;
    data['note'] = this.note;
    data['travellers'] = this.travellers;
    data['cancellation'] = this.cancellation;
    data['type'] = this.type;
    data['status'] = this.status;
    data['payment'] = this.payment;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['reason'] = this.reason;
    data['subject'] = this.subject;
    if (this.metaData != null) {
      data['meta_data'] = this.metaData!.toJson();
    }
    return data;
  }
}

class MetaData {
  dynamic fcmId;
  String? sourceLat;
  String? sourceLong;
  String? sourcePersonName;
  String? destPersonName;
  String? destLat;
  String? destLong;
  String? totalKms;
  String? journeyDate;
  String? journeyTime;
  int? acceptStatus;
  String? rideStatus;
  String? bookingType;
  String? vehicleTypeid;
  dynamic paymentMethod;
  String? baseFare;
  dynamic stdFare;
  int? timeRate;
  String? otherFee;
  int? estimateTime;
  dynamic requestEstimateTime;
  dynamic waitingCharges;
  dynamic total;

  MetaData(
      {this.fcmId,
        this.sourceLat,
        this.sourceLong,
        this.sourcePersonName,
        this.destPersonName,
        this.destLat,
        this.destLong,
        this.totalKms,
        this.journeyDate,
        this.journeyTime,
        this.acceptStatus,
        this.rideStatus,
        this.bookingType,
        this.vehicleTypeid,
        this.paymentMethod,
        this.baseFare,
        this.stdFare,
        this.timeRate,
        this.otherFee,
        this.estimateTime,
        this.requestEstimateTime,
        this.waitingCharges,
        this.total});

  MetaData.fromJson(Map<String, dynamic> json) {
    fcmId = json['fcm_id'];
    sourceLat = json['source_lat'];
    sourceLong = json['source_long'];
    sourcePersonName = json['source_person_name'];
    destPersonName = json['dest_person_name'];
    destLat = json['dest_lat'];
    destLong = json['dest_long'];
    totalKms = json['total_kms'];
    journeyDate = json['journey_date'];
    journeyTime = json['journey_time'];
    acceptStatus = json['accept_status'];
    rideStatus = json['ride_status'];
    bookingType = json['booking_type'];
    vehicleTypeid = json['vehicle_typeid'];
    paymentMethod = json['payment_method'];
    baseFare = json['base_fare'];
    stdFare = json['std_fare'];
    timeRate = json['time_rate'];
    otherFee = json['other_fee'];
    estimateTime = json['estimate_time'];
    requestEstimateTime = json['request_estimate_time'];
    waitingCharges = json['waiting_charges'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['fcm_id'] = this.fcmId;
    data['source_lat'] = this.sourceLat;
    data['source_long'] = this.sourceLong;
    data['source_person_name'] = this.sourcePersonName;
    data['dest_person_name'] = this.destPersonName;
    data['dest_lat'] = this.destLat;
    data['dest_long'] = this.destLong;
    data['total_kms'] = this.totalKms;
    data['journey_date'] = this.journeyDate;
    data['journey_time'] = this.journeyTime;
    data['accept_status'] = this.acceptStatus;
    data['ride_status'] = this.rideStatus;
    data['booking_type'] = this.bookingType;
    data['vehicle_typeid'] = this.vehicleTypeid;
    data['payment_method'] = this.paymentMethod;
    data['base_fare'] = this.baseFare;
    data['std_fare'] = this.stdFare;
    data['time_rate'] = this.timeRate;
    data['other_fee'] = this.otherFee;
    data['estimate_time'] = this.estimateTime;
    data['request_estimate_time'] = this.requestEstimateTime;
    data['waiting_charges'] = this.waitingCharges;
    data['total'] = this.total;
    return data;
  }
}

class DriverInfo {
  int? driverId;
  String? driverName;
  String? driverEmail;
  String? driverFirstName;
  String? driverLastName;
  String? driverPhoneCode;
  dynamic driverMobile;
  dynamic driverGender;
  String? driverStatus;
  int? driverIsActive;

  DriverInfo(
      {this.driverId,
        this.driverName,
        this.driverEmail,
        this.driverFirstName,
        this.driverLastName,
        this.driverPhoneCode,
        this.driverMobile,
        this.driverGender,
        this.driverStatus,
        this.driverIsActive});

  DriverInfo.fromJson(Map<String, dynamic> json) {
    driverId = json['driver_id'];
    driverName = json['driver_name'];
    driverEmail = json['driver_email'];
    driverFirstName = json['driver_first_name'];
    driverLastName = json['driver_last_name'];
    driverPhoneCode = json['driver_phone_code'];
    driverMobile = json['driver_mobile'];
    driverGender = json['driver_gender'];
    driverStatus = json['driver_status'];
    driverIsActive = json['driver_is_active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['driver_id'] = this.driverId;
    data['driver_name'] = this.driverName;
    data['driver_email'] = this.driverEmail;
    data['driver_first_name'] = this.driverFirstName;
    data['driver_last_name'] = this.driverLastName;
    data['driver_phone_code'] = this.driverPhoneCode;
    data['driver_mobile'] = this.driverMobile;
    data['driver_gender'] = this.driverGender;
    data['driver_status'] = this.driverStatus;
    data['driver_is_active'] = this.driverIsActive;
    return data;
  }
}

class UserInfo {
  int? userId;
  String? userName;
  String? userEmail;
  String? userFirstName;
  dynamic userLastName;
  String? userPhoneCode;
  String? userMobile;
  dynamic userGender;

  UserInfo(
      {this.userId,
        this.userName,
        this.userEmail,
        this.userFirstName,
        this.userLastName,
        this.userPhoneCode,
        this.userMobile,
        this.userGender});

  UserInfo.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    userName = json['user_name'];
    userEmail = json['user_email'];
    userFirstName = json['user_first_name'];
    userLastName = json['user_last_name'];
    userPhoneCode = json['user_phone_code'];
    userMobile = json['user_mobile'];
    userGender = json['user_gender'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['user_name'] = this.userName;
    data['user_email'] = this.userEmail;
    data['user_first_name'] = this.userFirstName;
    data['user_last_name'] = this.userLastName;
    data['user_phone_code'] = this.userPhoneCode;
    data['user_mobile'] = this.userMobile;
    data['user_gender'] = this.userGender;
    return data;
  }
}

class VehicleInfo {
  String? vehicleMakeName;
  String? vehicleModelName;
  String? vehicleColorName;
  dynamic vehicleYear;
  dynamic vehicleHorsePower;
  String? vehicleLicensePlate;
  dynamic vehicleMileage;
  dynamic vehicleIntMileage;
  int? vehicleTypeId;

  VehicleInfo(
      {this.vehicleMakeName,
        this.vehicleModelName,
        this.vehicleColorName,
        this.vehicleYear,
        this.vehicleHorsePower,
        this.vehicleLicensePlate,
        this.vehicleMileage,
        this.vehicleIntMileage,
        this.vehicleTypeId});

  VehicleInfo.fromJson(Map<String, dynamic> json) {
    vehicleMakeName = json['vehicle_make_name'];
    vehicleModelName = json['vehicle_model_name'];
    vehicleColorName = json['vehicle_color_name'];
    vehicleYear = json['vehicle_year'];
    vehicleHorsePower = json['vehicle_horse_power'];
    vehicleLicensePlate = json['vehicle_license_plate'];
    vehicleMileage = json['vehicle_mileage'];
    vehicleIntMileage = json['vehicle_int_mileage'];
    vehicleTypeId = json['vehicle_type_id '];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['vehicle_make_name'] = this.vehicleMakeName;
    data['vehicle_model_name'] = this.vehicleModelName;
    data['vehicle_color_name'] = this.vehicleColorName;
    data['vehicle_year'] = this.vehicleYear;
    data['vehicle_horse_power'] = this.vehicleHorsePower;
    data['vehicle_license_plate'] = this.vehicleLicensePlate;
    data['vehicle_mileage'] = this.vehicleMileage;
    data['vehicle_int_mileage'] = this.vehicleIntMileage;
    data['vehicle_type_id '] = this.vehicleTypeId;
    return data;
  }
}
