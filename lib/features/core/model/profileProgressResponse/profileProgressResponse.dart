class ProfileProgressResponse {
  bool? success;
  Data? data;

  ProfileProgressResponse({this.success, this.data});

  ProfileProgressResponse.fromJson(Map<String, dynamic> json) {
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
  int? profileStrength;
  String? sectionsCompletedLabel;
  int? completedCount;
  int? pendingCount;
  List<Sections>? sections;

  Data(
      {this.profileStrength,
        this.sectionsCompletedLabel,
        this.completedCount,
        this.pendingCount,
        this.sections});

  Data.fromJson(Map<String, dynamic> json) {
    profileStrength = json['profileStrength'];
    sectionsCompletedLabel = json['sectionsCompletedLabel'];
    completedCount = json['completedCount'];
    pendingCount = json['pendingCount'];
    if (json['sections'] != null) {
      sections = <Sections>[];
      json['sections'].forEach((v) {
        sections!.add(new Sections.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['profileStrength'] = this.profileStrength;
    data['sectionsCompletedLabel'] = this.sectionsCompletedLabel;
    data['completedCount'] = this.completedCount;
    data['pendingCount'] = this.pendingCount;
    if (this.sections != null) {
      data['sections'] = this.sections!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Sections {
  String? id;
  String? title;
  bool? completed;
  String? status;

  Sections({this.id, this.title, this.completed, this.status});

  Sections.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    completed = json['completed'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['completed'] = this.completed;
    data['status'] = this.status;
    return data;
  }
}
