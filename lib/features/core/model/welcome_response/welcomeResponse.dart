class WelcomeResponse {
  bool? success;
  List<ListData>? data;

  WelcomeResponse({this.success, this.data});

  WelcomeResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <ListData>[];
      json['data'].forEach((v) {
        data!.add(new ListData.fromJson(v));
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

class ListData {
  String? id;
  String? title;
  String? description;
  String? imageUrl;
  String? linkUrl;
  int? position;
  bool? isActive;
  String? createdAt;
  String? updatedAt;

  ListData(
      {this.id,
        this.title,
        this.description,
        this.imageUrl,
        this.linkUrl,
        this.position,
        this.isActive,
        this.createdAt,
        this.updatedAt});

  ListData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    imageUrl = json['imageUrl'];
    linkUrl = json['linkUrl'];
    position = json['position'];
    isActive = json['isActive'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['imageUrl'] = this.imageUrl;
    data['linkUrl'] = this.linkUrl;
    data['position'] = this.position;
    data['isActive'] = this.isActive;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
