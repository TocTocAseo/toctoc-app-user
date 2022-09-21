import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class NotificationsPushServices{
  static FirebaseMessaging messaging = FirebaseMessaging.instance;
  static String token = "";
  static StreamController<dynamic> streamController =  StreamController.broadcast();
  //static Stream<String> get messagesStream => streamController.stream;
  static Stream<dynamic> get dataNotification => streamController.stream;


  static Future _openHandler(RemoteMessage message) async{
    Map dataNotification = message.data;
    //var type = message.data['type'] ?? "";
    dataNotification.putIfAbsent('isLocal', () => false);
    //dataNotification.putIfAbsent('type', () => type);
    //dataNotification.putIfAbsent('title', () => message.notification?.title ?? "");
    //dataNotification.putIfAbsent('description', () => message.notification?.body ?? "");

    streamController.add(dataNotification);
  }

  static Future _openHandler2(RemoteMessage message) async{
    Map dataNotification = message.data;
    // var type = message.data['type'] ?? "";
    //dataNotification.addAll({'isLocal':true});
    dataNotification.putIfAbsent('isLocal', () => true);
    //dataNotification.putIfAbsent('type', () => type);
    dataNotification.putIfAbsent('title', () => message.notification?.title ?? "");
    dataNotification.putIfAbsent('description', () => message.notification?.body ?? "");


    streamController.add(dataNotification);
  }

  static Future _openHandler3(RemoteMessage message) async{
    Map dataNotification = message.data;
    // var type = message.data['type'] ?? "";
    dataNotification.putIfAbsent('isLocal', () => false);
    //dataNotification.putIfAbsent('type', () => type);
    dataNotification.putIfAbsent('title', () => message.notification?.title ?? "");
    dataNotification.putIfAbsent('description', () => message.notification?.body ?? "");

    streamController.add(dataNotification);
  }



  static Future initializeApp() async{
    //Push notifications
    await Firebase.initializeApp();
    token = (await FirebaseMessaging.instance.getToken())!;
    print( "TokenPush: ${token} ==");
    final prefs = PreferencesUser();
    prefs.tokenPush = token;

    //handler app en debug
    FirebaseMessaging.onBackgroundMessage(_openHandler);
    //Handler para la app abierta y en segundo plano
    FirebaseMessaging.onMessage.listen(_openHandler2);
    FirebaseMessaging.onMessageOpenedApp.listen(_openHandler3);

    FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message){

      if(message != null) {
        Future.delayed(Duration(milliseconds: 5500)).then((value) {
          Map dataNotification = message.data;
          // var type = message.data['type'] ?? "";
          dataNotification.putIfAbsent('isLocal', () => false);
          //dataNotification.putIfAbsent('type', () => type);
          dataNotification.putIfAbsent('title', () => message.notification?.title ?? "");
          dataNotification.putIfAbsent('description', () => message.notification?.body ?? "");

          streamController.add(dataNotification);
        });
      }

    });

  }
  static closeStreams (){
    streamController.close();
  }
}
