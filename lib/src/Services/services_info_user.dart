import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:toc_toc/src/Models/data_know_us.dart';

import 'package:toc_toc/src/Models/data_pets_VO.dart';
import 'package:toc_toc/src/Models/faq/data_f_a_q.dart';
import 'package:toc_toc/src/Services/helper_rating_services.dart';
import 'package:toc_toc/src/Services/helper_services_info_user.dart';
import 'package:toc_toc/src/Utils/api_constants.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class ServicesPets{
  final prefs = PreferencesUser();
  HelperPets helperPets = HelperPets();
  HelperRating helperRating = HelperRating();

  Future<List<DataPetsVO>?> serviceGetPet (BuildContext context) async {
    try {
      var response = await http
          .get(
          Uri.parse(ApiConstants.apiGetPets),
          headers:
          apiConstants.getHeaderAuthToken(prefs.authToken.toString())
          as Map<String, String>?)
          .timeout(const Duration(seconds: ApiConstants.timeOut));
      return helperPets.helperGetPets(context, response);
    }  catch (_) {
      print(_);
      return null;
    }
  }
  //Send pet selected
  Future<bool?> serviceSendPet(BuildContext context, List<SetPet>? pets)async{
    var aux = jsonEncode(pets);
    Map jsonData = { "pets":aux};
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiPostPets),
          headers:
          apiConstants.getHeaderAuthToken(prefs.authToken.toString())
          as Map<String, String>?,
          body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut));
      return helperRating.helperRatingSubOrder(context, response);
    } catch (_) {
      print(_);
    }
  }
  //Send pet social media
  Future<bool?> serviceSendSocialMedia(BuildContext context, List<SocialMedia>? socialMedia)async{
    var aux = jsonEncode(socialMedia);
    Map jsonData = { "networks":aux};
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiPostSetSocialNetwork),
          headers:
          apiConstants.getHeaderAuthToken(prefs.authToken.toString())
          as Map<String, String>?,
          body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut));
      return helperRating.helperRatingSubOrder(context, response);
    } catch (_) {
      print(_);
    }
  }
  //Send pet selected
  Future<bool?> serviceContactOption(BuildContext context, List<ContactOption>? contact)async{
    var aux = jsonEncode(contact);
    Map jsonData = {  "channels":aux};
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiPostSetOptionContact),
          headers:
          apiConstants.getHeaderAuthToken(prefs.authToken.toString())
          as Map<String, String>?,
          body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut));
      return helperRating.helperRatingSubOrder(context, response);
    } catch (_) {
      print(_);
    }
  }

  Future< List<ItemsFaq>?>serviceGetFaq (BuildContext context) async {
    try {
      var response = await http
          .get(
          Uri.parse(ApiConstants.apiGetFaq),
          headers:
          apiConstants.getHeaderAuthToken(prefs.authToken.toString())
          as Map<String, String>?)
          .timeout(const Duration(seconds: ApiConstants.timeOut));
      return helperPets.helperGetFaq(context, response);
    }  catch (_) {
      print(_);
      return null;
    }
  }
}