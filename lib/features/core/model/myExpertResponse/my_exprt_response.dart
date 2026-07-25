class MyExpertResponse {
  bool? success;
  List<MyExpert>? data;

  MyExpertResponse({this.success, this.data});

  MyExpertResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <MyExpert>[];
      json['data'].forEach((v) {
        data!.add(new MyExpert.fromJson(v));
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

class MyExpert {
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
  Category? categories;
  List<ExpertSchedules>? expertSchedules;
  String? name;
  String? mobile;

  MyExpert(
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
        this.categories,
        this.expertSchedules,
        this.name,
        this.mobile});

  MyExpert.fromJson(Map<String, dynamic> json) {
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
    categories = json['Category'] != null
        ? new Category.fromJson(json['Category'])
        : null;
    if (json['ExpertSchedules'] != null) {
      expertSchedules = <ExpertSchedules>[];
      json['ExpertSchedules'].forEach((v) {
        expertSchedules!.add(new ExpertSchedules.fromJson(v));
      });
    }
    name = json['name'];
    mobile = json['mobile'];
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
    if (this.categories != null) {
      data['Category'] = this.categories!.toJson();
    }
    if (this.expertSchedules != null) {
      data['ExpertSchedules'] =
          this.expertSchedules!.map((v) => v.toJson()).toList();
    }
    data['name'] = this.name;
    data['mobile'] = this.mobile;
    return data;
  }
}

class User {
  String? id;
  String? fullName;
  String? mobile;
  String? email;
  String? gender;
  String? role;
  String? status;
  String? kycStatus;
  bool? isOnline;
  String? referralCode;
  String? referredBy;
  int? rewardPoints;
  String? lastLoginAt;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  Profile? profile;

  User(
      {this.id,
        this.fullName,
        this.mobile,
        this.email,
        this.gender,
        this.role,
        this.status,
        this.kycStatus,
        this.isOnline,
        this.referralCode,
        this.referredBy,
        this.rewardPoints,
        this.lastLoginAt,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.profile});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['fullName'];
    mobile = json['mobile'];
    email = json['email'];
    gender = json['gender'];
    role = json['role'];
    status = json['status'];
    kycStatus = json['kycStatus'];
    isOnline = json['isOnline'];
    referralCode = json['referralCode'];
    referredBy = json['referredBy'];
    rewardPoints = json['rewardPoints'];
    lastLoginAt = json['lastLoginAt'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    profile =
    json['Profile'] != null ? new Profile.fromJson(json['Profile']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fullName'] = this.fullName;
    data['mobile'] = this.mobile;
    data['email'] = this.email;
    data['gender'] = this.gender;
    data['role'] = this.role;
    data['status'] = this.status;
    data['kycStatus'] = this.kycStatus;
    data['isOnline'] = this.isOnline;
    data['referralCode'] = this.referralCode;
    data['referredBy'] = this.referredBy;
    data['rewardPoints'] = this.rewardPoints;
    data['lastLoginAt'] = this.lastLoginAt;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    if (this.profile != null) {
      data['Profile'] = this.profile!.toJson();
    }
    return data;
  }
}

class Profile {
  String? id;
  String? userId;
  String? gender;
  String? dateOfBirth;
  String? religion;
  String? community;
  String? maritalStatus;
  String? degree;
  String? rollNumber;
  String? schoolName;
  String? schoolAddress;
  String? schoolPinCode;
  String? occupation;
  String? companyName;
  String? income;
  String? aboutMe;
  List<String>? hobbies;
  String? behavior;
  String? expertise;
  String? qualifications;
  String? familyInfo;
  String? selfie;
  List<String>? gallery;
  String? videoUrl;
  String? highestQualification;
  String? designation;
  String? workLocation;
  String? workExperience;
  String? employmentType;
  String? motherTongue;
  String? height;
  String? profileCreatedFor;
  String? country;
  String? state;
  String? currentCity;
  List<String>? interests;
  List<String>? languagesKnown;
  String? dietPreference;
  String? smoking;
  String? drinking;
  int? videoDuration;
  int? completionPercent;
  bool? isVerifiedBadge;
  String? createdAt;
  String? updatedAt;

  Profile(
      {this.id,
        this.userId,
        this.gender,
        this.dateOfBirth,
        this.religion,
        this.community,
        this.maritalStatus,
        this.degree,
        this.rollNumber,
        this.schoolName,
        this.schoolAddress,
        this.schoolPinCode,
        this.occupation,
        this.companyName,
        this.income,
        this.aboutMe,
        this.hobbies,
        this.behavior,
        this.expertise,
        this.qualifications,
        this.familyInfo,
        this.selfie,
        this.gallery,
        this.videoUrl,
        this.highestQualification,
        this.designation,
        this.workLocation,
        this.workExperience,
        this.employmentType,
        this.motherTongue,
        this.height,
        this.profileCreatedFor,
        this.country,
        this.state,
        this.currentCity,
        this.interests,
        this.languagesKnown,
        this.dietPreference,
        this.smoking,
        this.drinking,
        this.videoDuration,
        this.completionPercent,
        this.isVerifiedBadge,
        this.createdAt,
        this.updatedAt});

  Profile.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    gender = json['gender'];
    dateOfBirth = json['dateOfBirth'];
    religion = json['religion'];
    community = json['community'];
    maritalStatus = json['maritalStatus'];
    degree = json['degree'];
    rollNumber = json['rollNumber'];
    schoolName = json['schoolName'];
    schoolAddress = json['schoolAddress'];
    schoolPinCode = json['schoolPinCode'];
    occupation = json['occupation'];
    companyName = json['companyName'];
    income = json['income'];
    aboutMe = json['aboutMe'];
    hobbies = json['hobbies'].cast<String>();
    behavior = json['behavior'];
    expertise = json['expertise'];
    qualifications = json['qualifications'];
    familyInfo = json['familyInfo'];
    selfie = json['selfie'];
    gallery = json['gallery'].cast<String>();
    videoUrl = json['videoUrl'];
    highestQualification = json['highestQualification'];
    designation = json['designation'];
    workLocation = json['workLocation'];
    workExperience = json['workExperience'];
    employmentType = json['employmentType'];
    motherTongue = json['motherTongue'];
    height = json['height'];
    profileCreatedFor = json['profileCreatedFor'];
    country = json['country'];
    state = json['state'];
    currentCity = json['currentCity'];
    interests = json['interests'].cast<String>();
    languagesKnown = json['languagesKnown'].cast<String>();
    dietPreference = json['dietPreference'];
    smoking = json['smoking'];
    drinking = json['drinking'];
    videoDuration = json['videoDuration'];
    completionPercent = json['completionPercent'];
    isVerifiedBadge = json['isVerifiedBadge'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    data['gender'] = this.gender;
    data['dateOfBirth'] = this.dateOfBirth;
    data['religion'] = this.religion;
    data['community'] = this.community;
    data['maritalStatus'] = this.maritalStatus;
    data['degree'] = this.degree;
    data['rollNumber'] = this.rollNumber;
    data['schoolName'] = this.schoolName;
    data['schoolAddress'] = this.schoolAddress;
    data['schoolPinCode'] = this.schoolPinCode;
    data['occupation'] = this.occupation;
    data['companyName'] = this.companyName;
    data['income'] = this.income;
    data['aboutMe'] = this.aboutMe;
    data['hobbies'] = this.hobbies;
    data['behavior'] = this.behavior;
    data['expertise'] = this.expertise;
    data['qualifications'] = this.qualifications;
    data['familyInfo'] = this.familyInfo;
    data['selfie'] = this.selfie;
    data['gallery'] = this.gallery;
    data['videoUrl'] = this.videoUrl;
    data['highestQualification'] = this.highestQualification;
    data['designation'] = this.designation;
    data['workLocation'] = this.workLocation;
    data['workExperience'] = this.workExperience;
    data['employmentType'] = this.employmentType;
    data['motherTongue'] = this.motherTongue;
    data['height'] = this.height;
    data['profileCreatedFor'] = this.profileCreatedFor;
    data['country'] = this.country;
    data['state'] = this.state;
    data['currentCity'] = this.currentCity;
    data['interests'] = this.interests;
    data['languagesKnown'] = this.languagesKnown;
    data['dietPreference'] = this.dietPreference;
    data['smoking'] = this.smoking;
    data['drinking'] = this.drinking;
    data['videoDuration'] = this.videoDuration;
    data['completionPercent'] = this.completionPercent;
    data['isVerifiedBadge'] = this.isVerifiedBadge;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class Category {
  String? id;
  String? name;
  Null? icon;
  String? module;

  Category({this.id, this.name, this.icon, this.module});

  Category.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    icon = json['icon'];
    module = json['module'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['icon'] = this.icon;
    data['module'] = this.module;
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
