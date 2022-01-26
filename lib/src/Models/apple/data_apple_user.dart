class ResponseApple {
  ResponseApple({
    this.code,
    this.message,
    this.status,
    this.data,});

  ResponseApple.fromJson(dynamic json) {
    code = json['code'];
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? DataApple.fromJson(json['data']) : null;
  }
  int? code;
  String? message;
  bool? status;
  DataApple? data;

}
class DataApple {
  DataApple({
    this.name,
    this.email,});

  DataApple.fromJson(dynamic json) {
    name = json['name'];
    email = json['email'];
  }
  int? name;
  String? email;

}