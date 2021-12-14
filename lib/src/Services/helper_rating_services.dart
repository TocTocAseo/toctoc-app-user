import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:toc_toc/src/Models/rate/rate_sub_order.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class HelperRating{
  final prefs = PreferencesUser();

  Future<bool?> helperRatingSubOrder(BuildContext context,dynamic response )async{
    var decodeJSON = jsonDecode(response.body);
    RateSubOrder data = RateSubOrder.fromJson(decodeJSON);
    if(data.code.toString() =="100"){
      return data.status??false;
    }else
      {
        return false;
      }
  }
}