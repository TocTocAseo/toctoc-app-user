import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:toc_toc/src/Models/data_create_order.dart';
import 'package:toc_toc/src/Models/data_validate_coupon.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class HelperServicesCreateOrder {
  final prefs = PreferencesUser();

  /*Service validate Coupon*/
  Future<ItemsValidateCoupon?> helperValidateCoupon(BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    print(decodeJSON.toString());
    ValidateCoupon data = ValidateCoupon.fromJson(decodeJSON);
    if(data.code.toString()=="100"){
      if(data.data?.items !=null){
        print(data.data?.items);
        return data.data?.items;
      }
    }else{
      return null;
    }
  }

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
