class VoucherModel {
  int? id;
  String? name;
  String? code;
  String? startDate;
  String? endDate;
  String? type;
  int? value;
  String? voucherFor;
  dynamic image;
  String? status;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  dynamic userId;

  VoucherModel(
      {this.id,
        this.name,
        this.code,
        this.startDate,
        this.endDate,
        this.type,
        this.value,
        this.voucherFor,
        this.image,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.userId});

  VoucherModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    code = json['code'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    type = json['type'];
    value = json['value'];
    voucherFor = json['voucher_for'];
    image = json['image'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    userId = json['user_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['code'] = this.code;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['type'] = this.type;
    data['value'] = this.value;
    data['voucher_for'] = this.voucherFor;
    data['image'] = this.image;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['user_id'] = this.userId;
    return data;
  }
}
