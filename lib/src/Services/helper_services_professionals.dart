import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:toc_toc/src/Models/data_professionals_VO.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class HelperServicesprofessionals {
  final prefs = PreferencesUser();

  /*Profesionals services*/
  Future<DataProfessionalsVO?> helperProfessionalServices (BuildContext context, dynamic response)async{
    var decodeJSON = jsonDecode(response.body);
    ResponseServicesProfessional data = ResponseServicesProfessional.fromJson(decodeJSON);
    if(data.code.toString()=="100"){
      if(data.data!.items!.isEmpty){
        return DataProfessionalsVO();
      }else{
        return data.data;
      }
    }else {
      return DataProfessionalsVO();
    }
  }
}