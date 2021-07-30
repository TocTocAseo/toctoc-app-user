import 'dart:io';
import 'package:encrypt/encrypt.dart';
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

}

final utils = _Utils();