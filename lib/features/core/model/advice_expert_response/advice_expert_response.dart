class AdviceExpertResponse {
  bool? success;
  List<ExpertData>? data;

  AdviceExpertResponse({this.success, this.data});

  AdviceExpertResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <ExpertData>[];
      json['data'].forEach((v) {
        data!.add(new ExpertData.fromJson(v));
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

class ExpertData {
  String? id;
  String? userId;
  String? category;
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

  ExpertData(
      {this.id,
        this.userId,
        this.category,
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

  ExpertData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    category = json['category'];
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
  String? id;
  String? fullName;
  String? mobile;
  String? email;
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
    hobbies = List<String>.from(json['hobbies'] ?? []);
    behavior = json['behavior'];
    expertise = json['expertise'];
    qualifications = json['qualifications'];
    familyInfo = json['familyInfo'];
    selfie = json['selfie'];
    gallery = List<String>.from(json['gallery'] ?? []);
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
    interests = List<String>.from(json['interests'] ?? []);
    languagesKnown = List<String>.from(json['languagesKnown'] ?? []);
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
