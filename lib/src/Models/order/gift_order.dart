
class GiftsOrders {
  GiftsOrders({
    this.id,
    this.gift,});

  GiftsOrders.fromJson(dynamic json) {
    id = json['id'];
    gift = json['gift'] != null ? Gift.fromJson(json['gift']) : null;
  }
  int? id;
  Gift? gift;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    if (gift != null) {
      map['gift'] = gift?.toJson();
    }
    return map;
  }

}

class Gift {
  Gift({
    this.id,
    this.giftProperties,});

  Gift.fromJson(dynamic json) {
    id = json['id'];
    giftProperties = json['giftProperties'] != null ? GiftProperties.fromJson(json['giftProperties']) : null;
  }
  int? id;
  GiftProperties? giftProperties;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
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
    this.machine,});

  GiftProperties.fromJson(dynamic json) {
    id = json['id'];
    discountPercent = json['discountPercent'];
    name = json['name'];
    hours = json['hours'];
    machine = json['machine'] != null ? Machine.fromJson(json['machine']) : null;
  }
  int? id;
  int? discountPercent;
  String? name;
  int? hours;
  Machine? machine;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['discountPercent'] = discountPercent;
    map['name'] = name;
    map['hours'] = hours;
    if (machine != null) {
      map['machine'] = machine?.toJson();
    }
    return map;
  }

}

class Machine {
  Machine({
    this.id,
    this.name,
    this.description,
    this.photoUrl,});

  Machine.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    photoUrl = json['photoUrl'];
  }
  int? id;
  String? name;
  String? description;
  String? photoUrl;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['description'] = description;
    map['photoUrl'] = photoUrl;
    return map;
  }

}