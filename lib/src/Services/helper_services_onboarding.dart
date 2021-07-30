import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_access_token_VO.dart';
import 'package:toc_toc/src/Models/data_default_VO.dart';
import 'package:toc_toc/src/Models/data_user_VO.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_default.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';

class HelperServicesOnboarding {

  final prefs = PreferencesUser();

  /*Access Token*/
  Future<bool> helperAccessToken(dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseAccessToken data = ResponseAccessToken.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      prefs.accessToken = data.data.accessToken.toString();
      return true;
    } else {
      return false;
    }
  }

  /*Login*/
  Future<bool> helperLogin(BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseLogin data = ResponseLogin.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      Navigator.pop(context);
      DataUserVO dataUser = DataUserVO(
          user: data.data.user,
          authToken: data.data.authToken
      );
      prefs.dataUser = jsonEncode(dataUser);
      prefs.uidUser = data.data.user.id;
      prefs.authToken = data.data.authToken;
      return true;
    } else {
      Navigator.pop(context);
      functions.openSnackBarInfo(context, data.message, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

  /*Recovery pwd*/
  Future<bool> helperRecoveryPwd(BuildContext context, dynamic response, Function functionDialog) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseDefault data = ResponseDefault.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      Navigator.pop(context);
      dialogDefault(context, Strings.password, data.message, Strings.accept, functionDialog);
      return true;
    } else {
      Navigator.pop(context);
      functions.openSnackBarInfo(context, data.message, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

  /*Verify code restore password*/
  Future<bool> helperVerifyCode(BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseDefault data = ResponseDefault.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      Navigator.pop(context);
      return true;
    } else {
      Navigator.pop(context);
      functions.openSnackBarInfo(context, data.message, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

  /*Register user*/
  Future<bool> helperRegister(BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseDefault data = ResponseDefault.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      Navigator.pop(context);
      return true;
    } else {
      Navigator.pop(context);
      functions.openSnackBarInfo(context, data.message, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

}