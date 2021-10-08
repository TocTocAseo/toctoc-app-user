class ResponseDefault{
  int? code;
  bool? status;
  String? message;
  ResponseDefault({ this.code, this.status, this.message});
  ResponseDefault.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    status = json['status'];
    message = json['message'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    data['status'] = this.status;
    data['message'] = this.message;
    return data;
  }
}