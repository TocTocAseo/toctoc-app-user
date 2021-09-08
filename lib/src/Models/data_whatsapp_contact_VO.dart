class ResponseWhatsApp{
  int code;
  DataWhatsAppVO data;
  bool status;
  String message;
  ResponseWhatsApp({ this.code, this.data, this.status, this.message});
  ResponseWhatsApp.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataWhatsAppVO.fromJson(json['data']) : null;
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

class DataWhatsAppVO {
  List<DataWhatsAppInfoVO> items;
  DataWhatsAppVO({this.items});
  DataWhatsAppVO.fromJson(Map<String, dynamic> json) {
    if(json['items'].toString().isEmpty){
    }else{
      if (json['items'] != null) {
        items = new List<DataWhatsAppInfoVO>();
        json['items'].forEach((v) { items.add(new DataWhatsAppInfoVO.fromJson(v)); });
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

class DataWhatsAppInfoVO {
  String phoneNumber;
  DataWhatsAppInfoVO({this.phoneNumber});
  DataWhatsAppInfoVO.fromJson(Map<String, dynamic> json) {
    phoneNumber = json['phoneNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['phoneNumber'] = this.phoneNumber;
    return data;
  }
}