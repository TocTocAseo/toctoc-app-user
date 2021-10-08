
import 'package:flutter/material.dart';

class ProviderHelpCenter with ChangeNotifier{

  bool _loadingView = true;
  bool _loadingDetailView = true;
  bool _viewEmpty = false;

  bool get loadingView {
    return _loadingView;
  }
  set loadingView(bool loadingView) {
    this._loadingView = loadingView;
    notifyListeners();
  }

 bool get loadingDetailView {
    return _loadingDetailView;
  }
  set loadingDetailView(bool loadingDetailView) {
    this._loadingDetailView = loadingDetailView;
    notifyListeners();
  }

  bool get viewEmpty {
    return _viewEmpty;
  }
  set viewEmpty(bool viewEmpty) {
    this._viewEmpty = viewEmpty;
    notifyListeners();
  }

}