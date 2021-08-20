import 'package:flutter/material.dart';

class ProviderHome with ChangeNotifier{

  bool _loadingBtn = false;
  bool _viewMsgTutorialHome = true;

  get loadingBtn {
    return _loadingBtn;
  }
  set loadingBtn(bool loadingBtn) {
    this._loadingBtn = loadingBtn;
    notifyListeners();
  }

  get viewMsgTutorialHome {
    return _viewMsgTutorialHome;
  }
  set viewMsgTutorialHome(bool viewMsgTutorialHome) {
    this._viewMsgTutorialHome = viewMsgTutorialHome;
    notifyListeners();
  }

}