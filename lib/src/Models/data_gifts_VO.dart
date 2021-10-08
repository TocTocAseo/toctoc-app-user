class ResponseGifts{
  int code;
  DataGiftsVO data;
  bool status;
  String message;
  ResponseGifts({ this.code, this.data, this.status, this.message});
  ResponseGifts.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataGiftsVO.fromJson(json['data']) : null;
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

class DataGiftsVO {
  List<DataGiftsInfoVO> items;
  DataGiftsVO({this.items});
  DataGiftsVO.fromJson(Map<String, dynamic> json) {
    if(json['items'].toString().isEmpty){
    }else{
      if (json['items'] != null) {
        items = new List<DataGiftsInfoVO>();
        json['items'].forEach((v) { items.add(new DataGiftsInfoVO.fromJson(v)); });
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
class DataGiftsInfoVO {
  int id;
  String name;
  DataGiftsInfoVO({this.id, this.name});
  DataGiftsInfoVO.fromJson(Map<String, dynamic> json) {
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