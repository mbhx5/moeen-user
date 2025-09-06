class BodyTypeModel {
  int? id;
  String? name;
  String? image;
  int? isActive;
  int? isDeleted;

  BodyTypeModel({this.id, this.name, this.image, this.isActive, this.isDeleted});

  BodyTypeModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['image'] = this.image;
    data['is_active'] = this.isActive;
    data['is_deleted'] = this.isDeleted;
    return data;
  }
}
