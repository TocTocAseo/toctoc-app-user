class ResponseVerifyCode{
  int? code;
  DataVerifyCodeVO? data;
  bool? status;
  String? message;
  ResponseVerifyCode({ this.code, this.data, this.status, this.message});
  ResponseVerifyCode.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataVerifyCodeVO.fromJson(json['data']) : null;
    status = json['status'];
    message = json['message'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = this.status;
    data['message'] = this.message;
    return data;
  }
}

class DataVerifyCodeVO {
  String? authToken;
  DataVerifyCodeVO({this.authToken});

  DataVerifyCodeVO.fromJson(Map<String, dynamic> json) {
    authToken = json['authToken'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['authToken'] = this.authToken;
    return data;
  }
}

