class TripListModel {
  bool? success;
  String? message;
  List<Data>? data;
  Pagination? pagination;

  TripListModel({this.success, this.message, this.data, this.pagination});

  TripListModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? new Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (this.pagination != null) {
      data['pagination'] = this.pagination!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  String? pickupAddr;
  String? destAddr;
  String? status;
  String? bookingDate;
  String? bookingType;
  int? isScheduled;
  String? bookingTime;
  double? totalAmount;

  Data(
      {this.id,
        this.pickupAddr,
        this.destAddr,
        this.status,
        this.bookingDate,
        this.bookingType,
        this.isScheduled,
        this.bookingTime,
        this.totalAmount});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    pickupAddr = json['pickup_addr'];
    destAddr = json['dest_addr'];
    status = json['status'];
    bookingDate = json['booking_date'];
    bookingType = json['booking_type'];
    isScheduled = json['is_scheduled'];
    bookingTime = json['booking_time'];
    totalAmount = (json['total_amount'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['pickup_addr'] = this.pickupAddr;
    data['dest_addr'] = this.destAddr;
    data['status'] = this.status;
    data['booking_date'] = this.bookingDate;
    data['booking_type'] = this.bookingType;
    data['is_scheduled'] = this.isScheduled;
    data['booking_time'] = this.bookingTime;
    data['total_amount'] = this.totalAmount;
    return data;
  }
}

class Pagination {
  int? currentPage;
  int? lastPage;
  int? perPage;
  int? total;

  Pagination({this.currentPage, this.lastPage, this.perPage, this.total});

  Pagination.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    lastPage = json['last_page'];
    perPage = json['per_page'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['current_page'] = this.currentPage;
    data['last_page'] = this.lastPage;
    data['per_page'] = this.perPage;
    data['total'] = this.total;
    return data;
  }
}
