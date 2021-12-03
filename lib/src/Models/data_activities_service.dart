class ActivitiesService {
  ActivitiesService({
      this.code, 
      this.message, 
      this.status, 
      this.data,});

  ActivitiesService.fromJson(dynamic json) {
    code = json['code'];
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? DataActivity.fromJson(json['data']) : null;
  }
  int? code;
  String? message;
  bool? status;
  DataActivity? data;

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

class DataActivity {
  DataActivity({
      this.totalItems, 
      this.items,});

  DataActivity.fromJson(dynamic json) {
    totalItems = json['totalItems'];
    if (json['items'] != null) {
      items = [];
      json['items'].forEach((v) {
        items?.add(ItemsActivity.fromJson(v));
      });
    }
  }
  int? totalItems;
  List<ItemsActivity>? items;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalItems'] = totalItems;
    if (items != null) {
      map['items'] = items?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class ItemsActivity {
  ItemsActivity({
      this.id, 
      this.activity,});

  ItemsActivity.fromJson(dynamic json) {
    id = json['id'];
    activity = json['activity'] != null ? Activity.fromJson(json['activity']) : null;
  }
  int? id;
  Activity? activity;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    if (activity != null) {
      map['activity'] = activity?.toJson();
    }
    return map;
  }

}

class Activity {
  Activity({
      this.id, 
      this.name, 
      this.description, 
      this.items, 
      this.exceptions,
      this.hours,
      this.price,
      this.photoUrl, 
      this.icon, 
      this.itemsDescription,});

  Activity.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    items = json['items'];
    exceptions = json['exceptions'];
    hours = json['hours'];
    price = json['price'];
    photoUrl = json['photoUrl'];
    icon = json['icon'];
    if (json['itemsDescription'] != null) {
      itemsDescription = [];
      json['itemsDescription'].forEach((v) {
        itemsDescription?.add(ItemsDescriptionActivities.fromJson(v));
      });
    }
  }
  int? id;
  String? name;
  String? description;
  dynamic items;
  String? exceptions;
  int? hours;
  int? price;
  String? photoUrl;
  String? icon;
  List<ItemsDescriptionActivities>? itemsDescription;
  bool select =false;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['description'] = description;
    map['items'] = items;
    map['exceptions'] = exceptions;
    map['hours'] = hours;
    map['price'] = price;
    map['photoUrl'] = photoUrl;
    map['icon'] = icon;
    if (itemsDescription != null) {
      map['itemsDescription'] = itemsDescription?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class ItemsDescriptionActivities {
  ItemsDescriptionActivities({
      this.id, 
      this.name,});

  ItemsDescriptionActivities.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
  }
  int? id;
  String? name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    return map;
  }

}