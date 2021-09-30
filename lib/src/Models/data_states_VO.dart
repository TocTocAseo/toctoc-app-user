class ResponseStates{
  int code;
  DataStatesVO data;
  bool status;
  String message;
  ResponseStates({ this.code, this.data, this.status, this.message});
  ResponseStates.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataStatesVO.fromJson(json['data']) : null;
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

class DataStatesVO {
  List<DataStatesInfoVO> items;
  DataStatesVO({this.items});
  DataStatesVO.fromJson(Map<String, dynamic> json) {
    if(json['items'].toString().isEmpty){
    }else{
      if (json['items'] != null) {
        items = new List<DataStatesInfoVO>();
        json['items'].forEach((v) { items.add(new DataStatesInfoVO.fromJson(v)); });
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
class DataStatesInfoVO {
  int id;
  String name;
  DataStatesInfoVO({this.id, this.name});
  DataStatesInfoVO.fromJson(Map<String, dynamic> json) {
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