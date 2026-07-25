class MySessionBookingResponse {
  bool? success;
  List<BookingData>? data;

  MySessionBookingResponse({this.success, this.data});

  MySessionBookingResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <BookingData>[];
      json['data'].forEach((v) {
        data!.add(new BookingData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BookingData {
  String? id;
  String? userId;
  String? expertId;
  String? scheduledAt;
  String? mode;
  String? fee;
  String? status;
  String? time;
  String? review;
  String? ratingGiven;
  String? createdAt;
  String? updatedAt;
  Expert? expert;

  BookingData(
      {this.id,
        this.userId,
        this.expertId,
        this.scheduledAt,
        this.mode,
        this.fee,
        this.status,
        this.time,
        this.review,
        this.ratingGiven,
        this.createdAt,
        this.updatedAt,
        this.expert});

  BookingData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    expertId = json['expertId'];
    scheduledAt = json['scheduledAt'];
    mode = json['mode'];
    fee = json['fee'];
    status = json['status'];
    time = json['time'];
    review = json['review'];
    ratingGiven = json['ratingGiven'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    expert =
    json['Expert'] != null ? new Expert.fromJson(json['Expert']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    data['expertId'] = this.expertId;
    data['scheduledAt'] = this.scheduledAt;
    data['mode'] = this.mode;
    data['fee'] = this.fee;
    data['status'] = this.status;
    data['time'] = this.time;
    data['review'] = this.review;
    data['ratingGiven'] = this.ratingGiven;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.expert != null) {
      data['Expert'] = this.expert!.toJson();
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
        this.user});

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
    return data;
  }
}

class User {
  String? fullName;

  User({this.fullName});

  User.fromJson(Map<String, dynamic> json) {
    fullName = json['fullName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['fullName'] = this.fullName;
    return data;
  }
}
