class AppliedJobResponse {
  bool? success;
  List<AppliedJob>? data;

  AppliedJobResponse({this.success, this.data});

  AppliedJobResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <AppliedJob>[];
      json['data'].forEach((v) {
        data!.add(new AppliedJob.fromJson(v));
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

class AppliedJob {
  String? id;
  String? jobId;
  String? userId;
  String? coverNote;
  String? resumeUrl;
  String? status;
  String? createdAt;
  String? updatedAt;
  Job? job;

  AppliedJob(
      {this.id,
        this.jobId,
        this.userId,
        this.coverNote,
        this.resumeUrl,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.job});

  AppliedJob.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    jobId = json['jobId'];
    userId = json['userId'];
    coverNote = json['coverNote'];
    resumeUrl = json['resumeUrl'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    job = json['Job'] != null ? new Job.fromJson(json['Job']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['jobId'] = this.jobId;
    data['userId'] = this.userId;
    data['coverNote'] = this.coverNote;
    data['resumeUrl'] = this.resumeUrl;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.job != null) {
      data['Job'] = this.job!.toJson();
    }
    return data;
  }
}

class Job {
  String? id;
  String? employerId;
  String? title;
  String? description;
  String? category;
  String? state;
  String? city;
  String? categoryId;
  String? subCategoryId;
  String? companyName;
  String? companyLogo;
  String? jobBanner;
  String? jobType;
  String? location;
  int? salaryMin;
  int? salaryMax;
  String? experienceRequired;
  List<String>? skills;
  String? qualification;
  int? vacancyCount;
  String? applicationDeadline;
  bool? isFeatured;
  bool? isActive;
  String? status;
  String? createdAt;
  String? updatedAt;
  Employer? employer;

  Job(
      {this.id,
        this.employerId,
        this.title,
        this.description,
        this.category,
        this.state,
        this.city,
        this.categoryId,
        this.subCategoryId,
        this.companyName,
        this.companyLogo,
        this.jobBanner,
        this.jobType,
        this.location,
        this.salaryMin,
        this.salaryMax,
        this.experienceRequired,
        this.skills,
        this.qualification,
        this.vacancyCount,
        this.applicationDeadline,
        this.isFeatured,
        this.isActive,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.employer});

  Job.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employerId = json['employerId'];
    title = json['title'];
    description = json['description'];
    category = json['category'];
    state = json['state'];
    city = json['city'];
    categoryId = json['categoryId'];
    subCategoryId = json['subCategoryId'];
    companyName = json['companyName'];
    companyLogo = json['companyLogo'];
    jobBanner = json['jobBanner'];
    jobType = json['jobType'];
    location = json['location'];
    salaryMin = json['salaryMin'];
    salaryMax = json['salaryMax'];
    experienceRequired = json['experienceRequired'];
    skills = json['skills'].cast<String>();
    qualification = json['qualification'];
    vacancyCount = json['vacancyCount'];
    applicationDeadline = json['applicationDeadline'];
    isFeatured = json['isFeatured'];
    isActive = json['isActive'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    employer = json['employer'] != null
        ? new Employer.fromJson(json['employer'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['employerId'] = this.employerId;
    data['title'] = this.title;
    data['description'] = this.description;
    data['category'] = this.category;
    data['state'] = this.state;
    data['city'] = this.city;
    data['categoryId'] = this.categoryId;
    data['subCategoryId'] = this.subCategoryId;
    data['companyName'] = this.companyName;
    data['companyLogo'] = this.companyLogo;
    data['jobBanner'] = this.jobBanner;
    data['jobType'] = this.jobType;
    data['location'] = this.location;
    data['salaryMin'] = this.salaryMin;
    data['salaryMax'] = this.salaryMax;
    data['experienceRequired'] = this.experienceRequired;
    data['skills'] = this.skills;
    data['qualification'] = this.qualification;
    data['vacancyCount'] = this.vacancyCount;
    data['applicationDeadline'] = this.applicationDeadline;
    data['isFeatured'] = this.isFeatured;
    data['isActive'] = this.isActive;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.employer != null) {
      data['employer'] = this.employer!.toJson();
    }
    return data;
  }
}

class Employer {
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

  Employer(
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

  Employer.fromJson(Map<String, dynamic> json) {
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
    gallery = List<String>.from(json['gallery'] ?? []);
    behavior = json['behavior'];
    expertise = json['expertise'];
    qualifications = json['qualifications'];
    familyInfo = json['familyInfo'];
    selfie = json['selfie'];
    hobbies = List<String>.from(json['hobbies'] ?? []);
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
    languagesKnown=List<String>.from(json['languagesKnown'] ?? []);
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
