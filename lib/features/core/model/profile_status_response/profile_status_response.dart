class ProfileStatusResponse {
  bool? success;
  Data? data;

  ProfileStatusResponse({this.success, this.data});

  ProfileStatusResponse.fromJson(Map<String, dynamic> json) {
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
  bool? isProfileComplete;
  int? completionPercent;
  bool? hasActiveSubscription;
  Subscription? subscription;

  Data(
      {this.isProfileComplete,
        this.completionPercent,
        this.hasActiveSubscription,
        this.subscription});

  Data.fromJson(Map<String, dynamic> json) {
    isProfileComplete = json['isProfileComplete'];
    completionPercent = json['completionPercent'];

    hasActiveSubscription = json['hasActiveSubscription'];
    subscription = json['subscription'] != null
        ? new Subscription.fromJson(json['subscription'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['isProfileComplete'] = this.isProfileComplete;
    data['completionPercent'] = this.completionPercent;
    data['hasActiveSubscription'] = this.hasActiveSubscription;
    if (this.subscription != null) {
      data['subscription'] = this.subscription!.toJson();
    }
    return data;
  }
}

class Subscription {
  String? id;
  String? planId;
  String? planName;
  List<String>? features;
  String? startDate;
  String? endDate;

  Subscription(
      {this.id,
        this.planId,
        this.planName,
        this.features,
        this.startDate,
        this.endDate});

  Subscription.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    planId = json['planId'];
    planName = json['planName'];
    features = json['features'].cast<String>();
    startDate = json['startDate'];
    endDate = json['endDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['planId'] = this.planId;
    data['planName'] = this.planName;
    data['features'] = this.features;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    return data;
  }
}
