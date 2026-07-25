class StateResponse {
  bool? success;
  int? count;
  List<String>? data;

  StateResponse({this.success, this.count, this.data});

  StateResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    count = json['count'];
    data = json['data'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['count'] = this.count;
    data['data'] = this.data;
    return data;
  }
}
