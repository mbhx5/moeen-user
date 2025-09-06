class MyContactModel {
  int? id;
  String? name;
  String? phoneNumber;
  dynamic isActive;
  String? createdAt;

  MyContactModel({this.id, this.name, this.phoneNumber, this.isActive, this.createdAt});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is MyContactModel &&
              runtimeType == other.runtimeType &&
              id == other.id;

  @override
  int get hashCode => id.hashCode;

  MyContactModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    phoneNumber = json['phone_number'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['phone_number'] = this.phoneNumber;
    data['is_active'] = this.isActive;
    data['created_at'] = this.createdAt;
    return data;
  }
}
