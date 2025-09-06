class MyBookingModel {
  Booking? booking;
  Driver? driver;
  Customer? customer;
  Vehicle? vehicle;
  Rating? rating;

  MyBookingModel(
      {this.booking, this.driver, this.customer, this.vehicle, this.rating});

  MyBookingModel.fromJson(Map<String, dynamic> json) {
    booking =
    json['booking'] != null ? new Booking.fromJson(json['booking']) : null;
    driver =
    json['driver'] != null ? new Driver.fromJson(json['driver']) : null;
    customer = json['customer'] != null
        ? new Customer.fromJson(json['customer'])
        : null;
    vehicle =
    json['vehicle'] != null ? new Vehicle.fromJson(json['vehicle']) : null;
    rating =
    json['rating'] != null ? new Rating.fromJson(json['rating']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.booking != null) {
      data['booking'] = this.booking!.toJson();
    }
    if (this.driver != null) {
      data['driver'] = this.driver!.toJson();
    }
    if (this.customer != null) {
      data['customer'] = this.customer!.toJson();
    }
    if (this.vehicle != null) {
      data['vehicle'] = this.vehicle!.toJson();
    }
    if (this.rating != null) {
      data['rating'] = this.rating!.toJson();
    }
    return data;
  }
}

class Booking {
  int? id;
  String? pickupAddr;
  String? destAddr;
  String? type;
  String? status;
  double? estimateAmount;
  String? bookingDate;
  String? bookingTime;
  double? sourceLat;
  double? sourceLong;
  double? destLat;
  double? destLong;
  double? totalKms;
  String? paymentMethod;
  int? isScheduled;
  double? baseFare;
  double? stdFare;
  double? timeRate;
  double? otherFee;
  double? totalAmount;
  String? paymentStatus;
  List<Tracking>? tracking;

  Booking(
      {this.id,
        this.pickupAddr,
        this.destAddr,
        this.type,
        this.status,
        this.estimateAmount,
        this.bookingDate,
        this.bookingTime,
        this.sourceLat,
        this.sourceLong,
        this.destLat,
        this.destLong,
        this.totalKms,
        this.paymentMethod,
        this.isScheduled,
        this.baseFare,
        this.stdFare,
        this.timeRate,
        this.otherFee,
        this.totalAmount,
        this.paymentStatus,
        this.tracking});

  Booking.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    pickupAddr = json['pickup_addr'];
    destAddr = json['dest_addr'];
    type = json['type'];
    status = json['status'];
    estimateAmount = json['estimate_amount'];
    bookingDate = json['booking_date'];
    bookingTime = json['booking_time'];
    sourceLat = json['source_lat'];
    sourceLong = json['source_long'];
    destLat = json['dest_lat'];
    destLong = json['dest_long'];
    totalKms = json['total_kms'];
    paymentMethod = json['payment_method'];
    isScheduled = json['is_scheduled'];
    baseFare = (json['base_fare'] as num?)?.toDouble();
    stdFare = json['std_fare'];
    timeRate = (json['time_rate'] as num?)?.toDouble();
    otherFee = (json['other_fee'] as num?)?.toDouble();
    totalAmount = json['total_amount'];
    paymentStatus = json['payment_status'];
    if (json['tracking'] != null) {
      tracking = <Tracking>[];
      json['tracking'].forEach((v) {
        tracking!.add(new Tracking.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['pickup_addr'] = this.pickupAddr;
    data['dest_addr'] = this.destAddr;
    data['type'] = this.type;
    data['status'] = this.status;
    data['estimate_amount'] = this.estimateAmount;
    data['booking_date'] = this.bookingDate;
    data['booking_time'] = this.bookingTime;
    data['source_lat'] = this.sourceLat;
    data['source_long'] = this.sourceLong;
    data['dest_lat'] = this.destLat;
    data['dest_long'] = this.destLong;
    data['total_kms'] = this.totalKms;
    data['payment_method'] = this.paymentMethod;
    data['is_scheduled'] = this.isScheduled;
    data['base_fare'] = this.baseFare;
    data['std_fare'] = this.stdFare;
    data['time_rate'] = this.timeRate;
    data['other_fee'] = this.otherFee;
    data['total_amount'] = this.totalAmount;
    data['payment_status'] = this.paymentStatus;
    if (this.tracking != null) {
      data['tracking'] = this.tracking!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Tracking {
  String? status;
  String? datetime;

  Tracking({this.status, this.datetime});

  Tracking.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    datetime = json['datetime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['datetime'] = this.datetime;
    return data;
  }
}

class Driver {
  int? id;
  String? name;
  int? mobno;
  String? phoneCode;
  String? image;

  Driver({this.id, this.name, this.mobno, this.phoneCode, this.image});

  Driver.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    mobno = json['mobno'];
    phoneCode = json['phone_code'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['mobno'] = this.mobno;
    data['phone_code'] = this.phoneCode;
    data['image'] = this.image;
    return data;
  }
}

class Customer {
  int? id;
  String? name;
  int? mobno;
  String? phoneCode;
  String? email;
  String? gender;
  String? image;

  Customer(
      {this.id,
        this.name,
        this.mobno,
        this.phoneCode,
        this.email,
        this.gender,
        this.image});

  Customer.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    mobno = json['mobno'];
    phoneCode = json['phone_code'];
    email = json['email'];
    gender = json['gender'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['mobno'] = this.mobno;
    data['phone_code'] = this.phoneCode;
    data['email'] = this.email;
    data['gender'] = this.gender;
    data['image'] = this.image;
    return data;
  }
}

class Vehicle {
  int? id;
  String? makeName;
  String? modelName;
  String? year;
  String? bodyType;
  String? licensePlate;
  String? typeName;
  int? weight;
  int? isHeavy;
  List<VehicleMedia>? vehicleMedia;

  Vehicle(
      {this.id,
        this.makeName,
        this.modelName,
        this.year,
        this.bodyType,
        this.licensePlate,
        this.typeName,
        this.weight,
        this.isHeavy,
        this.vehicleMedia});

  Vehicle.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    makeName = json['make_name'];
    modelName = json['model_name'];
    year = json['year'];
    bodyType = json['body_type'];
    licensePlate = json['license_plate'];
    typeName = json['type_name'];
    weight = json['weight'];
    isHeavy = json['is_heavy'];
    if (json['vehicle_media'] != null) {
      vehicleMedia = <VehicleMedia>[];
      json['vehicle_media'].forEach((v) {
        vehicleMedia!.add(new VehicleMedia.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['make_name'] = this.makeName;
    data['model_name'] = this.modelName;
    data['year'] = this.year;
    data['body_type'] = this.bodyType;
    data['license_plate'] = this.licensePlate;
    data['type_name'] = this.typeName;
    data['weight'] = this.weight;
    data['is_heavy'] = this.isHeavy;
    if (this.vehicleMedia != null) {
      data['vehicle_media'] =
          this.vehicleMedia!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class VehicleMedia {
  int? id;
  String? url;

  VehicleMedia({this.id, this.url});

  VehicleMedia.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['url'] = this.url;
    return data;
  }
}

class Rating {
  int? id;
  int? driverRating;
  int? customerRating;
  String? driverReview;
  String? customerReview;

  Rating(
      {this.id,
        this.driverRating,
        this.customerRating,
        this.driverReview,
        this.customerReview});

  Rating.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    driverRating = json['driver_rating'];
    customerRating = json['customer_rating'];
    driverReview = json['driver_review'];
    customerReview = json['customer_review'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['driver_rating'] = this.driverRating;
    data['customer_rating'] = this.customerRating;
    data['driver_review'] = this.driverReview;
    data['customer_review'] = this.customerReview;
    return data;
  }
}
