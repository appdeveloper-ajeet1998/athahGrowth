class ExpertDetailsResponse {
  bool? success;
  DetailsData? data;

  ExpertDetailsResponse({this.success, this.data});

  ExpertDetailsResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new DetailsData.fromJson(json['data']) : null;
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

class DetailsData {
  Expert? expert;

  DetailsData({this.expert});

  DetailsData.fromJson(Map<String, dynamic> json) {
    expert =
    json['expert'] != null ? new Expert.fromJson(json['expert']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.expert != null) {
      data['expert'] = this.expert!.toJson();
    }
    return data;
  }
}

class Expert {
  String? id;
  String? userId;
  String? category;
  String? categoryId;
  String? expertise;
  int? experienceYears;
  String? consultationFee;
  String? description;
  String? image;
  String? video;
  int? rating;
  int? ratingCount;
  bool? isApproved;
  bool? isFeatured;
  String? createdAt;
  String? updatedAt;
  User? user;
  List<ExpertSchedules>? expertSchedules;

  Expert(
      {this.id,
        this.userId,
        this.category,
        this.categoryId,
        this.expertise,
        this.experienceYears,
        this.consultationFee,
        this.description,
        this.image,
        this.video,
        this.rating,
        this.ratingCount,
        this.isApproved,
        this.isFeatured,
        this.createdAt,
        this.updatedAt,
        this.user,
        this.expertSchedules});

  Expert.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    category = json['category'];
    categoryId = json['categoryId'];
    expertise = json['expertise'];
    experienceYears = json['experienceYears'];
    consultationFee = json['consultationFee'];
    description = json['description'];
    image = json['image'];
    video = json['video'];
    rating = json['rating'];
    ratingCount = json['ratingCount'];
    isApproved = json['isApproved'];
    isFeatured = json['isFeatured'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    user = json['User'] != null ? new User.fromJson(json['User']) : null;
    if (json['ExpertSchedules'] != null) {
      expertSchedules = <ExpertSchedules>[];
      json['ExpertSchedules'].forEach((v) {
        expertSchedules!.add(new ExpertSchedules.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    data['category'] = this.category;
    data['categoryId'] = this.categoryId;
    data['expertise'] = this.expertise;
    data['experienceYears'] = this.experienceYears;
    data['consultationFee'] = this.consultationFee;
    data['description'] = this.description;
    data['image'] = this.image;
    data['video'] = this.video;
    data['rating'] = this.rating;
    data['ratingCount'] = this.ratingCount;
    data['isApproved'] = this.isApproved;
    data['isFeatured'] = this.isFeatured;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.user != null) {
      data['User'] = this.user!.toJson();
    }
    if (this.expertSchedules != null) {
      data['ExpertSchedules'] =
          this.expertSchedules!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class User {
  String? id;
  String? fullName;
  String? mobile;
  bool? isOnline;

  User({this.id, this.fullName, this.mobile, this.isOnline});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['fullName'];
    mobile = json['mobile'];
    isOnline = json['isOnline'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fullName'] = this.fullName;
    data['mobile'] = this.mobile;
    data['isOnline'] = this.isOnline;
    return data;
  }
}

class ExpertSchedules {
  String? id;
  String? expertId;
  String? meetingUrl;
  String? startDateTime;
  String? endDateTime;
  String? description;
  String? status;
  String? createdAt;
  String? updatedAt;

  ExpertSchedules(
      {this.id,
        this.expertId,
        this.meetingUrl,
        this.startDateTime,
        this.endDateTime,
        this.description,
        this.status,
        this.createdAt,
        this.updatedAt});

  ExpertSchedules.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    expertId = json['expertId'];
    meetingUrl = json['meetingUrl'];
    startDateTime = json['startDateTime'];
    endDateTime = json['endDateTime'];
    description = json['description'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['expertId'] = this.expertId;
    data['meetingUrl'] = this.meetingUrl;
    data['startDateTime'] = this.startDateTime;
    data['endDateTime'] = this.endDateTime;
    data['description'] = this.description;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
