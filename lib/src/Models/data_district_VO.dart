class ResponseDistrict{
  int code;
  DataDistrictVO data;
  bool status;
  String message;
  ResponseDistrict({ this.code, this.data, this.status, this.message});
  ResponseDistrict.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataDistrictVO.fromJson(json['data']) : null;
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

class DataDistrictVO {
  List<DataDistrictInfoVO> items;
  DataDistrictVO({this.items});
  DataDistrictVO.fromJson(Map<String, dynamic> json) {
    if(json['items'].toString().isEmpty){
    }else{
      if (json['items'] != null) {
        items = new List<DataDistrictInfoVO>();
        json['items'].forEach((v) { items.add(new DataDistrictInfoVO.fromJson(v)); });
      }
    }
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.items != null) {
      data['items'] = this.items.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
class DataDistrictInfoVO {
  int id;
  String name;
  DataDistrictInfoVO({this.id, this.name});
  DataDistrictInfoVO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}