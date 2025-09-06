class WalletModel {
  int? id;
  int? userId;
  String? walletId;
  String? balancedAmount;
  String? userType;
  String? createdAt;
  String? updatedAt;

  WalletModel(
      {this.id,
        this.userId,
        this.walletId,
        this.balancedAmount,
        this.userType,
        this.createdAt,
        this.updatedAt});

  WalletModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    walletId = json['wallet_id'];
    balancedAmount = json['balanced_amount'];
    userType = json['user_type'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['wallet_id'] = this.walletId;
    data['balanced_amount'] = this.balancedAmount;
    data['user_type'] = this.userType;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
