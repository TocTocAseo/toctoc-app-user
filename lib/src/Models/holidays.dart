class Holidays {
  Holidays({
      this.code, 
      this.message, 
      this.status, 
      this.data,});

  Holidays.fromJson(dynamic json) {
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
        items?.add(HolidaysItems.fromJson(v));
      });
    }
  }
  int? totalItems;
  List<HolidaysItems>? items;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalItems'] = totalItems;
    if (items != null) {
      map['items'] = items?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class HolidaysItems {
  HolidaysItems({
      this.id, 
      this.holiday,});

  HolidaysItems.fromJson(dynamic json) {
    id = json['id'];
    holiday = json['holiday'];
  }
  int? id;
  String? holiday;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['holiday'] = holiday;
    return map;
  }

}