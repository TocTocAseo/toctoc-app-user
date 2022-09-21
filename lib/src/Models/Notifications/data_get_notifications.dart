class GetNotifications {
  GetNotifications({
      this.code, 
      this.message, 
      this.status, 
      this.data,});

  GetNotifications.fromJson(dynamic json) {
    code = json['code'];
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? DataNotifications.fromJson(json['data']) : null;
  }
  int? code;
  String? message;
  bool? status;
  DataNotifications? data;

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

class DataNotifications {
  DataNotifications({
      this.totalItems, 
      this.items,});

  DataNotifications.fromJson(dynamic json) {
    totalItems = json['totalItems'];
    if (json['items'] != null) {
      items = [];
      json['items'].forEach((v) {
        items?.add(ItemsNotifications.fromJson(v));
      });
    }
  }
  int? totalItems;
  List<ItemsNotifications>? items;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalItems'] = totalItems;
    if (items != null) {
      map['items'] = items?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class ItemsNotifications {
  ItemsNotifications({
      this.id, 
      this.message, 
      this.notifications,});

  ItemsNotifications.fromJson(dynamic json) {
    id = json['id'];
    message = json['message'];
    if (json['notifications'] != null) {
      notifications = [];
      json['notifications'].forEach((v) {
        notifications?.add(Notifications.fromJson(v));
      });
    }
  }
  int? id;
  String? message;
  List<Notifications>? notifications;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['message'] = message;
    if (notifications != null) {
      map['notifications'] = notifications?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Notifications {
  Notifications({
      this.id,});

  Notifications.fromJson(dynamic json) {
    id = json['id'];
  }
  int? id;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    return map;
  }

}

class ReceivedNotificationVO {
  int? id;
  String? title;
  String? body;
  String? payload;

  ReceivedNotificationVO({
    this.id,
    this.title,
    this.body,
    this.payload,
  });
}