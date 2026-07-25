class CreatePaymentResponse {
  bool? success;
  CreateData? data;

  CreatePaymentResponse({this.success, this.data});

  CreatePaymentResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new CreateData.fromJson(json['data']) : null;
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

class CreateData {
  String? paymentId;
  String? gatewayOrderId;
  int? amount;
  int? discount;

  CreateData({this.paymentId, this.gatewayOrderId, this.amount, this.discount});

  CreateData.fromJson(Map<String, dynamic> json) {
    paymentId = json['paymentId'];
    gatewayOrderId = json['gatewayOrderId'];
    amount = json['amount'];
    discount = json['discount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['paymentId'] = this.paymentId;
    data['gatewayOrderId'] = this.gatewayOrderId;
    data['amount'] = this.amount;
    data['discount'] = this.discount;
    return data;
  }
}
