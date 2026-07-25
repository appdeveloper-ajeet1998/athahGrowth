class MySubscriptionResponse {
  bool? success;
  MyData? data;

  MySubscriptionResponse({this.success, this.data});

  MySubscriptionResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new MyData.fromJson(json['data']) : null;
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

class MyData {
  String? id;
  String? userId;
  String? planId;
  String? startDate;
  String? endDate;
  String? status;
  String? createdAt;
  String? updatedAt;
  Plan? plan;

  MyData(
      {this.id,
        this.userId,
        this.planId,
        this.startDate,
        this.endDate,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.plan});

  MyData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    planId = json['planId'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    plan = json['Plan'] != null ? new Plan.fromJson(json['Plan']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    data['planId'] = this.planId;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.plan != null) {
      data['Plan'] = this.plan!.toJson();
    }
    return data;
  }
}

class Plan {
  String? id;
  String? name;
  String? price;
  int? durationDays;
  List<String>? features;
  bool? isActive;
  String? createdAt;
  String? updatedAt;

  Plan(
      {this.id,
        this.name,
        this.price,
        this.durationDays,
        this.features,
        this.isActive,
        this.createdAt,
        this.updatedAt});

  Plan.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    price = json['price'];
    durationDays = json['durationDays'];
    features = json['features'].cast<String>();
    isActive = json['isActive'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['price'] = this.price;
    data['durationDays'] = this.durationDays;
    data['features'] = this.features;
    data['isActive'] = this.isActive;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
