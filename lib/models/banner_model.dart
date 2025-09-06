class BannerModel {
  int? id;
  String? image;
  String? title;
  String? description;
  String? startDate;
  String? endDate;
  String? status;

  BannerModel(
      {this.id,
        this.image,
        this.title,
        this.description,
        this.startDate,
        this.endDate,
        this.status});

  BannerModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    image = json['image'];
    title = json['title'];
    description = json['description'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['image'] = this.image;
    data['title'] = this.title;
    data['description'] = this.description;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['status'] = this.status;
    return data;
  }
}
