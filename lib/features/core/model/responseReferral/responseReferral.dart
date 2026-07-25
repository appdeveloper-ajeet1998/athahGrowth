class MyReferralResponse {
  bool? success;
  Data? data;

  MyReferralResponse({this.success, this.data});

  MyReferralResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? referralCode;
  String? kycStatus;
  bool? isPremium;
  String? subscription;
  int? totalReferrals;
  int? totalEarned;
  int? totalWithdrawn;
  int? pendingWithdrawal;
  int? availableBalance;
  List<Referrals>? referrals;
  List<Withdrawals>? withdrawals;

  Data(
      {this.referralCode,
        this.kycStatus,
        this.isPremium,
        this.subscription,
        this.totalReferrals,
        this.totalEarned,
        this.totalWithdrawn,
        this.pendingWithdrawal,
        this.availableBalance,
        this.referrals,
        this.withdrawals});

  Data.fromJson(Map<String, dynamic> json) {
    referralCode = json['referralCode'];
    kycStatus = json['kycStatus'];
    isPremium = json['isPremium'];
    subscription = json['subscription'];
    totalReferrals = json['totalReferrals'];
    totalEarned = json['totalEarned'];
    totalWithdrawn = json['totalWithdrawn'];
    pendingWithdrawal = json['pendingWithdrawal'];
    availableBalance = json['availableBalance'];
    if (json['referrals'] != null) {
      referrals = <Referrals>[];
      json['referrals'].forEach((v) {
        referrals!.add(new Referrals.fromJson(v));
      });
    }
    if (json['withdrawals'] != null) {
      withdrawals = <Withdrawals>[];
      json['withdrawals'].forEach((v) {
        withdrawals!.add(new Withdrawals.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['referralCode'] = this.referralCode;
    data['kycStatus'] = this.kycStatus;
    data['isPremium'] = this.isPremium;
    data['subscription'] = this.subscription;
    data['totalReferrals'] = this.totalReferrals;
    data['totalEarned'] = this.totalEarned;
    data['totalWithdrawn'] = this.totalWithdrawn;
    data['pendingWithdrawal'] = this.pendingWithdrawal;
    data['availableBalance'] = this.availableBalance;
    if (this.referrals != null) {
      data['referrals'] = this.referrals!.map((v) => v.toJson()).toList();
    }
    if (this.withdrawals != null) {
      data['withdrawals'] = this.withdrawals!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Referrals {
  String? id;
  String? referrerId;
  String? referredUserId;
  String? rewardAmount;
  String? status;
  String? createdAt;
  String? updatedAt;
  ReferredUser? referredUser;

  Referrals(
      {this.id,
        this.referrerId,
        this.referredUserId,
        this.rewardAmount,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.referredUser});

  Referrals.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    referrerId = json['referrerId'];
    referredUserId = json['referredUserId'];
    rewardAmount = json['rewardAmount'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    referredUser = json['referredUser'] != null
        ? new ReferredUser.fromJson(json['referredUser'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['referrerId'] = this.referrerId;
    data['referredUserId'] = this.referredUserId;
    data['rewardAmount'] = this.rewardAmount;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.referredUser != null) {
      data['referredUser'] = this.referredUser!.toJson();
    }
    return data;
  }
}

class ReferredUser {
  String? id;
  String? fullName;
  String? mobile;
  String? createdAt;
  bool? isPremium;
  String? subscription;

  ReferredUser(
      {this.id,
        this.fullName,
        this.mobile,
        this.createdAt,
        this.isPremium,
        this.subscription});

  ReferredUser.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['fullName'];
    mobile = json['mobile'];
    createdAt = json['createdAt'];
    isPremium = json['isPremium'];
    subscription = json['subscription'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fullName'] = this.fullName;
    data['mobile'] = this.mobile;
    data['createdAt'] = this.createdAt;
    data['isPremium'] = this.isPremium;
    data['subscription'] = this.subscription;
    return data;
  }
}

class Withdrawals {
  String? id;
  String? userId;
  String? amount;
  String? method;
  String? upiId;
  String? accountNumber;
  String? ifsc;
  String? accountName;
  String? status;
  String? remarks;
  String? createdAt;
  String? updatedAt;

  Withdrawals(
      {this.id,
        this.userId,
        this.amount,
        this.method,
        this.upiId,
        this.accountNumber,
        this.ifsc,
        this.accountName,
        this.status,
        this.remarks,
        this.createdAt,
        this.updatedAt});

  Withdrawals.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    amount = json['amount'];
    method = json['method'];
    upiId = json['upiId'];
    accountNumber = json['accountNumber'];
    ifsc = json['ifsc'];
    accountName = json['accountName'];
    status = json['status'];
    remarks = json['remarks'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    data['amount'] = this.amount;
    data['method'] = this.method;
    data['upiId'] = this.upiId;
    data['accountNumber'] = this.accountNumber;
    data['ifsc'] = this.ifsc;
    data['accountName'] = this.accountName;
    data['status'] = this.status;
    data['remarks'] = this.remarks;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
