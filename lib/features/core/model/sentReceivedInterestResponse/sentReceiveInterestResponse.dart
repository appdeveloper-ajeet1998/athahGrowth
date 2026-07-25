class SentReceivedInterestResponse {
  bool? success;
  Data? data;

  SentReceivedInterestResponse({this.success, this.data});

  SentReceivedInterestResponse.fromJson(Map<String, dynamic> json) {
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
  List<Received>? received;
  List<Sent>? sent;

  Data({this.received, this.sent});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['received'] != null) {
      received = <Received>[];
      json['received'].forEach((v) {
        received!.add(new Received.fromJson(v));
      });
    }
    if (json['sent'] != null) {
      sent = <Sent>[];
      json['sent'].forEach((v) {
        sent!.add(new Sent.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.received != null) {
      data['received'] = this.received!.map((v) => v.toJson()).toList();
    }
    if (this.sent != null) {
      data['sent'] = this.sent!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Received {
  String? id;
  String? fromUserId;
  String? toUserId;
  String? type;
  String? status;
  String? createdAt;
  String? updatedAt;
  FromUser? fromUser;

  Received(
      {this.id,
        this.fromUserId,
        this.toUserId,
        this.type,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.fromUser});

  Received.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fromUserId = json['fromUserId'];
    toUserId = json['toUserId'];
    type = json['type'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    fromUser = json['fromUser'] != null
        ? new FromUser.fromJson(json['fromUser'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fromUserId'] = this.fromUserId;
    data['toUserId'] = this.toUserId;
    data['type'] = this.type;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.fromUser != null) {
      data['fromUser'] = this.fromUser!.toJson();
    }
    return data;
  }
}

class FromUser {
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

  FromUser(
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

  FromUser.fromJson(Map<String, dynamic> json) {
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

class Sent {
  String? id;
  String? fromUserId;
  String? toUserId;
  String? type;
  String? status;
  String? createdAt;
  String? updatedAt;
  FromUser? toUser;

  Sent(
      {this.id,
        this.fromUserId,
        this.toUserId,
        this.type,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.toUser});

  Sent.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fromUserId = json['fromUserId'];
    toUserId = json['toUserId'];
    type = json['type'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    toUser =
    json['toUser'] != null ? new FromUser.fromJson(json['toUser']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fromUserId'] = this.fromUserId;
    data['toUserId'] = this.toUserId;
    data['type'] = this.type;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.toUser != null) {
      data['toUser'] = this.toUser!.toJson();
    }
    return data;
  }
}

class UserProfile {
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

  UserProfile(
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

  UserProfile.fromJson(Map<String, dynamic> json) {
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
