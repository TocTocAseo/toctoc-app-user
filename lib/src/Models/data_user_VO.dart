
class ResponseLogin{
  int? code;
  DataUserVO? data;
  bool? status;
  String? message;
  ResponseLogin({ this.code, this.data, this.status, this.message});
  ResponseLogin.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataUserVO.fromJson(json['data']) : null;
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

class DataUserVO {
  DataUserInfoVO? user;
  String? authToken;
  DataUserVO({this.user, this.authToken});
  DataUserVO.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? new DataUserInfoVO.fromJson(json['user']) : null;
    authToken = json['authToken'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    data['authToken'] = this.authToken;
    return data;
  }
}

class DataUserInfoVO {
  String? id;
  String? fullname;
  String? email;
  String? photoUrl = '';
  String? phoneNumber;
  String? type;
  DataUserInfoVO({this.id, this.fullname, this.email, this.photoUrl, this.phoneNumber, this.type});
  DataUserInfoVO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullname = json['fullname'];
    email = json['email'];
    photoUrl = json['photoUrl']??'';
    phoneNumber = json['phoneNumber'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fullname'] = this.fullname;
    data['email'] = this.email;
    data['photoUrl'] = this.photoUrl;
    data['phoneNumber'] = this.phoneNumber;
    data['type'] = this.type;
    return data;
  }

}