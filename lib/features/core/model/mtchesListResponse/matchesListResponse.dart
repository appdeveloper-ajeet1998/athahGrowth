class MatchetListResponse {
  bool? success;
  Data? data;

  MatchetListResponse({this.success, this.data});

  MatchetListResponse.fromJson(Map<String, dynamic> json) {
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
  int? page;
  int? total;
  List<Matches>? matches;

  Data({this.page, this.total, this.matches});

  Data.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    total = json['total'];
    if (json['matches'] != null) {
      matches = <Matches>[];
      json['matches'].forEach((v) {
        matches!.add(new Matches.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['page'] = this.page;
    data['total'] = this.total;
    if (this.matches != null) {
      data['matches'] = this.matches!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Matches {
  String? id;
  String? fullName;
  String? mobile;
  bool? isOnline;
  String? kycStatus;
  Profile? profile;

  Matches(
      {this.id, this.fullName,this.mobile, this.isOnline, this.kycStatus, this.profile});

  Matches.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['fullName'];
    mobile = json['mobile'];
    isOnline = json['isOnline'];
    kycStatus = json['kycStatus'];
    profile =
    json['Profile'] != null ? new Profile.fromJson(json['Profile']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fullName'] = this.fullName;
    data['mobile'] = this.mobile;
    data['isOnline'] = this.isOnline;
    data['kycStatus'] = this.kycStatus;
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
    currentCity = json['currentCity'];
    interests = List<String>.from(json['interests'] ?? []);
    languagesKnown=List<String>.from(json['languagesKnown'] ?? []);
    dietPreference = json['dietPreference'];
    smoking = json['smoking'];
    drinking = json['drinking'];
    videoDuration = json['videoDuration'] ?? 0;
    completionPercent = json['completionPercent'] ?? 0;
    isVerifiedBadge = json['isVerifiedBadge'] ?? false;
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
