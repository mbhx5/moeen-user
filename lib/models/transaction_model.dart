class TransactionModel {
  int? id;
  int? userId;
  String? walletId;
  String? transactionId;
  String? systemRefference;
  String? purpose;
  String? type;
  String? amount;
  String? status;
  String? createdAt;
  String? updatedAt;

  TransactionModel(
      {this.id,
        this.userId,
        this.walletId,
        this.transactionId,
        this.systemRefference,
        this.purpose,
        this.type,
        this.amount,
        this.status,
        this.createdAt,
        this.updatedAt});

  TransactionModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    walletId = json['wallet_id'];
    transactionId = json['transaction_id'];
    systemRefference = json['system_refference'];
    purpose = json['purpose'];
    type = json['type'];
    amount = json['amount'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['wallet_id'] = this.walletId;
    data['transaction_id'] = this.transactionId;
    data['system_refference'] = this.systemRefference;
    data['purpose'] = this.purpose;
    data['type'] = this.type;
    data['amount'] = this.amount;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
