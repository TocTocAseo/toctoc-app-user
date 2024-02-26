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
    data = json['data'] != null ? DataAreas.fromJson(json['data']) : null;
  }
  int? code;
  String? message;
  bool? status;
  DataAreas? data;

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

class DataAreas {
  DataAreas({
      this.totalItems, 
      this.items,});

  DataAreas.fromJson(dynamic json) {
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
    int? id,
    String? name,
    String? description,
    String? aditionalText,
    String? aditionalArea,
    String? photoUrl,
    String? icon,
    int? value,
    String? quantity,
    int? hours,
    List<AreaSections>? areaSections,
  }){
    _id = id;
    _name = name;
    _description = description;
    _aditionalText = aditionalText;
    _aditionalArea = aditionalArea;
    _photoUrl = photoUrl;
    _icon = icon;
    _value = value;
    _quantity = quantity;
    _hours = hours;
    _areaSections = areaSections;
  }

  Area.fromJson(dynamic json) {
    _id = json ['id'];
    _name = json['name'];
    _description = json['description'];
    _aditionalText = json['aditionalText'];
    _aditionalArea = json['aditionalArea'];
    _photoUrl = json['photoUrl'];
    _icon = json['icon'];
    _value = json['value'];
    _quantity = json['quantity'];
    _hours = json['hours'];
    if (json['areaSections'] != null) {
      _areaSections = [];
      json['areaSections'].forEach((v) {
        _areaSections?.add(AreaSections.fromJson(v));
      });
    }
  }
  int? _id;
  String? _name;
  String? _description;
  String? _aditionalText;
  String? _aditionalArea;
  String? _photoUrl;
  String? _icon;
  int? _value;
  String? _quantity;
  int? _hours;
  List<AreaSections>? _areaSections;
  int quantityUpdate = 1;

 // bool? select = false;

  int? get id => _id;
  String? get name => _name;
  String? get description => _description;
  String? get aditionalText => _aditionalText;
  String? get aditionalArea => _aditionalArea;
  String? get photoUrl => _photoUrl;
  String? get icon => _icon;
  int? get value => _value;
  String? get quantity => _quantity;
  int? get hours => _hours;
  List<AreaSections>? get areaSections => _areaSections;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['description'] = _description;
    map['aditionalText'] = _aditionalText;
    map['aditionalArea'] = _aditionalArea;
    map['photoUrl'] = _photoUrl;
    map['icon'] = _icon;
    map['value'] = _value;
    map['quantity'] = _quantity;
    map['hours'] = _hours;
    if (_areaSections != null) {
      map['areaSections'] = _areaSections?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class AreaSections {
  AreaSections({
    int? id,
    String? name,
    List<AreaSectionDescription>? areaSectionDescription,}){
    _id = id;
    _name = name;
    _areaSectionDescription = areaSectionDescription;
  }

  AreaSections.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    if (json['areaSectionDescription'] != null) {
      _areaSectionDescription = [];
      json['areaSectionDescription'].forEach((v) {
        _areaSectionDescription?.add(AreaSectionDescription.fromJson(v));
      });
    }
  }
  int? _id;
  String? _name;
  List<AreaSectionDescription>? _areaSectionDescription;

  int? get id => _id;
  String? get name => _name;
  List<AreaSectionDescription>? get areaSectionDescription => _areaSectionDescription;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    if (_areaSectionDescription != null) {
      map['areaSectionDescription'] = _areaSectionDescription?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 3
/// item : {"id":332,"text":"Habitación principal"}

class AreaSectionDescription {
  AreaSectionDescription({
    int? id,
    Item? item,}){
    _id = id;
    _item = item;
  }

  AreaSectionDescription.fromJson(dynamic json) {
    _id = json['id'];
    _item = json['item'] != null ? Item.fromJson(json['item']) : null;
  }
  int? _id;
  Item? _item;

  int? get id => _id;
  Item? get item => _item;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    if (_item != null) {
      map['item'] = _item?.toJson();
    }
    return map;
  }

}

/// id : 332
/// text : "Habitación principal"

class Item {
  Item({
    int? id,
    String? text,}){
    _id = id;
    _text = text;
  }

  Item.fromJson(dynamic json) {
    _id = json['id'];
    _text = json['text'];
  }
  int? _id;
  String? _text;

  int? get id => _id;
  String? get text => _text;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['text'] = _text;
    return map;
  }

}