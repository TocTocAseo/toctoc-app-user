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
        items?.add(ItemsGift.fromJson(v));
      });
    }
  }
  int? totalItems;
  List<ItemsGift>? items;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalItems'] = totalItems;
    if (items != null) {
      map['items'] = items?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class ItemsGift {
  ItemsGift({
      this.id,
      this.start,
      this.end,
      this.giftProperties,});

  ItemsGift.fromJson(dynamic json) {
    id = json['id'];
    start = json['start'];
    end = json['end'];
    giftProperties = json['giftProperties'] != null ? GiftProperties.fromJson(json['giftProperties']) : null;
  }
  int? id;
  int? start;
  int? end;
  GiftProperties? giftProperties;
  bool? select = true;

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
    machine = json['machine']!= null? Machine.fromJson(json['machine']): null;
  }
  int? id;
  double? discountPercent;
  String? name;
  int? hours;
  String? giftType;
  Machine? machine;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['discountPercent'] = discountPercent;
    map['name'] = name;
    map['hours'] = hours;
    map['giftType'] = giftType;
    if(machine != null){
      map['machine'] = machine?.toJson();
    }
    return map;
  }

}

class Machine {
  int? id;
  String? name;
  String? description;
  String? photoUrl;

  Machine({this.id, this.name, this.description, this.photoUrl});

  Machine.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    photoUrl = json['photoUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['photoUrl'] = this.photoUrl;
    return data;
  }
}