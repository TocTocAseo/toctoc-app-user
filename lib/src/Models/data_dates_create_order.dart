import 'package:intl/intl.dart';

class DataDatesCreateOrder {
  late DateTime date;
  int totalperday = 0;
  int startHour = 0;
  int endtHour = 0;
  List<Activities>? activities;
  List<AreasCreateOrder>? areas;

  DataDatesCreateOrder(
      {required this.date,
      this.totalperday = 0,
      this.startHour = 0,
      this.endtHour = 0,
      this.activities,
      this.areas});

  DataDatesCreateOrder.fromJson(Map<String, dynamic> json) {
    date = DateTime.parse(json['date']);
    totalperday = json['totalperday'];
    startHour = json['startHour'];
    endtHour = json['endHour'];
    //Activity
    if (json['activities'].toString().isEmpty) {
    } else {
      if (json['activities'] != null) {
        activities = [];
        json['activities'].forEach((v) { activities!.add(new Activities.fromJson(v)); });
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
    data['endHour'] = this.endtHour;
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
  String? id;
  int? quantity;
  AreasCreateOrder({this.id, this.quantity});
  AreasCreateOrder.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    quantity = json['quantity'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['quantity'] = this.quantity;
    return data;
  }
}
class Activities {
  String? id;
  Activities({this.id});
  Activities.fromJson(Map<String, dynamic> json) {
    id = json['id'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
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
    this.id,
  });

  GiftCreateOrder.fromJson(dynamic json) {
    id = json['id'];
  }
  int? id;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    return map;
  }
}
