class MyBookingsModel {
  Bookings? bookings;
  UserInfo? userInfo;
  RatingModel? rating;

  MyBookingsModel({this.bookings, this.userInfo});

  MyBookingsModel.fromJson(Map<String, dynamic> json) {
    bookings = json['trips_management'] != null
        ? new Bookings.fromJson(json['trips_management'])
        : null;
    userInfo = json['user_info'] != null
        ? new UserInfo.fromJson(json['user_info'])
        : null;
    rating = json['rating'] != null
        ? new RatingModel.fromJson(json['rating'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.bookings != null) {
      data['trips_management'] = this.bookings!.toJson();
    }
    if (this.userInfo != null) {
      data['user_info'] = this.userInfo!.toJson();
    }
    if (this.rating != null) {
      data['rating'] = this.rating!.toJson();
    }
    return data;
  }
}

class Bookings {
  dynamic id;
  dynamic checkoutId;
  dynamic customerId;
  dynamic userId;
  dynamic vendorId;
  dynamic vehicleId;
  dynamic driverId;
  dynamic pickup;
  dynamic dropoff;
  dynamic duration;
  dynamic pickupAddr;
  dynamic destAddr;
  dynamic note;
  dynamic travellers;
  dynamic cancellation;
  dynamic type;
  dynamic status;
  dynamic discountId;
  dynamic discountType;
  dynamic discountValue;
  dynamic payment;
  dynamic createdAt;
  dynamic updatedAt;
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
        this.discountId,
        this.discountType,
        this.discountValue,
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
    discountId = json['discount_id'];
    discountType = json['discount_type'];
    discountValue = json['discount_value'];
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
    data['discount_id'] = this.discountId;
    data['discount_type'] = this.discountType;
    data['discount_value'] = this.discountValue;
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
  dynamic sourceLat;
  dynamic sourceLong;
  dynamic sourcePersonImage;
  dynamic sourcePersonName;
  dynamic sourceContactNo;
  dynamic destPersonName;
  dynamic destContactNo;
  dynamic destLat;
  dynamic destLong;
  dynamic totalKms;
  dynamic journeyDate;
  dynamic journeyTime;
  dynamic acceptStatus;
  dynamic rideStatus;
  dynamic bookingType;
  dynamic vehicleTypeid;
  dynamic vehicleTypeName;
  dynamic paymentMethod;
  dynamic isPaymentCollected;
  dynamic weight;
  dynamic materialName;
  dynamic materialDesc;
  dynamic baseFare;
  dynamic stdFare;
  dynamic timeRate;
  dynamic otherFee;
  dynamic estimateTime;
  dynamic requestEstimateTime;
  dynamic amountWithoutVoucher;
  dynamic promoCode;
  dynamic voucherValue;
  dynamic voucherPercentAmount;
  dynamic voucherAmount;
  dynamic voucherType;
  dynamic waitingCharges;
  dynamic totalAmountWithVoucher;
  dynamic totalAmountWithDiscount;
  dynamic total;
  dynamic waitingTime;
  dynamic grandTotal;

  MetaData(
      {this.fcmId,
        this.sourceLat,
        this.sourceLong,
        this.sourcePersonImage,
        this.sourcePersonName,
        this.sourceContactNo,
        this.destPersonName,
        this.destContactNo,
        this.destLat,
        this.destLong,
        this.totalKms,
        this.journeyDate,
        this.journeyTime,
        this.acceptStatus,
        this.rideStatus,
        this.bookingType,
        this.vehicleTypeid,
        this.vehicleTypeName,
        this.paymentMethod,
        this.isPaymentCollected,
        this.weight,
        this.materialName,
        this.materialDesc,
        this.baseFare,
        this.stdFare,
        this.timeRate,
        this.otherFee,
        this.estimateTime,
        this.requestEstimateTime,
        this.amountWithoutVoucher,
        this.promoCode,
        this.voucherValue,
        this.voucherPercentAmount,
        this.voucherAmount,
        this.voucherType,
        this.waitingCharges,
        this.totalAmountWithVoucher,
        this.totalAmountWithDiscount,
        this.total,
        this.waitingTime,
        this.grandTotal});

  MetaData.fromJson(Map<String, dynamic> json) {
    fcmId = json['fcm_id'];
    sourceLat = json['source_lat'];
    sourceLong = json['source_long'];
    sourcePersonImage = json['source_person_image'];
    sourcePersonName = json['source_person_name'];
    sourceContactNo = json['source_contact_no'];
    destPersonName = json['dest_person_name'];
    destContactNo = json['dest_contact_no'];
    destLat = json['dest_lat'];
    destLong = json['dest_long'];
    totalKms = json['total_kms'];
    journeyDate = json['journey_date'];
    journeyTime = json['journey_time'];
    acceptStatus = json['accept_status'];
    rideStatus = json['ride_status'];
    bookingType = json['booking_type'];
    vehicleTypeid = json['vehicle_typeid'];
    vehicleTypeName = json['vehicle_type_name'];
    paymentMethod = json['payment_method'];
    isPaymentCollected = json['ispaymentcollected'];
    weight = json['weight'];
    materialName = json['material_name'];
    materialDesc = json['material_desc'];
    baseFare = json['base_fare'];
    stdFare = json['std_fare'];
    timeRate = json['time_rate'];
    otherFee = json['other_fee'];
    estimateTime = json['estimate_time'];
    requestEstimateTime = json['request_estimate_time'];
    amountWithoutVoucher = json['amount_without_voucher'];
    promoCode = json['promo_code'];
    voucherValue = json['voucher_value'];
    voucherPercentAmount = json['voucher_percent_amount'];
    voucherAmount = json['voucher_amount'];
    voucherType = json['voucher_type'];
    waitingCharges = json['waiting_charges'];
    totalAmountWithVoucher = json['total_amount_with_voucher'];
    totalAmountWithDiscount = json['total_amount_with_discount'];
    total = json['total'];
    waitingTime = json['waiting_time'];
    grandTotal = json['grand_total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['fcm_id'] = this.fcmId;
    data['source_lat'] = this.sourceLat;
    data['source_long'] = this.sourceLong;
    data['source_person_image'] = this.sourcePersonImage;
    data['source_person_name'] = this.sourcePersonName;
    data['source_contact_no'] = this.sourceContactNo;
    data['dest_person_name'] = this.destPersonName;
    data['dest_contact_no'] = this.destContactNo;
    data['dest_lat'] = this.destLat;
    data['dest_long'] = this.destLong;
    data['total_kms'] = this.totalKms;
    data['journey_date'] = this.journeyDate;
    data['journey_time'] = this.journeyTime;
    data['accept_status'] = this.acceptStatus;
    data['ride_status'] = this.rideStatus;
    data['booking_type'] = this.bookingType;
    data['vehicle_typeid'] = this.vehicleTypeid;
    data['vehicle_type_name'] = this.vehicleTypeName;
    data['payment_method'] = this.paymentMethod;
    data['ispaymentcollected'] = this.isPaymentCollected;
    data['weight'] = this.weight;
    data['material_name'] = this.materialName;
    data['material_desc'] = this.materialDesc;
    data['base_fare'] = this.baseFare;
    data['std_fare'] = this.stdFare;
    data['time_rate'] = this.timeRate;
    data['other_fee'] = this.otherFee;
    data['estimate_time'] = this.estimateTime;
    data['request_estimate_time'] = this.requestEstimateTime;
    data['amount_without_voucher'] = this.amountWithoutVoucher;
    data['promo_code'] = this.promoCode;
    data['voucher_value'] = this.voucherValue;
    data['voucher_percent_amount'] = this.voucherPercentAmount;
    data['voucher_amount'] = this.voucherAmount;
    data['voucher_type'] = this.voucherType;
    data['waiting_charges'] = this.waitingCharges;
    data['total_amount_with_voucher'] = this.totalAmountWithVoucher;
    data['total_amount_with_discount'] = this.totalAmountWithDiscount;
    data['total'] = this.total;
    data['waiting_time'] = this.waitingTime;
    data['grand_total'] = this.grandTotal;
    return data;
  }
}

class UserInfo {
  dynamic userId;
  dynamic userName;
  dynamic userEmail;
  dynamic userFirstName;
  dynamic userLastName;
  dynamic userPhoneCode;
  dynamic userMobile;
  dynamic userGender;
  dynamic vehicleMakeName;
  dynamic vehicleModelName;
  dynamic vehicleColorName;
  dynamic vehicleYear;
  dynamic vehicleHorsePower;
  dynamic vehicleLicensePlate;
  dynamic vehicleMileage;
  dynamic vehicleIntMileage;
  dynamic vehicleTypeId;
  dynamic driverId;
  dynamic driverName;
  dynamic driverEmail;
  dynamic driverFirstName;
  dynamic driverLastName;
  dynamic driverPhoneCode;
  dynamic driverMobile;
  dynamic driverGender;
  dynamic driverStatus;
  dynamic driverIsActive;

  UserInfo(
      {this.userId,
        this.userName,
        this.userEmail,
        this.userFirstName,
        this.userLastName,
        this.userPhoneCode,
        this.userMobile,
        this.userGender,
        this.vehicleMakeName,
        this.vehicleModelName,
        this.vehicleColorName,
        this.vehicleYear,
        this.vehicleHorsePower,
        this.vehicleLicensePlate,
        this.vehicleMileage,
        this.vehicleIntMileage,
        this.vehicleTypeId,
        this.driverId,
        this.driverName,
        this.driverEmail,
        this.driverFirstName,
        this.driverLastName,
        this.driverPhoneCode,
        this.driverMobile,
        this.driverGender,
        this.driverStatus,
        this.driverIsActive});

  UserInfo.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    userName = json['user_name'];
    userEmail = json['user_email'];
    userFirstName = json['user_first_name'];
    userLastName = json['user_last_name'];
    userPhoneCode = json['user_phone_code'];
    userMobile = json['user_mobile'];
    userGender = json['user_gender'];
    vehicleMakeName = json['vehicle_make_name'];
    vehicleModelName = json['vehicle_model_name'];
    vehicleColorName = json['vehicle_color_name'];
    vehicleYear = json['vehicle_year'];
    vehicleHorsePower = json['vehicle_horse_power'];
    vehicleLicensePlate = json['vehicle_license_plate'];
    vehicleMileage = json['vehicle_mileage'];
    vehicleIntMileage = json['vehicle_int_mileage'];
    vehicleTypeId = json['vehicle_type_id '];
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
    data['user_id'] = this.userId;
    data['user_name'] = this.userName;
    data['user_email'] = this.userEmail;
    data['user_first_name'] = this.userFirstName;
    data['user_last_name'] = this.userLastName;
    data['user_phone_code'] = this.userPhoneCode;
    data['user_mobile'] = this.userMobile;
    data['user_gender'] = this.userGender;
    data['vehicle_make_name'] = this.vehicleMakeName;
    data['vehicle_model_name'] = this.vehicleModelName;
    data['vehicle_color_name'] = this.vehicleColorName;
    data['vehicle_year'] = this.vehicleYear;
    data['vehicle_horse_power'] = this.vehicleHorsePower;
    data['vehicle_license_plate'] = this.vehicleLicensePlate;
    data['vehicle_mileage'] = this.vehicleMileage;
    data['vehicle_int_mileage'] = this.vehicleIntMileage;
    data['vehicle_type_id '] = this.vehicleTypeId;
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

class RatingModel {
  dynamic id;
  dynamic bookingId;
  dynamic userId;
  dynamic userType;
  dynamic driverId;
  dynamic customerId;
  dynamic rating;
  dynamic review;
  dynamic type;
  dynamic createdAt;
  dynamic updatedAt;

  RatingModel(
      {this.id,
        this.bookingId,
        this.userId,
        this.userType,
        this.driverId,
        this.customerId,
        this.rating,
        this.review,
        this.type,
        this.createdAt,
        this.updatedAt});

  RatingModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    bookingId = json['booking_id'];
    userId = json['user_id'];
    userType = json['user_type'];
    driverId = json['driver_id'];
    customerId = json['customer_id'];
    rating = json['rating'];
    review = json['review'];
    type = json['type'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['booking_id'] = this.bookingId;
    data['user_id'] = this.userId;
    data['user_type'] = this.userType;
    data['driver_id'] = this.driverId;
    data['customer_id'] = this.customerId;
    data['rating'] = this.rating;
    data['review'] = this.review;
    data['type'] = this.type;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

