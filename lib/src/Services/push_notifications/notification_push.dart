import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class NotificationsPushServices{
  static FirebaseMessaging messaging = FirebaseMessaging.instance;
  static String? token;
  static StreamController<String> streamController =  StreamController.broadcast();
  static Stream<String> get messagesStream => streamController.stream;

  static Future _openHandler(RemoteMessage message) async{
  //  print('on Open Handler ${message.messageId}');
    streamController.add(message.notification?.title??"No title");
  }
  static Future _openHandler2(RemoteMessage message) async{
   // print('on Open Handler2 ${message.messageId}');
    streamController.add(message.notification?.title??"No title");
  }
  static Future _openHandler3(RemoteMessage message) async{
    //print('on Open Handler3 ${message.messageId}');
    streamController.add(message.notification?.title??"No title");
  }

  static Future initializeApp()async{
    //Push notifications
   await Firebase.initializeApp();
   token = await FirebaseMessaging.instance.getToken();
   print( "Token: ${token} ==");
   final prefs = PreferencesUser();
   prefs.tokenPush = token??"";

   //handler app en debug
    FirebaseMessaging.onBackgroundMessage(_openHandler);
    //Handler para la app abierta y en segundo plano
    FirebaseMessaging.onMessage.listen(_openHandler2);
    FirebaseMessaging.onMessageOpenedApp.listen(_openHandler3);
  }
  static closeStreams (){
    streamController.close();
  }
}