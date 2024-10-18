import 'dart:io';
import 'package:encrypt/encrypt.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart' as material;
import 'package:package_info/package_info.dart';
import 'package:toc_toc/src/Utils/singleton.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/api_constants.dart';
import 'package:url_launcher/url_launcher.dart';

Singleton singleton = Singleton();

class _Utils {

  /*Encrypt password with iv*/
  Map encryptPwdIv(String value) {
    var key = Key.fromUtf8(ApiConstants.key_encrypt);
    var iv = IV.fromSecureRandom(16);
    var encrypter = Encrypter(AES(key, mode: AESMode.ctr, padding: null));
    var iv16 = iv.base16;
    var encrypted = encrypter.encrypt(value, iv: iv);
    var encrypted16 = encrypted.base16;

    Map jsonEncrypted = {
      'iv': iv16,
      'encrypted': encrypted16,
    };

    return jsonEncrypted;
  }
  /*Platform device*/
  String platformDevice(material.BuildContext context) {
    var platform = '';
    bool validatePlatform = material.Theme.of(context).platform == material.TargetPlatform.android;
    if (validatePlatform) {
      platform = Strings.platform_android;//Is Android
    } else {
      platform = Strings.platform_ios;//Is IOS
    }
    return platform;
  }

  /*Version app*/
  Future<String> versionApp() async {
    var versionApp = '0.0';
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    versionApp = packageInfo.version;
    singleton.versionApp = versionApp;
    return versionApp;
  }

  /*Connection status*/
  Future<bool> connectionStatus() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        print('connected');
        return false;
      }
      return false;
    } on SocketException catch (_) {
      print('not connected');
      return true;
    }
  }

  /*Open url web external*/
  openUrlWeb(String urlWeb) async {
    if (await canLaunch(urlWeb)) {
      await launch(urlWeb);
    } else {
      throw 'Could not launch $urlWeb';
    }
  }

  /*Open whatsApp*/
  openWhatsAppMessage(String phone) async {
    var url = 'https://api.whatsapp.com/send?phone=${phone.trim().toString().replaceAll('+', '')}';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  /*Format date*/
  String formatDate(String date) {
    var dateConvert = DateTime.parse(date);
    String formattedDate = DateFormat('dd-MM-yyyy').format(dateConvert);
    return formattedDate;
  }


  /*Convert data money*/
  String formatMoney(int price) {
    var formatPesos = new NumberFormat.currency(locale: "es_CO", symbol: "", decimalDigits: 0);
    return formatPesos.format(price);
  }

  int convertDoubleToInt(String value) {
    int valueConvert = 0;
    if(value.contains('.')){
      int pos = value.indexOf('.');
      value = value.substring(0,pos);
      valueConvert = int.parse(value);
    }else{
      valueConvert = int.parse(value);
    }
    return valueConvert;
  }

}

final utils = _Utils();