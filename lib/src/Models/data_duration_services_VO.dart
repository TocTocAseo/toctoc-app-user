class ResponseDurationServices{
  int? code;
  DataDurationServicesVO? data;
  bool? status;
  String? message;
  ResponseDurationServices({ this.code, this.data, this.status, this.message});
  ResponseDurationServices.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataDurationServicesVO.fromJson(json['data']) : null;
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

class DataDurationServicesVO {
  int? totalPages;
  int? currentPage;
  List<DataDurationServicesInfoVO>? items;
  DataDurationServicesVO({this.items, this.totalPages, this.currentPage});
  DataDurationServicesVO.fromJson(Map<String, dynamic> json) {
    totalPages = json['totalPages'];
    currentPage = json['currentPage'];
    if(json['items'].toString().isEmpty){
    }else{
      if (json['items'] != null) {
        items = [];
        json['items'].forEach((v) { items!.add(new DataDurationServicesInfoVO.fromJson(v)); });
      }
    }
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['totalPages'] = this.totalPages;
    data['currentPage'] = this.currentPage;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DataDurationServicesInfoVO {
  int? id;
  DataServiceList? serviceType;
  String? price;
  bool? select = false;
  String? description;


  DataDurationServicesInfoVO({this.id, this.serviceType, this.price, this.select,this.description});
  DataDurationServicesInfoVO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    description = json['description'];
    serviceType = json["serviceType"] != null?DataServiceList.fromJson(json['serviceType']) : null;
    price = json['price'].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['description'] = this.description;
    if(serviceType !=null){
      data['serviceType'] = this.serviceType?.toJson();
    }
    data['price'] = this.price;
    return data;
  }
}
class DataServiceList {
  int? id;
  String? name;
  int? hours;

  DataServiceList ({this.id, this.name, this.hours});
  DataServiceList.fromJson(Map <String, dynamic> json){
    id = json['id'];
    name = json['name'];
    hours = json['hours'];
  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['hours'] = hours;
    return data;
  }
}