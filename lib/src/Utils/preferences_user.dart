import 'package:shared_preferences/shared_preferences.dart';

class PreferencesUser {
  static final PreferencesUser _instance = new PreferencesUser._internal();

  factory PreferencesUser() {return _instance;}
  PreferencesUser._internal();
  late SharedPreferences _prefs;

  initPrefs() async {
    this._prefs = await SharedPreferences.getInstance();
  }

  /*Access Token*/
  get accessToken {
    return _prefs.getString('accessToken') ?? "0";
  }
  set accessToken(String value) {
    _prefs.setString('accessToken', value);
  }

  /*Auth Token*/
  get authToken {
    return _prefs.getString('authToken') ?? "0";
  }
  set authToken(String value) {
    _prefs.setString('authToken', value);
  }

  /*Token Push Firebase*/
  get tokenPush {
    return _prefs.getString('tokenPush') ?? "0";
  }
  set tokenPush(String value) {
    _prefs.setString('tokenPush', value);
  }

  /*Uid of user*/
  get uidUser {
    return _prefs.getString('uidUser') ?? "0";
  }
  set uidUser(String value) {
    _prefs.setString('uidUser', value);
  }

  /*Data user*/
  get dataUser {
    return _prefs.getString('dataUser') ?? "0";
  }
  set dataUser(String value) {
    _prefs.setString('dataUser', value);
  }

  /*Flag view tour*/
  get viewTour {
    return _prefs.getString('viewTour') ?? "0";
  }
  set viewTour(String value) {
    _prefs.setString('viewTour', value);
  }

  /*Flag view tutorial home*/
  get viewTutorialHome {
    return _prefs.getString('viewTutorialHome') ?? "0";
  }
  set viewTutorialHome(String value) {
    _prefs.setString('viewTutorialHome', value);
  }

  /*Flag view tutorial menu*/
  get viewTutorialMenu {
    return _prefs.getString('viewTutorialMenu') ?? "0";
  }
  set viewTutorialMenu(String value) {
    _prefs.setString('viewTutorialMenu', value);
  }

  /*Flag view welcome home*/
  get viewWelcomeHome {
    return _prefs.getString('viewWelcomeHome') ?? "0";
  }
  set viewWelcomeHome(String value) {
    _prefs.setString('viewWelcomeHome', value);
  }

}