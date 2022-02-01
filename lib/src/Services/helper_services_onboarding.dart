import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/apple/data_apple_user.dart';
import 'package:toc_toc/src/Models/data_access_token_VO.dart';
import 'package:toc_toc/src/Models/data_default_VO.dart';
import 'package:toc_toc/src/Models/data_user_VO.dart';
import 'package:toc_toc/src/Models/data_verify_code_VO.dart';
import 'package:toc_toc/src/Providers/provider_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_default.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class HelperServicesOnboarding {

  final prefs = PreferencesUser();


  /*Access Token*/
  Future<bool> helperAccessToken(dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseAccessToken data = ResponseAccessToken.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      prefs.accessToken = data.data!.accessToken.toString();
      return true;
    } else {
      return false;
    }
  }

  /*Login*/
  Future<bool> helperLogin(BuildContext context, dynamic response, Function functionVerifyAccount) async{
    ProviderOnboarding providerOnboarding = Provider.of<ProviderOnboarding>(context,listen: false);

    var decodeJSON = jsonDecode(response.body);
    ResponseLogin data = ResponseLogin.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      Navigator.pop(context);
      DataUserVO dataUser = DataUserVO(
          user: data.data!.user,
          authToken: data.data!.authToken
      );
      prefs.dataUser = jsonEncode(dataUser);
      prefs.uidUser = data.data!.user!.id!;
      prefs.authToken = data.data!.authToken!;
      var holi = DataUserVO.fromJson(jsonDecode(prefs.dataUser));
      providerOnboarding.dataUserVO = holi;
        print("+++++++++++++");
      print(providerOnboarding.dataUserVO?.user?.email??"");
        print("+++++++++++++");
        print( prefs.dataUser);
      return true;
    } else if(data.code.toString() == "102"){
      Navigator.pop(context);
      functions.openSnackBarInfo(context, data.message!, CustomColors.red, 'ic_sad.png');
    //  await Future.delayed(Duration(milliseconds: 2700));
    //  functionVerifyAccount(data.data!.user!.phoneNumber,data.data!.user!.fullname);
      return false;
    }else if(data.code.toString() == "104"){
      Navigator.pop(context);
      functions.openSnackBarInfo(context, data.message!, CustomColors.red, 'ic_sad.png');
      return false;
    }else {
      Navigator.pop(context);
     functions.openSnackBarInfo(context, data.message!, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

  /*Recovery pwd*/
  Future<bool> helperRecoveryPwd(BuildContext context, dynamic response, Function functionDialog) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseDefault data = ResponseDefault.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      Navigator.pop(context);
      dialogDefault(context, '', data.message, Strings.accept, functionDialog);
      return true;
    } else {
      Navigator.pop(context);
      functions.openSnackBarInfo(context, data.message!, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

  /*Verify code restore password*/
  Future<bool> helperVerifyCode(BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseVerifyCode data = ResponseVerifyCode.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      prefs.authToken = data.data!.authToken!;
      Navigator.pop(context);
      return true;
    } else {
      Navigator.pop(context);
      functions.openSnackBarInfo(context, data.message!, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

  /*Update pwd*/
  Future<bool> helperUpdatePwd(BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseDefault data = ResponseDefault.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      Navigator.pop(context);
      functions.openSnackBarInfo(context, data.message!, CustomColors.green, 'ic_happy.png');
      return true;
    } else {
      Navigator.pop(context);
      functions.openSnackBarInfo(context, data.message!, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

  /*Validate email*/
  Future<bool> helperValidateEmail(BuildContext context, dynamic response, String typeAccount,) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseDefault data = ResponseDefault.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      Navigator.pop(context);
      return true;
    } else {
      Navigator.pop(context);
      if(typeAccount==Strings.type_app){
        functions.openSnackBarInfo(context, data.message!, CustomColors.red, 'ic_sad.png');
      }
      return false;
    }
  }

  /*Validate phone*/
  Future<bool> helperValidatePhone(BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseDefault data = ResponseDefault.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      Navigator.pop(context);
      functions.openSnackBarInfo(context, data.message!, CustomColors.green, 'ic_happy.png');
      return true;
    } else {
      Navigator.pop(context);
      functions.openSnackBarInfo(context, data.message!, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }
  /*Validate code*/
 /* Future<DataUserInfoVO> helperValidateCode(BuildContext context, dynamic response) async{
    var decodeJSON = jsonDecode(response.body);
    ResponseApple data = ResponseApple.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      if (data.data!.email == null) {
        Navigator.pop(context);
        return DataApple();
      } else {
        Navigator.pop(context);
        return data.data!;
      }
    } else {Navigator.pop(context);
     return DataApple();
    }
  }*/
  /*Register user*/
  Future<bool> helperRegister(BuildContext context, dynamic response) async{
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