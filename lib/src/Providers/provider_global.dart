import 'package:flutter/material.dart';

class ProviderGlobal with ChangeNotifier{

  bool _hasConnection = false;

  bool get hasConnection {
    return _hasConnection;
  }
  set hasConnection(bool hasConnection) {
    this._hasConnection = hasConnection;
    notifyListeners();
  }

}