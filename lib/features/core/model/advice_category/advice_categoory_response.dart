class AdviceCategoryResponse {
  bool? success;
  List<Data>? data;

  AdviceCategoryResponse({this.success, this.data});

  AdviceCategoryResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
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

class Data {
  String? id;
  String? name;
  String? module;
  String? icon;
  bool? isActive;
  bool? showOnHomepage;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
        this.name,
        this.module,
        this.icon,
        this.isActive,
        this.showOnHomepage,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    module = json['module'];
    icon = json['icon'];
    isActive = json['isActive'];
    showOnHomepage = json['showOnHomepage'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['module'] = this.module;
    data['icon'] = this.icon;
    data['isActive'] = this.isActive;
    data['showOnHomepage'] = this.showOnHomepage;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
