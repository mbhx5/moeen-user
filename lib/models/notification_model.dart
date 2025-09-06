class NotificationModel {
  int? id;
  int? userId;
  int? bookingId;
  String? title;
  String? description;
  int? seen;
  String? type;
  String? date;

  NotificationModel(
      {this.id,
        this.userId,
        this.bookingId,
        this.title,
        this.description,
        this.seen,
        this.type,
        this.date});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    bookingId = json['booking_id'];
    title = json['title'];
    description = json['description'];
    seen = json['seen'];
    type = json['type'];
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['booking_id'] = this.bookingId;
    data['title'] = this.title;
    data['description'] = this.description;
    data['seen'] = this.seen;
    data['type'] = this.type;
    data['date'] = this.date;
    return data;
  }
}
