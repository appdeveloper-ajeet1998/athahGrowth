class CategoryWiseJobResponse {
  bool? success;
  Data? data;

  CategoryWiseJobResponse({this.success, this.data});

  CategoryWiseJobResponse.fromJson(Map<String, dynamic> json) {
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
  List<Jobs>? jobs;

  Data({this.page, this.total, this.jobs});

  Data.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    total = json['total'];
    if (json['jobs'] != null) {
      jobs = <Jobs>[];
      json['jobs'].forEach((v) {
        jobs!.add(new Jobs.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['page'] = this.page;
    data['total'] = this.total;
    if (this.jobs != null) {
      data['jobs'] = this.jobs!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Jobs {
  String? id;
  String? employerId;
  String? title;
  String? description;
  String? category;
  String? categoryId;
  String? subCategoryId;
  String? companyName;
  String? companyLogo;
  String? jobBanner;
  String? jobType;
  String? location;
  String? state;
  String? city;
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

  Jobs(
      {this.id,
        this.employerId,
        this.title,
        this.description,
        this.category,
        this.categoryId,
        this.subCategoryId,
        this.companyName,
        this.companyLogo,
        this.jobBanner,
        this.jobType,
        this.location,
        this.state,
        this.city,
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

  Jobs.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employerId = json['employerId'];
    title = json['title'];
    description = json['description'];
    category = json['category'];
    categoryId = json['categoryId'];
    subCategoryId = json['subCategoryId'];
    companyName = json['companyName'];
    companyLogo = json['companyLogo'];
    jobBanner = json['jobBanner'];
    jobType = json['jobType'];
    location = json['location'];
    state = json['state'];
    city = json['city'];
    salaryMin = json['salaryMin'];
    salaryMax = json['salaryMax'];
    experienceRequired = json['experienceRequired'];
    skills = List<String>.from(json['skills'] ?? []);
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
    data['categoryId'] = this.categoryId;
    data['subCategoryId'] = this.subCategoryId;
    data['companyName'] = this.companyName;
    data['companyLogo'] = this.companyLogo;
    data['jobBanner'] = this.jobBanner;
    data['jobType'] = this.jobType;
    data['location'] = this.location;
    data['state'] = this.state;
    data['city'] = this.city;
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

  Employer({this.id, this.fullName});

  Employer.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['fullName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fullName'] = this.fullName;
    return data;
  }
}
