import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_address_VO.dart';
import 'package:toc_toc/src/Models/data_cities_VO.dart';
import 'package:toc_toc/src/Models/data_countries_VO.dart';
import 'package:toc_toc/src/Models/data_default_VO.dart';
import 'package:toc_toc/src/Models/data_district_VO.dart';
import 'package:toc_toc/src/Models/data_states_VO.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class HelperServicesAddress {
  final prefs = PreferencesUser();

  /*Countries*/
  Future<DataCountriesVO?> helperCountries(BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseCountries data = ResponseCountries.fromJson(decodeJSON);
    if(data.code.toString()=="100"){
      if(data.data!.items!.isEmpty){
        return DataCountriesVO();
      }else{
        return data.data;
      }
    } else{
      return DataCountriesVO();
    }
  }

  /*States*/
  Future<DataStatesVO?> helperStates(BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseStates data = ResponseStates.fromJson(decodeJSON);
    if(data.code.toString()=="100"){
      if(data.data!.items!.isEmpty){
        return DataStatesVO();
      }else{
        return data.data;
      }
    }else {
      return DataStatesVO();
    }
  }

  /*Cities*/
  Future<DataCitiesVO?> helperCities(BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseCities data = ResponseCities.fromJson(decodeJSON);
    if(data.code.toString()=="100"){
      if(data.data!.items!.isEmpty){
        return DataCitiesVO();
      }else{
        return data.data;
      }
    }else {
      return DataCitiesVO();
    }
  }

  /*District*/
  Future<DataDistrictVO?> helperDistrict(BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseDistrict data = ResponseDistrict.fromJson(decodeJSON);
    if(data.code.toString()=="100"){
      if(data.data!.items!.isEmpty){
        return DataDistrictVO();
      }else{
        return data.data;
      }
    }else {
      return DataDistrictVO();
    }
  }

  /*Add Address*/
  Future<bool> helperAddAddress(BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseDefault data = ResponseDefault.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      Navigator.pop(context);
      return true;
    } else {
      Navigator.pop(context);
      functions.openSnackBarInfo(context, data.message!, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

  /*Address*/
  Future<DataAddressVO?> helperAddress(BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseAddress data = ResponseAddress.fromJson(decodeJSON);
    if(data.code.toString()=="100"){
      if(data.data!.items!.isEmpty){
        return DataAddressVO();
      }else{
        return data.data;
      }
    }else {
      return DataAddressVO();
    }
  }

  /*Delete Address*/
  Future<bool> helperDeleteAddress(BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseDefault data = ResponseDefault.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      Navigator.pop(context);
      return true;
    } else {
      Navigator.pop(context);
      functions.openSnackBarInfo(context, data.message!, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

}