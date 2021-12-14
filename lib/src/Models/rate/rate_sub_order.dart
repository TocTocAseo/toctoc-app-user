class RateSubOrder {
  RateSubOrder({
      this.code, 
      this.message, 
      this.status,});

  RateSubOrder.fromJson(dynamic json) {
    code = json['code'];
    message = json['message'];
    status = json['status'];
  }
  int? code;
  String? message;
  bool? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = code;
    map['message'] = message;
    map['status'] = status;
    return map;
  }

}