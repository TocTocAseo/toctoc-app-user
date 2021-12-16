import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:toc_toc/src/Models/Notifications/data_get_notifications.dart';
import 'package:toc_toc/src/Services/helper_services_notifications.dart';
import 'package:toc_toc/src/Utils/api_constants.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:http/http.dart' as http;
class ServicesNotifications{
final prefs = PreferencesUser();
HelperServicesNotifications helperServicesNotifications = HelperServicesNotifications();
//Get all notifications
Future<List<ItemsNotifications>?> serviceNotifications (BuildContext context)async{
  try {
    var response = await http
        .get(
        Uri.parse(ApiConstants.apiGetNotifications),
        headers:
        apiConstants.getHeaderAuthToken(prefs.authToken.toString())
        as Map<String, String>?)
        .timeout(const Duration(seconds: ApiConstants.timeOut));
    return helperServicesNotifications.helperGetNotifications(context, response);
  }  catch (_) {
    print(_);
    return null;
  }
}
//Delete select Notification
Future<bool> serviceDeleteNotification (BuildContext context, int  id )async{
  Map jsonData ={
    "notificacion": id
  };
  var body = jsonEncode(jsonData);
  try {
    var response = await http.post(Uri.parse(ApiConstants.apiDeleteNotifications), headers: apiConstants.getHeaderAuthToken(prefs.authToken.toString())
    as Map<String, String>?,
        body: body)
        .timeout(const Duration(seconds: ApiConstants.timeOut));
    return helperServicesNotifications.helperDeleteNotification(context, response);
  } catch (_) {
    print(_);
    return false;
  }
}
}