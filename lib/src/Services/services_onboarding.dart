import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/apple/data_apple_user.dart';
import 'package:toc_toc/src/Models/data_user_VO.dart';
import 'package:toc_toc/src/Services/helper_rating_services.dart';
import 'package:toc_toc/src/Services/helper_services_onboarding.dart';
import 'package:toc_toc/src/Utils/api_constants.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:http/http.dart' as http;
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';
import 'package:mime_type/mime_type.dart';
import 'package:http_parser/http_parser.dart';

class ServicesOnboarding {
  final prefs = PreferencesUser();
  HelperServicesOnboarding helperProviderOnboarding =
      HelperServicesOnboarding();
  HelperRating helperRating = HelperRating();

  /*Generate AccessToken*/
  Future<bool> accessToken() async {
    try {
      var response = await http.get(Uri.parse(ApiConstants.apiAccessToken));
      return helperProviderOnboarding.helperAccessToken(response);
    } on SocketException catch (_) {
      return false;
    }
  }

  /*Login User*/
  Future<bool> login(
      BuildContext context,
      String email,
      String password,
      String typeAccount,
      Function function,
      Function functionVerifyAccount) async {
    functions.openLoading(context);
    var mapEncrypt = utils.encryptPwdIv(password);
    Map jsonData = {
      "email": email,
      "password": mapEncrypt['encrypted'],
      "iv": mapEncrypt['iv'],
      "platform": utils.platformDevice(context),
      "type": typeAccount,
      "pushToken": prefs.tokenPush,
      "version": singleton.versionApp,
    };
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiLogin),
              headers: apiConstants.getHeaderAccessToken(
                  prefs.accessToken.toString()) as Map<String, String>?,
              body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
        functions.timeOut(context, false, function);
      });
      return helperProviderOnboarding.helperLogin(
          context, response, functionVerifyAccount);
    } on SocketException catch (_) {
      functions.openSnackBarInfo(
          context, Strings.error_generic, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

  /*Recovery pwd*/
  Future<bool> recoveryPwd(BuildContext context, String email,
      Function function, Function functionDialog) async {
    functions.openLoading(context);
    Map jsonData = {
      "user": email,
    };
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiRecoveryPwd),
              headers: apiConstants.getHeaderAccessToken(
                  prefs.accessToken.toString()) as Map<String, String>?,
              body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
        functions.timeOut(context, false, function);
      });
      return helperProviderOnboarding.helperRecoveryPwd(
          context, response, functionDialog);
    } on SocketException catch (_) {
      Navigator.pop(context);
      functions.openSnackBarInfo(
          context, Strings.error_generic, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

  /*Verify code restore password*/
  Future<bool> verifyCode(BuildContext context, String? email, String code,
      Function function) async {
    functions.openLoading(context);
    Map jsonData = {"user": email, "code": code};
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiVerifyCodePwd),
              headers: apiConstants.getHeaderAccessToken(
                  prefs.accessToken.toString()) as Map<String, String>?,
              body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
        functions.timeOut(context, false, function);
      });
      return helperProviderOnboarding.helperVerifyCode(context, response);
    } on SocketException catch (_) {
      Navigator.pop(context);
      functions.openSnackBarInfo(
          context, Strings.error_generic, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

  /*Update password*/
  Future<bool> updatePwd(BuildContext context, String? email, String password,
      Function function) async {
    functions.openLoading(context);
    var mapEncrypt = utils.encryptPwdIv(password);
    Map jsonData = {
      "email": email,
      "password": mapEncrypt['encrypted'],
      "iv": mapEncrypt['iv'],
    };
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiUpdatePwd),
              headers:
                  apiConstants.getHeaderAuthToken(prefs.authToken.toString())
                      as Map<String, String>?,
              body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
        functions.timeOut(context, false, function);
      });
      return helperProviderOnboarding.helperUpdatePwd(context, response);
    } on SocketException catch (_) {
      Navigator.pop(context);
      functions.openSnackBarInfo(
          context, Strings.error_generic, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

  /*Validate email*/
  Future<bool> validateEmail(BuildContext context, String email,
      String typeAccount, Function function) async {
    functions.openLoading(context);
    Map jsonData = {
      "email": email,
    };
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiValidateEmail),
              headers: apiConstants.getHeaderAccessToken(
                  prefs.accessToken.toString()) as Map<String, String>?,
              body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
        functions.timeOut(context, false, function);
      });
      return helperProviderOnboarding.helperValidateEmail(
          context, response, typeAccount);
    } catch (_) {
      Navigator.pop(context);
      functions.openSnackBarInfo(
          context, Strings.error_generic, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

  /*Validate phone*/
  Future<bool> validatePhone(
      BuildContext context, String phone, Function function) async {
    functions.openLoading(context);
    Map jsonData = {
      "phoneNumber": '+57' + phone,
      "message": '',
      "tagbasura": ''
    };
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiValidatePhone),
              headers: apiConstants.getHeaderAccessToken(
                  prefs.accessToken.toString()) as Map<String, String>,
              body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
        functions.timeOut(context, false, function);
      });
      return helperProviderOnboarding.helperValidatePhone(context, response);
    } on SocketException catch (_) {
      Navigator.pop(context);
      functions.openSnackBarInfo(
          context, Strings.error_generic, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }

  /*Register user*/
  Future<bool> register(
      BuildContext context,
      String fullName,
      String email,
      String? phone,
      String password,
      File? image,
      String typeAccount,
      Function function) async {
    functions.openLoading(context);
    var mapEncrypt = utils.encryptPwdIv(password);
    try {
      Map<String, String> params = {
        "email": email,
        "password": mapEncrypt['encrypted'],
        "iv": mapEncrypt['iv'],
        "platform": utils.platformDevice(context),
        "type": typeAccount,
        "pushToken": prefs.tokenPush,
        "version": singleton.versionApp!,
        "fullname": fullName,
        "phoneNumber": phone == '0' ? '0' : '+57' + phone!,
      };

      var request =
          http.MultipartRequest("POST", Uri.parse(ApiConstants.apiRegister));
      request.headers.addAll(
          apiConstants.getHeaderAccessToken(prefs.accessToken.toString())
              as Map<String, String>);
      request.fields.addAll(params);

      if (image != null) {
        final mimeType = mime(image.path)!.split('/');
        final multipartFile = await http.MultipartFile.fromPath(
            'file', image.path,
            contentType: MediaType(mimeType[0], mimeType[1]));
        request.files.add(multipartFile);
      }

      final streamResponse = await request.send();
      print("++++++++++"+params.toString());
      final response = await http.Response.fromStream(streamResponse)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
        functions.timeOut(context, false, function);
      });
      print("--------"+response.body);
      return helperProviderOnboarding.helperRegister(context, response);
    } on SocketException catch (_) {
      Navigator.pop(context);
      functions.openSnackBarInfo(
          context, Strings.error_generic, CustomColors.red, 'ic_sad.png');
      return true;
    }
  }

  //Upade photo
  Future<bool?> serviceUpdatePhoto(BuildContext context, File image) async {
    try {
      var request =
      http.MultipartRequest("POST", Uri.parse(ApiConstants.apiUpdatePhoto));
      request.headers.addAll(
          apiConstants.getHeaderAuthToken(prefs.authToken.toString())
          as Map<String, String>);

        final mimeType = mime(image.path)!.split('/');
        final multipartFile = await http.MultipartFile.fromPath(
            'file', image.path,
            contentType: MediaType(mimeType[0], mimeType[1]));
        request.files.add(multipartFile);

      final streamResponse = await request.send();
      final response = await http.Response.fromStream(streamResponse)
          .timeout(const Duration(seconds: ApiConstants.timeOut));
      return helperRating.helperRatingSubOrder(context, response);
    } catch (_) {
      print(_);
    }
  }

//Update Profile
  Future<dynamic> serviceDeleteAccount(
      BuildContext context) async {

    try {
      var request = await http
          .delete(Uri.parse(ApiConstants.apiDeleteAccount),
          headers:  apiConstants.getHeaderAuthToken(prefs.authToken.toString())
          as Map<String, String>?)
          .timeout(const Duration(seconds: ApiConstants.timeOut));


      var decodeJSON = jsonDecode(request.body);

      if(decodeJSON['code'] == 100){
        return '';
      }else{
        throw decodeJSON['message'];
      }
    } catch (_) {
     throw Strings.errorOcurred;
    }
  }


  //Update Profile
  Future<bool?> serviceUpdateProfile(
      BuildContext context, String fullName, String phone) async {
    Map jsonData = {
      "fullname": fullName,
      "phoneNumber": '+57' + phone,
    };
    var body = jsonEncode(jsonData);
    try {
      var request = await http
          .post(Uri.parse(ApiConstants.apiUpdateProfile),
              headers:  apiConstants.getHeaderAuthToken(prefs.authToken.toString())
              as Map<String, String>?,
              body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut));

      return helperRating.helperRatingSubOrder(context, request);
    } catch (_) {
      print(_);
    }
  }

  Future<bool?> serviceUpdateBirthday(BuildContext context, String date) async {
    functions.openLoading(context);
    Map jsonData = {
      "birthday": date,
    };
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiUpdateProfile),
              headers: apiConstants.getHeaderAuthToken(prefs.authToken.toString()) as Map<String, String>,
              body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut));
      return helperRating.helperRatingSubOrder(context, response);
    } catch (_) {
      print(_);
      return false;
    }
  }

  /*Send Apple code*/
  Future<bool?> appleCode(
      BuildContext context, String code) async {
    functions.openLoading(context);
    Map jsonData = {
      "code": code,
    };
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiValidateAppleCode),
          headers: apiConstants.getHeaderAccessToken(
              prefs.accessToken.toString()) as Map<String, String>,
          body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {});
      return helperProviderOnboarding.helperLogin(context, response, (){});
    } on SocketException catch (_) {
      Navigator.pop(context);
      functions.openSnackBarInfo(
          context, Strings.error_generic, CustomColors.red, 'ic_sad.png');
      return false;
    }
  }
}
