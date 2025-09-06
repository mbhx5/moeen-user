class MyAddressModel {
  int? id;
  String? name;
  String? address;
  String? latitude;
  String? longitude;
  String? createdAt;

  MyAddressModel(
      {this.id,
        this.name,
        this.address,
        this.latitude,
        this.longitude,
        this.createdAt});

  MyAddressModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    address = json['address'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['address'] = this.address;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['created_at'] = this.createdAt;
    return data;
  }
}
