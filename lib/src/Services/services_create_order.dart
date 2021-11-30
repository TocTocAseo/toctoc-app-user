import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:flutter/cupertino.dart';
import 'package:toc_toc/src/Models/data_dates_create_order.dart';
import 'package:toc_toc/src/Services/helper_services_create_order.dart';
import 'package:toc_toc/src/Utils/api_constants.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class ServicesCreateOrder {
  final prefs = PreferencesUser();
  HelperServicesCreateOrder helperServicesCreateOrder =
      HelperServicesCreateOrder();

  /*Create order service*/
  Future<int?> serviceCreateOrder(
    BuildContext context,
    String professionalId,
    int addressId,
    int propertyServiceTypeId,
    String comments,
    int machineId,
    List<DataDatesCreateOrder> dates,
    int couponId,
    int? total,
    int tip,
    int discount,
    int couponValue,
    int meters,
    List<GiftCreateOrder> gift,
    String type
  ) async {
    Map jsonData = {
   /*   "professional": professionalId,
      "address": addressId,
      "propertyServiceType": propertyServiceTypeId,
      "comments": comments,
      "machine": machineId,
      "dates": dates.toString(),
      "coupon": couponId,
      "total": total,
      "tip": tip,
      "discount": discount,
      "couponValue": couponValue,
      "meters": meters,
      "gifts": gift.toString(),
      "type": type*/
      "professional": "022cb434-93c6-4e04-aff7-a5e341c20562",
      "address": 5,
      "propertyServiceType": 1089,
      "comments": "Orden de prueba",
      "machine": 10,
      "dates": "[{\"date\":\"2021-10-21\",\"totalperday\":\"5000\",\"startHour\":\"8\",\"endHour\":\"12\",\"activities\":[{\"activity\":\"8\"},{\"activity\":\"9\"}],\"areas\":[{\"area\":\"108\",\"quantity\":\"0\"},{\"area\":\"108\",\"quantity\":\"1\"}]},{\"date\":\"2021-10-21\",\"totalperday\":\"5000\",\"startHour\":\"8\",\"endHour\":\"12\",\"activities\":[{\"activity\":\"8\"},{\"activity\":\"9\"}],\"areas\":[{\"area\":\"108\",\"quantity\":\"0\"},{\"area\":\"108\",\"quantity\":\"1\"}]}]",
      "coupon": 1,
      "total": 100000,
      "tip": 5000,
      "discount": 0,
      "couponValue": 10000,
      "meters": 100,
      "gifts": "[{\"gift\":\"1\"},{\"gift\":\"2\"}]",
      "type": "general"
    };
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiCreateOrder),
              headers:
                  apiConstants.getHeaderAuthToken(prefs.authToken.toString())
                      as Map<String, String>?,
              body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut));
      return helperServicesCreateOrder.helperCreateOrder(context, response);
    } catch (_) {
      print(_);
    }
  }
}
