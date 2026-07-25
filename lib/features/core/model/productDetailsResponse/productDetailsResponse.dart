class ProductDetailsResponse {
  bool? success;
  ProductDetails? data;

  ProductDetailsResponse({this.success, this.data});

  ProductDetailsResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new ProductDetails.fromJson(json['data']) : null;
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

class ProductDetails {
  ProductData? product;


  ProductDetails({this.product});

  ProductDetails.fromJson(Map<String, dynamic> json) {
    product =
    json['product'] != null ? new ProductData.fromJson(json['product']) : null;

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.product != null) {
      data['product'] = this.product!.toJson();
    }
    return data;
  }
}

class ProductData {
  String? id;
  String? sellerId;
  String? title;
  String? description;
  String? short_description;
  String? state;
  String? city;
  String? price;
  String? categoryId;
  String? subCategoryId;
  List<String>? images;
  String? videoUrl;
  int? videoDuration;
  String? location;
  String? status;
  String? createdAt;
  String? updatedAt;
  Seller? seller;
  Category? category;

  ProductData(
      {this.id,
        this.sellerId,
        this.title,
        this.description,
        this.short_description,
        this.state,
        this.city,
        this.price,
        this.categoryId,
        this.subCategoryId,
        this.images,
        this.videoUrl,
        this.videoDuration,
        this.location,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.seller,
        this.category});

  ProductData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sellerId = json['sellerId'];
    title = json['title'];
    description = json['description'];
    short_description = json['short_description'];
    state = json['state'];
    city = json['city'];
    price = json['price'];
    categoryId = json['categoryId'];
    subCategoryId = json['subCategoryId'];
    images = json['images'].cast<String>();
    videoUrl = json['videoUrl'];
    videoDuration = json['videoDuration'];
    location = json['location'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    seller =
    json['seller'] != null ? new Seller.fromJson(json['seller']) : null;
    category = json['Category'] != null
        ? new Category.fromJson(json['Category'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['sellerId'] = this.sellerId;
    data['title'] = this.title;
    data['description'] = this.description;
    data['short_description'] = this.short_description;
    data['state'] = this.state;
    data['city'] = this.city;
    data['price'] = this.price;
    data['categoryId'] = this.categoryId;
    data['subCategoryId'] = this.subCategoryId;
    data['images'] = this.images;
    data['videoUrl'] = this.videoUrl;
    data['videoDuration'] = this.videoDuration;
    data['location'] = this.location;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.seller != null) {
      data['seller'] = this.seller!.toJson();
    }
    if (this.category != null) {
      data['Category'] = this.category!.toJson();
    }
    return data;
  }
}

class Seller {
  String? id;
  String? fullName;
  String? mobile;

  Seller({this.id, this.fullName, this.mobile});

  Seller.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['fullName'];
    mobile = json['mobile'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fullName'] = this.fullName;
    data['mobile'] = this.mobile;
    return data;
  }
}

class Category {
  String? id;
  String? name;
  String? module;
  String? icon;
  bool? isActive;
  bool? showOnHomepage;
  String? createdAt;
  String? updatedAt;

  Category(
      {this.id,
        this.name,
        this.module,
        this.icon,
        this.isActive,
        this.showOnHomepage,
        this.createdAt,
        this.updatedAt});

  Category.fromJson(Map<String, dynamic> json) {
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
