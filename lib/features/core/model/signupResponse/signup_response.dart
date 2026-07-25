class SignupResponse {
  bool? success;
  String? message;
  Data? data;

  SignupResponse({this.success, this.message, this.data});

  SignupResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? userId;
  String? referralCode;

  Data({this.userId, this.referralCode});

  Data.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    referralCode = json['referralCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this.userId;
    data['referralCode'] = this.referralCode;
    return data;
  }
}
