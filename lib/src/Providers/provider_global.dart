import 'package:flutter/material.dart';

class ProviderGlobal with ChangeNotifier{

  bool _hasConnection = false;
  String icon = "ic_bell.png";
  bool get hasConnection {
    return _hasConnection;
  }
  set hasConnection(bool hasConnection) {
    this._hasConnection = hasConnection;
    notifyListeners();
  }

  String get getIcon {
    return icon;
  }
  set getIcon(String iconSelect) {
    this.icon = iconSelect;
    notifyListeners();
  }

}