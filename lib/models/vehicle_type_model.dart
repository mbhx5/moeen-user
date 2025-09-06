class VehicleTypeModel {
  dynamic id;
  dynamic vehicletype;
  dynamic displayname;
  dynamic isHeavy;
  dynamic isTowing;
  dynamic icon;
  dynamic capacity;
  dynamic timestamp;
  dynamic deleteStatus;
  List<Fares>? fares;

  VehicleTypeModel(
      {this.id,
        this.vehicletype,
        this.displayname,
        this.isHeavy,
        this.isTowing,
        this.icon,
        this.capacity,
        this.timestamp,
        this.deleteStatus,
        this.fares});

  VehicleTypeModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    vehicletype = json['vehicletype'];
    displayname = json['displayname'];
    isHeavy = json['is_heavy'];
    isTowing = json['is_towing'];
    icon = json['icon'];
    capacity = json['capacity'];
    timestamp = json['timestamp'];
    deleteStatus = json['delete_status'];
    if (json['fares'] != null) {
      fares = <Fares>[];
      json['fares'].forEach((v) {
        fares!.add(new Fares.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['vehicletype'] = this.vehicletype;
    data['displayname'] = this.displayname;
    data['is_heavy'] = this.isHeavy;
    data['is_towing'] = this.isTowing;
    data['icon'] = this.icon;
    data['capacity'] = this.capacity;
    data['timestamp'] = this.timestamp;
    data['delete_status'] = this.deleteStatus;
    if (this.fares != null) {
      data['fares'] = this.fares!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Fares {
  dynamic keyName;
  dynamic keyValue;
  dynamic typeId;

  Fares({this.keyName, this.keyValue, this.typeId});

  Fares.fromJson(Map<String, dynamic> json) {
    keyName = json['key_name'];
    keyValue = json['key_value'];
    typeId = json['type_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['key_name'] = this.keyName;
    data['key_value'] = this.keyValue;
    data['type_id'] = this.typeId;
    return data;
  }
}
