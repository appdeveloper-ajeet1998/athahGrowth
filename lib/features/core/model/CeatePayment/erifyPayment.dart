class VerifyPaymentPaymentResponse {
  bool? success;
  String? message;
  VerifyData? data;

  VerifyPaymentPaymentResponse({this.success, this.message, this.data});

  VerifyPaymentPaymentResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? new VerifyData.fromJson(json['data']) : null;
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

class VerifyData {
  String? invoiceNumber;

  VerifyData({this.invoiceNumber});

  VerifyData.fromJson(Map<String, dynamic> json) {
    invoiceNumber = json['invoiceNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['invoiceNumber'] = this.invoiceNumber;
    return data;
  }
}
