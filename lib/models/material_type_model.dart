class MaterialTypeModel {
  int? id;
  String? name;
  List<String>? subTypes;
  String? image;
  int? isFloorPickup;

  MaterialTypeModel(
      {this.id, this.name, this.subTypes, this.image, this.isFloorPickup});

  MaterialTypeModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    subTypes = json['sub_types'].cast<String>();
    image = json['image'];
    isFloorPickup = json['is_floor_pickup'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['sub_types'] = this.subTypes;
    data['image'] = this.image;
    data['is_floor_pickup'] = this.isFloorPickup;
    return data;
  }
}
