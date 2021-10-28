class ResponseAreasService {
  ResponseAreasService({
      this.code, 
      this.message, 
      this.status, 
      this.data,});

  ResponseAreasService.fromJson(dynamic json) {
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
      this.price, 
      this.propertyServiceArea,});

  Items.fromJson(dynamic json) {
    id = json['id'];
    price = json['price'];
    if (json['propertyServiceArea'] != null) {
      propertyServiceArea = [];
      json['propertyServiceArea'].forEach((v) {
        propertyServiceArea?.add(PropertyServiceArea.fromJson(v));
      });
    }
  }
  int? id;
  int? price;
  List<PropertyServiceArea>? propertyServiceArea;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['price'] = price;
    if (propertyServiceArea != null) {
      map['propertyServiceArea'] = propertyServiceArea?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class PropertyServiceArea {
  PropertyServiceArea({
      this.id, 
      this.area,});

  PropertyServiceArea.fromJson(dynamic json) {
    id = json['id'];
    area = json['area'] != null ? Area.fromJson(json['area']) : null;
  }
  int? id;
  Area? area;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    if (area != null) {
      map['area'] = area?.toJson();
    }
    return map;
  }

}

class Area {
  Area({
      this.name, 
      this.description, 
      this.aditionalText, 
      this.aditionalArea, 
      this.photoUrl, 
      this.icon, 
      this.value, 
      this.quantity,});

  Area.fromJson(dynamic json) {
    name = json['name'];
    description = json['description'];
    aditionalText = json['aditionalText'];
    aditionalArea = json['aditionalArea'];
    photoUrl = json['photoUrl'];
    icon = json['icon'];
    value = json['value'];
    quantity = json['quantity'];
  }
  String? name;
  String? description;
  String? aditionalText;
  String? aditionalArea;
  String? photoUrl;
  String? icon;
  int? value;
  int? quantity;
  int quantityUpdate = 1;
  bool? select = false;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['description'] = description;
    map['aditionalText'] = aditionalText;
    map['aditionalArea'] = aditionalArea;
    map['photoUrl'] = photoUrl;
    map['icon'] = icon;
    map['value'] = value;
    map['quantity'] = quantity;
    return map;
  }

}