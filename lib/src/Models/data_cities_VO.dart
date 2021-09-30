class ResponseCities{
  int code;
  DataCitiesVO data;
  bool status;
  String message;
  ResponseCities({ this.code, this.data, this.status, this.message});
  ResponseCities.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataCitiesVO.fromJson(json['data']) : null;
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

class DataCitiesVO {
  List<DataCitiesInfoVO> items;
  DataCitiesVO({this.items});
  DataCitiesVO.fromJson(Map<String, dynamic> json) {
    if(json['items'].toString().isEmpty){
    }else{
      if (json['items'] != null) {
        items = new List<DataCitiesInfoVO>();
        json['items'].forEach((v) { items.add(new DataCitiesInfoVO.fromJson(v)); });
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
class DataCitiesInfoVO {
  int id;
  String name;
  DataCitiesInfoVO({this.id, this.name});
  DataCitiesInfoVO.fromJson(Map<String, dynamic> json) {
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