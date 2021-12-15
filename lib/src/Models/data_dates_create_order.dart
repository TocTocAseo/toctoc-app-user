import 'package:intl/intl.dart';

class DataDatesCreateOrder {
  late DateTime date;
  int totalperday = 0;
  int startHour = 0 ;
  int endHour = 0;
  List<ActivitiesCreateOrder>? activities;
  List<AreasCreateOrder>? areas;

  DataDatesCreateOrder(
      {required this.date,
      this.totalperday = 0,
      this.startHour = 0,
      this.endHour= 0,
      this.activities,
      this.areas});

  DataDatesCreateOrder.fromJson(Map<String, dynamic> json) {
    date = DateTime.parse(json['date']);
    totalperday = json['totalperday'];
    startHour = json['startHour'];
    endHour = json['endHour'];
    //Activity
    if (json['activities'].toString().isEmpty) {
    } else {
      if (json['activities'] != null) {
        activities = [];
        json['activities'].forEach((v) { activities!.add(new ActivitiesCreateOrder.fromJson(v)); });
      }
    }
    //Areas
    if (json['areas'].toString().isEmpty) {
    } else {
      if (json['areas'] != null) {
        areas = [];
        json['areas'].forEach((v) { areas!.add(new AreasCreateOrder.fromJson(v)); });
      }
    }
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = DateFormat("yyyy-MM-dd").format(this.date);
    data['totalperday'] = this.totalperday;
    data['startHour'] = this.startHour;
    data['endHour'] = this.endHour;
    if (this.activities != null) {
      data['activities'] = this.activities!.map((v) => v.toJson()).toList();
    }
    if (this.areas != null) {
      data['areas'] = this.areas!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AreasCreateOrder {
  String? area;
  int? quantity;
  AreasCreateOrder({this.area, this.quantity});
  AreasCreateOrder.fromJson(Map<String, dynamic> json) {
    area = json['area'];
    quantity = json['quantity'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['area'] = this.area;
    data['quantity'] = this.quantity;
    return data;
  }
}

class ActivitiesCreateOrder {
  String? activity;
  ActivitiesCreateOrder({this.activity});
  ActivitiesCreateOrder.fromJson(Map<String, dynamic> json) {
    activity = json['activity'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['activity'] = this.activity;
    return data;
  }
}
class ListGiftCreateOrder{
  List<GiftCreateOrder>? giftCreateOrder;

  ListGiftCreateOrder({required this.giftCreateOrder});

  ListGiftCreateOrder.fromJson(Map<String, dynamic> json) {

    if (json['giftCreateOrder'].toString().isEmpty) {
    } else {
      if (json['giftCreateOrder'] != null) {
        giftCreateOrder = [];
        json['activities'].forEach((v) { giftCreateOrder!.add(new GiftCreateOrder.fromJson(v)); });
      }
    }
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.giftCreateOrder != null) {
      data['giftCreateOrder'] = this.giftCreateOrder!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
class GiftCreateOrder {
  GiftCreateOrder({
    this.gift,
  });

  GiftCreateOrder.fromJson(dynamic json) {
    gift = json['gift'];
  }
  int? gift;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['gift'] = gift;
    return map;
  }
}
