class ResponsePet {
  ResponsePet({
    this.code,
    this.message,
    this.status,
    this.data,});

  ResponsePet.fromJson(dynamic json) {
    code = json['code'];
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  int? code;
  String? message;
  bool? status;
  Data? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = code;
    map['message'] = message;
    map['status'] = status;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}

class Data {
  Data({
    this.totalItems,
    this.items,});

  Data.fromJson(dynamic json) {
    totalItems = json['totalItems'];
    if (json['items'] != null) {
      items = [];
      json['items'].forEach((v) {
        items?.add(DataPetsVO.fromJson(v));
      });
    }
  }
  int? totalItems;
  List<DataPetsVO>? items;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalItems'] = totalItems;
    if (items != null) {
      map['items'] = items?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class DataPetsVO {
  DataPetsVO({
    this.id,
    this.name,
    this.photoUrl,
    this.select});

  DataPetsVO.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    photoUrl = json['photoUrl'];
  }
  int? id;
  String? name;
  String? photoUrl;
  bool? select = false;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['photoUrl'] = photoUrl;
    return map;
  }

}