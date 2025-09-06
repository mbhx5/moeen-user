class GarageModel {
  int? id;
  String? name;
  String? address;
  String? description;
  String? image;
  String? latitude;
  String? longitude;
  int? isActive;
  int? isDeleted;

  GarageModel(
      {this.id,
        this.name,
        this.address,
        this.description,
        this.image,
        this.latitude,
        this.longitude,
        this.isActive,
        this.isDeleted});

  GarageModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    address = json['address'];
    description = json['description'];
    image = json['image'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['address'] = this.address;
    data['description'] = this.description;
    data['image'] = this.image;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['is_active'] = this.isActive;
    data['is_deleted'] = this.isDeleted;
    return data;
  }
}
