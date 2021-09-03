class ResponseServices{
  int code;
  DataServicesVO data;
  bool status;
  String message;
  ResponseServices({ this.code, this.data, this.status, this.message});
  ResponseServices.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataServicesVO.fromJson(json['data']) : null;
    status = json['status'];
    message = json['message'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    if (this.data != null) {
      data['data'] = this.data.toJson();
    }
    data['status'] = this.status;
    data['message'] = this.message;
    return data;
  }
}

class DataServicesVO {
  int totalPages;
  int currentPage;
  List<DataServicesInfoVO> property;
  DataServicesVO({this.property, this.totalPages, this.currentPage});
  DataServicesVO.fromJson(Map<String, dynamic> json) {
    totalPages = json['totalPages'];
    currentPage = json['currentPage'];
    if(json['property'].toString().isEmpty){
    }else{
      if (json['property'] != null) {
        property = new List<DataServicesInfoVO>();
        json['property'].forEach((v) { property.add(new DataServicesInfoVO.fromJson(v)); });
      }
    }
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['totalPages'] = this.totalPages;
    data['currentPage'] = this.currentPage;
    if (this.property != null) {
      data['property'] = this.property.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DataServicesInfoVO {
  int id;
  String name;
  String description;
  String photoUrl;
  bool hasMachine;
  DataServicesInfoVO({this.id, this.name, this.description, this.photoUrl, this.hasMachine});
  DataServicesInfoVO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    photoUrl = json['photoUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['photoUrl'] = this.photoUrl;
    return data;
  }
}