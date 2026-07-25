class MarketplaceCategoryResponse {
  bool? success;
  List<CategoryData>? data;

  MarketplaceCategoryResponse({this.success, this.data});

  MarketplaceCategoryResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];

    if (json['data'] != null) {
      data = <CategoryData>[];
      json['data'].forEach((v) {
        data!.add(CategoryData.fromJson(v));
      });
    }
  }
}

class CategoryData {
  String? id;
  String? name;
  String? icon;
  String? module;

  CategoryData({
    this.id,
    this.name,
    this.icon,
    this.module,
  });

  CategoryData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    icon = json['icon'];
    module = json['module'];
  }
}