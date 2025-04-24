import 'package:toc_toc/src/Models/order/area_response.dart';
import 'package:toc_toc/src/Models/order/gift_order.dart';

import 'order/activity_response.dart';

class HistoryOrder {
  HistoryOrder({
    this.code,
    this.message,
    this.status,
    this.data,
  });

  HistoryOrder.fromJson(dynamic json) {
    code = json['code'];
    message = json['message'];
    status = json['status'];
    data =
        json['data'] != null ? DataHistoryOrder.fromJson(json['data']) : null;
  }

  int? code;
  String? message;
  bool? status;
  DataHistoryOrder? data;


}


class PaymentsStatusOrder {
  PaymentsStatusOrder({
    this.code,
    this.message,
    this.data,
  });

  PaymentsStatusOrder.fromJson(dynamic json) {
    code = json['code'];
    message = json['message'];
    data =
    json['data'] != null ? DataPaymentStatus.fromJson(json['data']) : null;
  }

  int? code;
  String? message;
  DataPaymentStatus? data;


}

class DataPaymentStatus {
  DataPaymentStatus({
    this.id,
    this.paymentStatus,
  });

  DataPaymentStatus.fromJson(dynamic json) {
    id = json['id'];
    paymentStatus = json['paymentStatus'];
  }

  int? id;
  String? paymentStatus;
}

class DataHistoryOrder {
  DataHistoryOrder({
    this.totalItems,
    this.items,
  });

  DataHistoryOrder.fromJson(dynamic json) {
    totalItems = json['totalItems'];
    if (json['items'] != null) {
      items = [];
      json['items'].forEach((v) {
        items?.add(ItemsHistoryOrder.fromJson(v));
      });
    }
  }

  int? totalItems;
  List<ItemsHistoryOrder>? items;
}

class ItemsHistoryOrder {
  ItemsHistoryOrder({
    this.id,
    this.comments,
    this.tip,
    this.total,
    this.discount,
    this.couponValue,
    this.meters,
    this.paymentStatus,
    this.type,
    this.createdAt,
    this.suborders,
    this.address,
    this.gifts,
    this.machine,
    this.orderStatus,
    this.professional,
    this.images,
  });

  ItemsHistoryOrder.fromJson(dynamic json) {
    id = json['id'];
    comments = json['comments'];
    tip = json['tip'];
    total = json['total'];
    discount = json['discount'];
    couponValue = json['couponValue'];
    meters = json['meters'];
    paymentStatus = json['paymentStatus'];
    type = json['type'];
    createdAt = json['createdAt'];
    if (json['suborders'] != null) {
      suborders = [];
      json['suborders'].forEach((v) {
        suborders?.add(Suborder.fromJson(v));
      });
    }
    address =
        json['address'] != null ? Address.fromJson(json['address']) : null;
    orderStatus = json['orderStatus'] != null
        ? OrderStatus.fromJson(json['orderStatus'])
        : null;
    professional = json['professional'] != null
        ? Professional.fromJson(json['professional'])
        : null;
    if (json['images'] != null) {
      images = [];
      json['images'].forEach((v) {
        images?.add(Images.fromJson(v));
      });
    }
    if (json['gifts'] != null) {
      gifts = [];
      json['gifts'].forEach((v) {
        gifts?.add(GiftsOrders.fromJson(v));
      });
    }
    machine = json['machine'] != null
        ? MachineHistoryOrder.fromJson(json['machine'])
        : null;
  }

  int? id;
  String? comments;
  int? tip;
  int? total;
  int? discount;
  int? couponValue;
  int? meters;
  String? paymentStatus;
  String? type;
  String? createdAt;
  List<Suborder>? suborders;
  Address? address;
  List<GiftsOrders>? gifts;
  MachineHistoryOrder? machine;
  OrderStatus? orderStatus;
  Professional? professional;
  List<Images>? images;
}

class Images {
  Images({
    this.id,
    this.image,
  });

  Images.fromJson(dynamic json) {
    id = json['id'];
    image = json['image'];
  }

  int? id;
  String? image;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['image'] = image;
    return map;
  }
}

class Professional {
  Professional({
    this.id,
    this.fullname,
    this.photoUrl,
    this.skill,
  });

  Professional.fromJson(dynamic json) {
    id = json['id'];
    fullname = json['fullname'];
    photoUrl = json['photoUrl'];
    skill = json['skill'];
  }

  String? id;
  String? fullname;
  String? photoUrl;
  String? skill;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['fullname'] = fullname;
    map['photoUrl'] = photoUrl;
    map['skill'] = skill;
    return map;
  }
}

class OrderStatus {
  OrderStatus({
    this.name,
  });

  OrderStatus.fromJson(dynamic json) {
    name = json['name'];
  }

  String? name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    return map;
  }
}

class Address {
  Address({
    this.typeStreet,
    this.neighborhood,
    this.typeHouse,
    this.street,
    this.streetNumber,
    this.interior,
    this.numberInterior,
    this.indication,
    this.latitude,
    this.longitude,
    this.city,
  });

  Address.fromJson(dynamic json) {
    typeStreet = json['typeStreet'];
    neighborhood = json['neighborhood'];
    typeHouse = json['typeHouse'];
    street = json['street'];
    streetNumber = json['streetNumber'];
    interior = json['interior'];
    numberInterior = json['numberInterior'];
    indication = json['Indication'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    city = json['city'] != null ? City.fromJson(json['city']) : null;
  }

  String? typeStreet;
  String? neighborhood;
  String? typeHouse;
  String? street;
  String? streetNumber;
  String? interior;
  String? numberInterior;
  String? indication;
  String? latitude;
  String? longitude;
  City? city;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['typeStreet'] = typeStreet;
    map['neighborhood'] = neighborhood;
    map['typeHouse'] = typeHouse;
    map['street'] = street;
    map['streetNumber'] = streetNumber;
    map['interior'] = interior;
    map['numberInterior'] = numberInterior;
    map['Indication'] = indication;
    map['latitude'] = latitude;
    map['longitude'] = longitude;
    if (city != null) {
      map['city'] = city?.toJson();
    }
    return map;
  }
}

class City {
  City({
    this.name,
  });

  City.fromJson(dynamic json) {
    name = json['name'];
  }

  String? name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    return map;
  }
}

class Suborder {
  Suborder({
    this.id,
    this.startHour,
    this.endHour,
    this.date,
    this.totalperday,
    this.rateService,
    this.rateProfessional,
    this.statusRateService,
    this.statusRateProfessional,
    this.activities,
    this.areas,
    this.suborderStatus
  });

  int? id;
  String? startHour;
  String? endHour;
  String? date;
  String? totalperday;
  String? rateService;
  String? rateProfessional;
  String? statusRateService;
  String? statusRateProfessional;
  List<ActivityResponse>? activities;
  List<AreaResponse>? areas;
  SuborderStatus? suborderStatus;

  factory Suborder.fromJson(Map<String, dynamic> json) => Suborder(
        id: json["id"],
        startHour: json["startHour"].toString(),
        endHour: json["endHour"].toString(),
        date: json["date"].toString(),
        totalperday: json["totalperday"].toString(),
        rateService: json["rateService"].toString(),
        rateProfessional: json["rateProfessional"].toString(),
        statusRateService: json["statusRateService"],
        statusRateProfessional: json["statusRateProfessional"],
        activities: List<ActivityResponse>.from(
            json["activities"].map((x) => ActivityResponse.fromJson(x))),
        areas: List<AreaResponse>.from(
            json["areas"].map((x) => AreaResponse.fromJson(x))),
        suborderStatus: SuborderStatus.fromJson(json["suborderStatus"]),
      );
}
class MachineHistoryOrder {
  MachineHistoryOrder({

    this.id,
    this.name,
    this.description,
    this.photoUrl,
  });

  int? id;
  String? name;
  String? description;
  String? photoUrl;

  factory MachineHistoryOrder.fromJson(Map<String, dynamic> json) => MachineHistoryOrder(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    photoUrl: json["photoUrl"],
  );

  Map<String, dynamic> toJson() =>
      {
        "id": id,
        "name": name,
        "description": description,
        "photoUrl": photoUrl,
      };
}

class SuborderStatus {
  SuborderStatus({
    this.id,
    this.name,
    this.color,
  });

  int? id;
  String? name;
  String? color;

  factory SuborderStatus.fromJson(Map<String, dynamic> json) => SuborderStatus(
    id: json["id"],
    name: json["name"],
    color: json["color"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "color": color,
  };
}

