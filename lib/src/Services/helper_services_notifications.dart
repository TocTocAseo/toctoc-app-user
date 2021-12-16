import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:toc_toc/src/Models/Notifications/data_get_notifications.dart';
import 'package:toc_toc/src/Models/rate/delete_notification.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class HelperServicesNotifications {
  final prefs = PreferencesUser();

// Get notifications list
  Future<List<ItemsNotifications>?> helperGetNotifications(
      BuildContext context, dynamic response) async {
    var decodeJSON = jsonDecode(response.body);
    GetNotifications data = GetNotifications.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      if (data.data!.items!.isNotEmpty) {
        return data.data!.items;
      } else {
        return null;
      }
    } else {
      return null;
    }
  }

//Delete Selected Notification
  Future<bool> helperDeleteNotification(
      BuildContext context, dynamic response) async {
    var decodeJSON = jsonDecode(response.body);
    DeleteNotification data = DeleteNotification.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      return true;
    } else {
      return false;
    }
  }
}
