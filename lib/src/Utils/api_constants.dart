import 'package:toc_toc/src/Utils/preferences_user.dart';

final prefs =                       PreferencesUser();
final String accessToken =          prefs.accessToken.toString();
final String authToken =            prefs.authToken.toString();

class ApiConstants {

  /*Development environment*/
  static const String urlBase =                   'http://toctocapi.inkubo.co:50029/v1/';
  /*Production environment*/
  //static const String urlBase =                 'http://maxxibeachapirestaurant.inkubo.co:50023/v1/';

  static const String key_encrypt =               'UnMgmGNjuM8LjmMKWznskPBdhMwnablJ';
  static const int timeOut =                      20;
  static final headerAccessToken =                {"Content-Type": "application/json", 'X-TOC-Access-Token': accessToken};
  static final headerAuthToken =                  {"Content-Type": "application/json", 'X-TOC-Auth-Token': authToken};

  static const String apiAccessToken =            urlBase + 'toctoc/generate-access-token';

}