
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_address_VO.dart';
import 'package:toc_toc/src/Models/data_cities_VO.dart';
import 'package:toc_toc/src/Models/data_countries_VO.dart';
import 'package:toc_toc/src/Models/data_district_VO.dart';
import 'package:toc_toc/src/Models/data_new_address.dart';
import 'package:toc_toc/src/Models/data_states_VO.dart';
import 'package:toc_toc/src/Services/helper_services_address.dart';
import 'package:toc_toc/src/Utils/api_constants.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:http/http.dart' as http;
import 'package:toc_toc/src/Utils/strings.dart';

class ServicesAddress {
  final prefs = PreferencesUser();
  HelperServicesAddress helperServicesAddress = HelperServicesAddress();

  /*Countries*/
  Future<DataCountriesVO?> countries(BuildContext context, Function function) async {
    try {
      var response = await http.get(Uri.parse(ApiConstants.apiCountries),
          headers: apiConstants.getHeaderAuthToken(prefs.authToken.toString()) as Map<String, String>?).timeout(const Duration(seconds: ApiConstants.timeOut)).catchError((value){
        functions.timeOut(context, true, function);
      });

      return helperServicesAddress.helperCountries(context, response);
    } on SocketException catch (_) {
      return DataCountriesVO();
    }
  }

  /*States*/
  Future<DataStatesVO?> states(BuildContext context, String idCountry, Function function) async {
    try {
      var response = await http.get(Uri.parse(ApiConstants.apiStates+idCountry),
          headers: apiConstants.getHeaderAuthToken(prefs.authToken.toString()) as Map<String, String>?).timeout(const Duration(seconds: ApiConstants.timeOut)).catchError((value){
        functions.timeOut(context, true, function);
      });
      return helperServicesAddress.helperStates(context, response);
    } on SocketException catch (_) {
      return DataStatesVO();
    }
  }

  /*Cities*/
  Future<DataCitiesVO?> cities(BuildContext context, String idState, Function function) async {
    try {
      var response = await http.get(Uri.parse(ApiConstants.apiCities+idState),
          headers: apiConstants.getHeaderAuthToken(prefs.authToken.toString()) as Map<String, String>?).timeout(const Duration(seconds: ApiConstants.timeOut)).catchError((value){
        functions.timeOut(context, true, function);
      });
      return helperServicesAddress.helperCities(context, response);
    } on SocketException catch (_) {
      return DataCitiesVO();
    }
  }

  /*District*/
  Future<DataDistrictVO?> district(BuildContext context, String idCity, Function function) async {
    try {
      var response = await http.get(Uri.parse(ApiConstants.apiDistrict+idCity),
          headers: apiConstants.getHeaderAuthToken(prefs.authToken.toString()) as Map<String, String>?).timeout(const Duration(seconds: ApiConstants.timeOut)).catchError((value){
        functions.timeOut(context, true, function);
      });
      return helperServicesAddress.helperDistrict(context, response);
    } on SocketException catch (_) {
      return DataDistrictVO();
    }
  }

  /*Add address*/
  Future<bool> addAddress(BuildContext context, DataNewAddress address, String latitudeAddress,String longitudeAddress, Function function) async {
    functions.openLoading(context);
    Map jsonData = {
      "typeStreet" : address.typeStreet,
      "neighborhood" : address.neighborhood,
      "typeHouse" : address.typeHouse,
      "street" : address.street,
      "streetNumber" : address.streetNumber,
      "interior" : address.interior,
      "numberInterior" : address.numberInterior,
      "Indication" : address.indication,
      "latitude" : latitudeAddress,
      "longitude" : longitudeAddress,
      "city" : address.idCity,
      "district" : address.idDistrict,
      "name":address.name
    };
    var body = jsonEncode(jsonData);
    try {
      var response = await http.post(Uri.parse(ApiConstants.apiAddAddress), headers: apiConstants.getHeaderAuthToken(prefs.authToken.toString()) as Map<String, String>?, body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut)).catchError((value){
        functions.timeOut(context, false, function);
      });
      return helperServicesAddress.helperAddAddress(context, response);
    } on SocketException catch (_) {
      Navigator.pop(context);
      functions.openSnackBarInfo(context, Strings.error_generic, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

  /*Address*/
  Future<DataAddressVO?> address(BuildContext context, int limit, int? offset, Function function) async {
    /*Map jsonData = {
      "limit" : limit,
      "offset" : offset,
      "filter" : ""
    };
    var body = jsonEncode(jsonData);*/
    try {
      var response = await http.get(Uri.parse(ApiConstants.apiAddress),
          headers: apiConstants.getHeaderAuthToken(prefs.authToken.toString()) as Map<String, String>?).timeout(const Duration(seconds: ApiConstants.timeOut)).catchError((value){
        functions.timeOut(context, true, function);
      });
      return helperServicesAddress.helperAddress(context, response);
    } on SocketException catch (_) {
      return DataAddressVO();
    }
  }

  /*Delete address*/
  Future<bool> deleteAddress(BuildContext context, int? addressId, Function function) async {
    functions.openLoading(context);
    Map jsonData = {
      "addressId" : addressId,
    };
    var body = jsonEncode(jsonData);
    try {
      var response = await http.post(Uri.parse(ApiConstants.apiDeleteAddress), headers: apiConstants.getHeaderAuthToken(prefs.authToken.toString()) as Map<String, String>?, body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut)).catchError((value){
        functions.timeOut(context, false, function);
      });
      return helperServicesAddress.helperDeleteAddress(context, response);
    } on SocketException catch (_) {
      Navigator.pop(context);
      functions.openSnackBarInfo(context, Strings.error_generic, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }
}