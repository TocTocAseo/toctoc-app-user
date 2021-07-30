import 'package:flutter/material.dart';

class ProviderNotifications with ChangeNotifier{

  bool _loadingView = true;
  bool _viewEmpty = false;

  get loadingView {
    return _loadingView;
  }
  set loadingView(bool loadingView) {
    this._loadingView = loadingView;
    notifyListeners();
  }

  get viewEmpty {
    return _viewEmpty;
  }
  set viewEmpty(bool viewEmpty) {
    this._viewEmpty = viewEmpty;
    notifyListeners();
  }
}