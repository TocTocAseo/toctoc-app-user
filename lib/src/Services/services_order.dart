import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:flutter/cupertino.dart';
import 'package:toc_toc/src/Models/data_history_order.dart';
import 'package:toc_toc/src/Services/helper_services_orders.dart';
import 'package:toc_toc/src/Utils/api_constants.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class ServicesOrder{
  final prefs = PreferencesUser();
  HelperServicesOrder helperServicesOrder = HelperServicesOrder();





  Future<PaymentsStatusOrder?> serviceGetOrderPaymentStatus(BuildContext context, String idOrder)async{

    try {
      var response = await http.get(Uri.parse("${ApiConstants.apiPaymentStatus}/$idOrder"), headers: apiConstants.getHeaderAuthToken(prefs.authToken.toString())
      as Map<String, String>?,)
          .timeout(const Duration(seconds: ApiConstants.timeOut));
      return helperServicesOrder.helperGetPaymentStatus(context, response);
    } catch (_) {
      print(_);
      return null;
    }

  }


  /*Get old orders*/
  Future<List<ItemsHistoryOrder>?>serviceGetHistoryOrder(BuildContext context, String startDate, String endDate)async{

    Map jsonData={
      "start": startDate,
      "end": endDate
    };
    var body = jsonEncode(jsonData);
    try {
      var response = await http.post(Uri.parse(ApiConstants.apiHistory), headers: apiConstants.getHeaderAuthToken(prefs.authToken.toString())
      as Map<String, String>?,
          body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut));
      return helperServicesOrder.helperGetOldOrders(context, response);
    } catch (_) {
      print(_);
    }
  }
  /*Get old orders*/
  Future<List<ItemsHistoryOrder>?>serviceGetOrders(BuildContext context)async{

    try {
      var response = await http.post(Uri.parse(ApiConstants.apiOrder), headers: apiConstants.getHeaderAuthToken(prefs.authToken.toString())
      as Map<String, String>?)
          .timeout(const Duration(seconds: ApiConstants.timeOut));
      return helperServicesOrder.helperGetOldOrders(context, response);
    } catch (_) {
      print(_);
    }
  }
}