class ProductResponse {
  bool? success;
  ProductData? data;

  ProductResponse({this.success, this.data});

  ProductResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null
        ? ProductData.fromJson(json['data'])
        : null;
  }
}

class ProductData {
  int? page;
  int? total;
  List<Product>? products;

  ProductData({
    this.page,
    this.total,
    this.products,
  });

  ProductData.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    total = json['total'];

    if (json['products'] != null) {
      products = <Product>[];

      json['products'].forEach((v) {
        products!.add(Product.fromJson(v));
      });
    }
  }
}

class Product {
  String? id;
  String? title;
  String? description;
  String? short_description;
  String? price;
  String? state;
  String? city;
  String? location;
  String? videoUrl;
  List<dynamic>? images;
  Seller? seller;

  Product({
    this.id,
    this.title,
    this.description,
    this.short_description,
    this.price,
    this.state,
    this.city,
    this.location,
    this.videoUrl,
    this.images,
    this.seller,
  });

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    short_description = json['short_description'];
    price = json['price'];
    state = json['state'];
    city = json['city'];
    location = json['location'];
    videoUrl = json['videoUrl'];

    images = json['images'];

    seller = json['seller'] != null
        ? Seller.fromJson(json['seller'])
        : null;
  }
}

class Seller {
  String? id;
  String? fullName;
  String? mobile;

  Seller({
    this.id,
    this.fullName,
    this.mobile,
  });

  Seller.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['fullName'];
    mobile = json['mobile'];
  }
}