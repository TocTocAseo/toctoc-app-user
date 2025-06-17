import 'dart:io';

import 'package:feature_discovery/feature_discovery.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:http/http.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/Notifications/data_get_notifications.dart';
import 'package:toc_toc/src/Providers/provider_Orders.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_create_order.dart';
import 'package:toc_toc/src/Providers/provider_global.dart';
import 'package:toc_toc/src/Providers/provider_help_center.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/Providers/provider_know.dart';
import 'package:toc_toc/src/Providers/provider_my_address.dart';
import 'package:toc_toc/src/Providers/provider_notifications.dart';
import 'package:toc_toc/src/Providers/provider_onboarding.dart';
import 'package:toc_toc/src/Providers/provider_professionals.dart';
import 'package:toc_toc/src/Services/push_notifications/notification_push.dart';
import 'package:toc_toc/src/Services/services_onboarding.dart';
import 'package:toc_toc/src/UI/Onboarding/splash.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/singleton.dart';
import 'package:toc_toc/src/Utils/utils.dart';
import 'package:rxdart/rxdart.dart';

FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
final BehaviorSubject<ReceivedNotificationVO> didReceiveLocalNotificationSubject = BehaviorSubject<ReceivedNotificationVO>();
final BehaviorSubject<String> selectNotificationSubject = BehaviorSubject<String>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();
  final prefs = PreferencesUser();
  await prefs.initPrefs();
  await NotificationsPushServices.initializeApp();
  final servicesOnboarding = new ServicesOnboarding();
  await servicesOnboarding.accessToken();

  var initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/icon_push');
  var initializationSettingsIOS = IOSInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      onDidReceiveLocalNotification:
          (int? id, String? title, String? body, String? payload) async {
        didReceiveLocalNotificationSubject.add(ReceivedNotificationVO(
            id: id, title: title, body: body, payload: payload));
      });
  var initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid, iOS: initializationSettingsIOS);
  await flutterLocalNotificationsPlugin.initialize(initializationSettings,
      onSelectNotification: (String? payload) async {
        if (payload != null) {
          debugPrint('notification payload: ' + payload);
        }
        selectNotificationSubject.add(payload!);
      });

  runApp(MyApp());

 /*runApp(ChangeNotifierProvider(
      create: (BuildContext context) { return ProviderGlobal(); },
      child: MyApp()
  ));*/
}

class MyApp extends StatefulWidget {
  StateMyApp createState() => StateMyApp();
}

class StateMyApp extends State<MyApp> {

  final singleton = Singleton();
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldMessengerState> scaffoldKey = GlobalKey<ScaffoldMessengerState>();
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    utils.versionApp();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {

    });
    NotificationsPushServices.dataNotification.listen((event) {
      print("MyApp: ${event['isLocal']}");
      if(event['isLocal']){
        _showNotification(event['title'],event['description']);
      }else{
        _launchNotification(event['type']);
      }

    });


  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;

    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: CustomColors.transparent,
        statusBarIconBrightness: Brightness.light));
    SystemChrome.setPreferredOrientations(
        [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => ProviderOnboarding(),
        ),
        ChangeNotifierProvider(
          create: (context) => ProviderHome(),
        ),
        ChangeNotifierProvider(
          create: (context) => ProviderHelpCenter(),
        ),
        ChangeNotifierProvider(
          create: (context) => ProviderNotifications(),
        ),
        ChangeNotifierProvider(
          create: (context) => ProviderMyAddress(),
        ),
        ChangeNotifierProvider(
          create: (context) => ProviderKnow(),
        ),
        ChangeNotifierProvider(
          create: (context) => ProviderBookings(),
        ),
        ChangeNotifierProvider(
          create: (context) => ProviderProfessionals(),
        ),
        ChangeNotifierProvider(
          create: (context) => ProviderCreateOrder(),
        ),
        ChangeNotifierProvider(
          create: (context) => ProviderOrders(),
        ),

        ChangeNotifierProvider(
          create: (context) => ProviderGlobal(),
        ),
      ],
      child: MaterialApp(
        navigatorKey: NotifContext.navigatorKey,
        title: 'TocToc',
        scaffoldMessengerKey: scaffoldKey,
          builder: (BuildContext context, Widget? child) {
            final MediaQueryData data = MediaQuery.of(context);
            return FeatureDiscovery(
              recordStepsInSharedPreferences: true,
              child: MediaQuery(
                data: data.copyWith(textScaleFactor: 1.0),
                child: child!,
              ),
            );
          },

        localizationsDelegates: [
          // this line is important
          //RefreshLocalizations.delegate,
          DefaultCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        localeResolutionCallback:
            (Locale? locale, Iterable<Locale> supportedLocales) {
          return locale;
        },
        supportedLocales: [
          const Locale('en', 'US'),
          const Locale('es', 'ES'),
        ],
        locale: Locale('es', 'ES'),
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        debugShowCheckedModeBanner: false,
        initialRoute: 'splash',
        routes: <String,WidgetBuilder>{
          'splash':(_) => SplashPage()
        },
        //home: const MyHomePage(title: 'Flutter Demo Home Page'),
      ),
    );

    return FutureBuilder<FirebaseApp>(
        future: Firebase.initializeApp(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return MultiProvider(
              providers: [
                ChangeNotifierProvider(
                  create: (context) => ProviderOnboarding(),
                ),
                ChangeNotifierProvider(
                  create: (context) => ProviderHome(),
                ),
                ChangeNotifierProvider(
                  create: (context) => ProviderHelpCenter(),
                ),
                ChangeNotifierProvider(
                  create: (context) => ProviderNotifications(),
                ),
                ChangeNotifierProvider(
                  create: (context) => ProviderMyAddress(),
                ),
                ChangeNotifierProvider(
                  create: (context) => ProviderKnow(),
                ),
                ChangeNotifierProvider(
                  create: (context) => ProviderBookings(),
                ),
                ChangeNotifierProvider(
                  create: (context) => ProviderProfessionals(),
                ),
                ChangeNotifierProvider(
                  create: (context) => ProviderCreateOrder(),
                ),
                ChangeNotifierProvider(
                  create: (context) => ProviderOrders(),
                ),

                ChangeNotifierProvider(
                  create: (context) => ProviderGlobal(),
                ),

              ],
              child: MaterialApp(
                /*scaffoldMessengerKey: scaffoldKey,
                builder: (BuildContext context, Widget? child) {
                  final MediaQueryData data = MediaQuery.of(context);
                  return FeatureDiscovery(
                    recordStepsInSharedPreferences: true,
                    child: MediaQuery(
                      data: data.copyWith(textScaleFactor: 1.0),
                      child: child!,
                    ),
                  );
                },*/
                debugShowCheckedModeBanner: false,
                localizationsDelegates: [
                  // this line is important
                  //RefreshLocalizations.delegate,
                  DefaultCupertinoLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                locale: Locale('es', 'ES'),
                supportedLocales: [
                  const Locale('en', 'US'),
                  const Locale('es', 'ES'),
                ],
                theme: ThemeData(
                  primarySwatch: Colors.blue,
                ),
                localeResolutionCallback:
                    (Locale? locale, Iterable<Locale> supportedLocales) {
                  return locale;
                },
                //theme: ThemeData(primarySwatch: Colors.white),
                home: SplashPage(),
              ),
            );
          } else if (snapshot.hasError) {
            return Center(child: Text("ERROR"));
          } else {
            return Center(
              child: CircularProgressIndicator(color: CustomColors.blue),
            );
          }
        });
  }

  void _showNotification(String title, String description) async {
    var androidPlatformChannelSpecifics = AndroidNotificationDetails(
        'your channel id', 'your channel name', channelDescription: 'your channel description',
        importance: Importance.max, priority: Priority.high);
    var iOSPlatformChannelSpecifics = IOSNotificationDetails(
        presentAlert: true, presentBadge: true, presentSound: true);
    var platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics,
        iOS: iOSPlatformChannelSpecifics);
    await flutterLocalNotificationsPlugin.show(
        0, title, description, platformChannelSpecifics,
        payload: 'Default_Sound');
  }

  _launchNotification(String typeNotification ){

    switch (typeNotification){
      case 'notification':
      //navigatorKey.currentState!.pushNamed('notifications');
        break;
      case 'event':
      //navigatorKey.currentState!.pushNamed('event');
        break;
      case 'communication':
      //navigatorKey.currentState!.pushNamed('communication');
        break;
      case 'stereo'://Request quotation user
      //navigatorKey.currentState!.pushNamed('stereo');
        break;
      case 'directory':
      //navigatorKey.currentState!.pushNamed('directory');
        break;
      default:
      // navigatorKey.currentState!.pushNamed('notifications');
        break;
    }


  }

  void flutterInitLocalNotification() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_push');
    final IOSInitializationSettings initializationSettingsIOS =
    IOSInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true);
    final InitializationSettings initializationSettings =
    InitializationSettings(
        android: initializationSettingsAndroid,
        iOS: initializationSettingsIOS);
    await flutterLocalNotificationsPlugin.initialize(initializationSettings,
        onSelectNotification: (String? payload) async {
          if (payload != null) {
            debugPrint('notification payload: $payload');
          }
        });
  }
}

class NotifContext {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static BuildContext? _context;

  static void init(BuildContext context) {
    _context = context;
  }

  static BuildContext get context {
    if (_context == null) {
      throw Exception("NotifContext: El contexto no ha sido inicializado. Llama a init antes de acceder al contexto.");
    }
    return _context!;
  }
}

class MyHttpOverrides extends HttpOverrides{
  @override
  HttpClient createHttpClient(SecurityContext? context){
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port)=> true;
  }
}
