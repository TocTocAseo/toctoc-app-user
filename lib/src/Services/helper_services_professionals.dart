import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:toc_toc/src/Models/data_professionals_VO.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class HelperServicesprofessionals {
  final prefs = PreferencesUser();

  /*Profesionals services*/
  Future<List<DataServiceProfessionalInfoVO>?> helperProfessionalServices (BuildContext context, dynamic response)async {
    var decodeJSON = jsonDecode(response.body);
    ResponseServicesProfessional data = ResponseServicesProfessional.fromJson(
        decodeJSON);
    if (data.code.toString() == "100") {
      if (data.data!.items!.isEmpty ) {
        return null;
      } else {
        return data.data!.items;
      }
    } else {
      functions.openSnackBarInfo(
          context, data.message ?? Strings.message_time_out, CustomColors.red,
          'ic_sad.png');
      return null;
    }
  }
}