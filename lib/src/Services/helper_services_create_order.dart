import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:toc_toc/src/Models/data_create_order.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class HelperServicesCreateOrder {
  final prefs = PreferencesUser();

  /*Service create order*/
  Future<int?> helperCreateOrder(BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    print(decodeJSON.toString());
    DataCreateOrder data = DataCreateOrder.fromJson(decodeJSON);
    if(data.code.toString()=="100"){
      return data.data?.orderId??0;
    }else{
      return 0;
    }
  }
}
