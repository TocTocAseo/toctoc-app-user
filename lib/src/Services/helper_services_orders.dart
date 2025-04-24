import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:toc_toc/src/Models/data_history_order.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class HelperServicesOrder{
  final prefs = PreferencesUser();

  /*Service old order*/
  Future<List<ItemsHistoryOrder>?> helperGetOldOrders (BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    HistoryOrder data = HistoryOrder.fromJson(decodeJSON);
    if(data.code.toString() =="100"){
      if(data.data?.items?.isNotEmpty??false){
        return data.data?.items;
      }
    }else{
      return null;
    }
  }


  Future<PaymentsStatusOrder?> helperGetPaymentStatus (BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    PaymentsStatusOrder data = PaymentsStatusOrder.fromJson(decodeJSON);
    if(data.code.toString() =="100"){
      return data;
    }else{
      return null;
    }
  }
}