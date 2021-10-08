class ResponseMachines{
  int code;
  DataMachinesVO data;
  bool status;
  String message;
  ResponseMachines({ this.code, this.data, this.status, this.message});
  ResponseMachines.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataMachinesVO.fromJson(json['data']) : null;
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

class DataMachinesVO {
  List<DataMachinesInfoVO> items;
  DataMachinesVO({this.items});
  DataMachinesVO.fromJson(Map<String, dynamic> json) {
    if(json['items'].toString().isEmpty){
    }else{
      if (json['items'] != null) {
        items = new List<DataMachinesInfoVO>();
        json['items'].forEach((v) { items.add(new DataMachinesInfoVO.fromJson(v)); });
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
class DataMachinesInfoVO {
  int id;
  String name;
  String description;
  String aditionalText;
  String price;
  String photoUrl;
  DataMachinesInfoVO({this.id, this.name, this.description, this.aditionalText, this.price, this.photoUrl});
  DataMachinesInfoVO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    aditionalText = json['aditionalText'];
    price = json['price'];
    photoUrl = json['photoUrl'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['aditionalText'] = this.aditionalText;
    data['price'] = this.price;
    data['photoUrl'] = this.photoUrl;
    return data;
  }
}