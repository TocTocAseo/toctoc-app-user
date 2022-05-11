import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:toc_toc/src/Models/data_dates.dart';
import 'package:toc_toc/src/Models/data_professionals_VO.dart';
import 'package:toc_toc/src/Services/helper_services_professionals.dart';
import 'package:toc_toc/src/Utils/api_constants.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:http/http.dart' as http;

class ServicesProfessional {
  final prefs = PreferencesUser();
  HelperServicesprofessionals helperProviderProfessionals =
      HelperServicesprofessionals();

  /*Search professional services*/
  Future<List<DataServiceProfessionalInfoVO>?> services(BuildContext context,
      int city, String type, List<DataDates> dates, String name) async {
    var json = jsonEncode(dates);
    Map jsonData = {"city": city, "type": type, "dates": json, "name": name};
    print("Params ${jsonData}");
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiSearchProfessional),
              headers:
                  apiConstants.getHeaderAuthToken(prefs.authToken.toString())
                      as Map<String, String>?,
              body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
        //functions.timeOut(context, true, function);
      });
      return helperProviderProfessionals.helperProfessionalServices(
          context, response);
    } catch (_) {
      return null;
    }
  }
}
