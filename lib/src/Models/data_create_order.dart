class DataCreateOrder {
  DataCreateOrder({
      this.code, 
      this.message, 
      this.status, 
      this.data,});

  DataCreateOrder.fromJson(dynamic json) {
    code = json['code'];
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? DataOrder.fromJson(json['data']) : null;
  }
  int? code;
  String? message;
  bool? status;
  DataOrder? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = code;
    map['message'] = message;
    map['status'] = status;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}

class DataOrder {
  DataOrder({
      this.orderId,});

  DataOrder.fromJson(dynamic json) {
    orderId = json['orderId'];
  }
  int? orderId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['orderId'] = orderId;
    return map;
  }

}