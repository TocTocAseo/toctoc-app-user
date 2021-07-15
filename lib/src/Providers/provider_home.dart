import 'package:flutter/material.dart';

class ProviderHome with ChangeNotifier{

  bool _loadingBtn = false;

  get loadingBtn {
    return _loadingBtn;
  }
  set loadingBtn(bool loadingBtn) {
    this._loadingBtn = loadingBtn;
    notifyListeners();
  }

}