import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:flutter/cupertino.dart';
import 'package:toc_toc/src/Services/helper_rating_services.dart';
import 'package:toc_toc/src/Utils/api_constants.dart';

class ServicesRating {
  HelperRating helperRating = HelperRating();

  //Rating services
  Future<bool?> serviceRateSubOrder(
      BuildContext context, String? rate, String? subOrderId) async {
    Map jsonData = {"rate": rate, "suborder": subOrderId};
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiRateOrder),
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

  //Rating professional services
  Future<bool?> serviceRateProfessional(
      BuildContext context, String? rate, String? subOrderId) async {
    Map jsonData = {"rate": rate, "suborder": subOrderId};
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiRateProfessional),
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
}
