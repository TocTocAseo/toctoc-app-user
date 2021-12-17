import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:toc_toc/src/Models/data_pets_VO.dart';
import 'package:toc_toc/src/Models/faq/data_f_a_q.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class HelperPets {
  final prefs = PreferencesUser();

  //Get pets
  Future<List<DataPetsVO>?> helperGetPets (BuildContext context, dynamic response)async{
    var decodeJSON = jsonDecode(response.body);
    ResponsePet data = ResponsePet.fromJson(decodeJSON);
    if(data.code.toString()=="100"){
      if(data.data!.items!.isNotEmpty){
        return data.data?.items;
      }else {
        return null;
      }
    }else {
      return null;
    }
  }
  //Get frequent questions
  Future< List<ItemsFaq>?> helperGetFaq (BuildContext context, dynamic response)async{
    var decodeJSON = jsonDecode(response.body);
    DataFAQ data = DataFAQ.fromJson(decodeJSON);
    if(data.code.toString()=="100"){
      if(data.data!.items!.isNotEmpty){
        return data.data?.items;
      }else {
        return null;
      }
    }else {
      return null;
    }
  }
}