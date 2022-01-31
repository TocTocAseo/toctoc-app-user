import '../data_user_VO.dart';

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
    data = json['data'] != null ? DataUserVO.fromJson(json['data']) : null;
  }
  int? code;
  String? message;
  bool? status;
  DataUserVO? data;

}