class ResponseAccessToken{
  int? code;
  DataAccessTokenVO? data;
  bool? status;
  String? message;
  ResponseAccessToken({ this.code, this.data, this.status, this.message});
  ResponseAccessToken.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataAccessTokenVO.fromJson(json['data']) : null;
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

class DataAccessTokenVO {
  String? accessToken;
  DataAccessTokenVO({this.accessToken});
  DataAccessTokenVO.fromJson(Map<String, dynamic> json) {
    accessToken = json['accessToken'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['accessToken'] = this.accessToken;
    return data;
  }
}