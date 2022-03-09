import 'package:feature_discovery/feature_discovery.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:http/http.dart';
import 'package:provider/provider.dart';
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

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = PreferencesUser();
  await prefs.initPrefs();
  await NotificationsPushServices.initializeApp();
  final servicesOnboarding = new ServicesOnboarding();
  await servicesOnboarding.accessToken();

  runApp(ChangeNotifierProvider(
      create: (BuildContext context) { return ProviderGlobal(); },
      child: MyApp()
  ));
}

class MyApp extends StatefulWidget {
  StateMyApp createState() => StateMyApp();
}

class StateMyApp extends State<MyApp> {
  final singleton = Singleton();
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldMessengerState> scaffoldKey = GlobalKey<ScaffoldMessengerState>();

  @override
  void initState() {
    utils.versionApp();
    super.initState();
    WidgetsBinding.instance!.addPostFrameCallback((_) async {

    });
    NotificationsPushServices.messagesStream.listen((event) {
      print("MyApp: ${event}");
      context.read<ProviderGlobal>().icon = "ic_bell_notifications.png";
    }
    );

  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;

    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: CustomColors.transparent,
        statusBarIconBrightness: Brightness.light));
    SystemChrome.setPreferredOrientations(
        [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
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

              ],
              child: MaterialApp(
                scaffoldMessengerKey: scaffoldKey,
                builder: (BuildContext context, Widget? child) {
                  final MediaQueryData data = MediaQuery.of(context);
                  return FeatureDiscovery(
                    recordStepsInSharedPreferences: false,
                    child: MediaQuery(
                      data: data.copyWith(textScaleFactor: 1.0),
                      child: child!,
                    ),
                  );
                },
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
}
