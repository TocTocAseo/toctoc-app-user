import 'package:flutter/material.dart';

class ProviderGlobal with ChangeNotifier{

  bool _hasConnection = false;
  String _icon = "ic_bell.png";

  bool get hasConnection {
    return _hasConnection;
  }
  set hasConnection(bool hasConnection) {
    this._hasConnection = hasConnection;
    notifyListeners();
  }

  String get icon {
    return _icon;
  }
  set icon(String icon) {
    this._icon = icon;
    notifyListeners();
  }

}