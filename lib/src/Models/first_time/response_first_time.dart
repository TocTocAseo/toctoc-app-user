import 'package:toc_toc/src/Models/first_time/first_time.dart';

class ResponseFirstTime {
  ResponseFirstTime({
    this.code,
    this.message,
    this.status,
    this.data,});

  ResponseFirstTime.fromJson(dynamic json) {
    code = json['code'];
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? FirstTime.fromJson(json['data']) : null;
  }
  int? code;
  String? message;
  bool? status;
  FirstTime? data;


}