class ResponseAreasService{
  int code;
  DataAreasServiceVO data;
  bool status;
  String message;
  ResponseAreasService({ this.code, this.data, this.status, this.message});
  ResponseAreasService.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataAreasServiceVO.fromJson(json['data']) : null;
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

class DataAreasServiceVO {
  List<DataAreasServiceInfoVO> items;
  DataAreasServiceVO({this.items});
  DataAreasServiceVO.fromJson(Map<String, dynamic> json) {
    if(json['items'].toString().isEmpty){
    }else{
      if (json['items'] != null) {
        items = new List<DataAreasServiceInfoVO>();
        json['items'].forEach((v) { items.add(new DataAreasServiceInfoVO.fromJson(v)); });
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

class DataAreasServiceInfoVO {
  int id;
  List<DataAreasServiceInfoAreaVO> primaryArea;
  List<DataAreasServiceInfoAreaVO> secondaryArea;
  DataAreasServiceInfoVO({this.id,this.primaryArea});
  DataAreasServiceInfoVO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    if(json['primaryArea'].toString().isEmpty){
    }else{
      if (json['primaryArea'] != null) {
        primaryArea = new List<DataAreasServiceInfoAreaVO>();
        json['primaryArea'].forEach((v) { primaryArea.add(new DataAreasServiceInfoAreaVO.fromJson(v)); });
      }
    }
    if(json['secondaryArea'].toString().isEmpty){
    }else{
      if (json['secondaryArea'] != null) {
        secondaryArea = new List<DataAreasServiceInfoAreaVO>();
        json['secondaryArea'].forEach((v) { secondaryArea.add(new DataAreasServiceInfoAreaVO.fromJson(v)); });
      }
    }
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    if (this.primaryArea != null) {
      data['primaryArea'] = this.primaryArea.map((v) => v.toJson()).toList();
    }
    if (this.secondaryArea != null) {
      data['secondaryArea'] = this.secondaryArea.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DataAreasServiceInfoAreaVO {
  int id;
  DataAreasServiceInfoAreaDetailVO area;
  DataAreasServiceInfoAreaVO({this.id, this.area});
  DataAreasServiceInfoAreaVO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    area = json['area'] != null ? new DataAreasServiceInfoAreaDetailVO.fromJson(json['area']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    if (this.area != null) {
      data['area'] = this.area.toJson();
    }
    return data;
  }
}

class DataAreasServiceInfoAreaDetailVO {
  String name;
  String description;
  String aditionalText;
  String photoUrl;
  String icon;
  String value;
  int quantity;
  int quantityUpdate = 1;
  bool select = false;
  DataAreasServiceInfoAreaDetailVO({this.name, this.description, this.aditionalText, this.photoUrl, this.icon, this.quantity, this.value, this.select});
  DataAreasServiceInfoAreaDetailVO.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    description = json['description'];
    aditionalText = json['aditionalText'];
    photoUrl = json['photoUrl'];
    icon = json['icon'];
    value = json['value'].toString();
    quantity = json['quantity'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['description'] = this.description;
    data['aditionalText'] = this.aditionalText;
    data['photoUrl'] = this.photoUrl;
    data['icon'] = this.icon;
    data['value'] = this.value;
    data['quantity'] = this.quantity;
    return data;
  }
}