
import 'package:flutter/material.dart';

class ProviderHelpCenter with ChangeNotifier{

  bool _loadingView = true;
  bool _loadingDetailView = true;
  bool _viewEmpty = false;

  get loadingView {
    return _loadingView;
  }
  set loadingView(bool loadingView) {
    this._loadingView = loadingView;
    notifyListeners();
  }

  get loadingDetailView {
    return _loadingDetailView;
  }
  set loadingDetailView(bool loadingDetailView) {
    this._loadingDetailView = loadingDetailView;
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