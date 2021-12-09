import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:flutter/cupertino.dart';
import 'package:toc_toc/src/Models/data_dates_create_order.dart';
import 'package:toc_toc/src/Models/data_validate_coupon.dart';
import 'package:toc_toc/src/Services/helper_services_create_order.dart';
import 'package:toc_toc/src/Utils/api_constants.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class ServicesCreateOrder {
  final prefs = PreferencesUser();
  HelperServicesCreateOrder helperServicesCreateOrder =
      HelperServicesCreateOrder();

  Future<ItemsValidateCoupon?> serviceValidateCoupon ( BuildContext context,
      String code)async{
   Map jsonData={
     "code": code
   };
   var body = jsonEncode(jsonData);
   try {
     var response = await http.post(Uri.parse(ApiConstants.apiValidateCoupon), headers: apiConstants.getHeaderAuthToken(prefs.authToken.toString())
     as Map<String, String>?,
         body: body)
         .timeout(const Duration(seconds: ApiConstants.timeOut));
     return helperServicesCreateOrder.helperValidateCoupon(context, response);
   } catch (_) {
     print(_);
   }
  }

  /*Create order service*/
  Future<int?> serviceCreateOrder(
    BuildContext context,
    String professionalId,
    int addressId,
    int propertyServiceTypeId,
    String comments,
    int machineId,
    List<DataDatesCreateOrder> dates,
    String? couponId,
    int? total,
    int tip,
    int discount,
    int couponValue,
    int meters,
    List<GiftCreateOrder> gift,
    String type
  ) async {
    Map jsonData = {
      "professional": professionalId,
      "address": addressId,
      "propertyServiceType": propertyServiceTypeId,
      "comments": comments,
      "machine": machineId,
      "dates": jsonEncode(dates),
      "coupon": couponId,
      "total": total,
      "tip": tip,
      "discount": discount,
      "couponValue": couponValue,
      "meters": meters,
      "gifts": jsonEncode(gift),
      "type": type
    };
    var body = jsonEncode(jsonData);
    try {
      var response = await http.post(Uri.parse(ApiConstants.apiCreateOrder), headers: apiConstants.getHeaderAuthToken(prefs.authToken.toString())
                      as Map<String, String>?,
              body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut));

      return helperServicesCreateOrder.helperCreateOrder(context, response);
    } catch (_) {
      print(_);
    }
  }
  // Service payment

}
