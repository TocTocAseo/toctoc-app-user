class Gifta {
  Gifta({
      this.code, 
      this.message, 
      this.status, 
      this.data,});

  Gifta.fromJson(dynamic json) {
    code = json['code'];
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? DataGift.fromJson(json['data']) : null;
  }
  int? code;
  String? message;
  bool? status;
  DataGift? data;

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

class DataGift {
  DataGift({
      this.totalItems, 
      this.items,});

  DataGift.fromJson(dynamic json) {
    totalItems = json['totalItems'];
    if (json['items'] != null) {
      items = [];
      json['items'].forEach((v) {
        items?.add(Items.fromJson(v));
      });
    }
  }
  int? totalItems;
  List<Items>? items;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalItems'] = totalItems;
    if (items != null) {
      map['items'] = items?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Items {
  Items({
      this.id, 
      this.start, 
      this.end, 
      this.giftProperties,});

  Items.fromJson(dynamic json) {
    id = json['id'];
    start = json['start'];
    end = json['end'];
    giftProperties = json['giftProperties'] != null ? GiftProperties.fromJson(json['giftProperties']) : null;
  }
  int? id;
  int? start;
  int? end;
  GiftProperties? giftProperties;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['start'] = start;
    map['end'] = end;
    if (giftProperties != null) {
      map['giftProperties'] = giftProperties?.toJson();
    }
    return map;
  }

}

class GiftProperties {
  GiftProperties({
      this.id, 
      this.discountPercent, 
      this.name, 
      this.hours, 
      this.giftType, 
      this.machine,});

  GiftProperties.fromJson(dynamic json) {
    id = json['id'];
    discountPercent = json['discountPercent'];
    name = json['name'];
    hours = json['hours'];
    giftType = json['giftType'];
    machine = json['machine'];
  }
  int? id;
  int? discountPercent;
  String? name;
  int? hours;
  String? giftType;
  dynamic machine;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['discountPercent'] = discountPercent;
    map['name'] = name;
    map['hours'] = hours;
    map['giftType'] = giftType;
    map['machine'] = machine;
    return map;
  }

}