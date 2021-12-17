
import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/faq/data_f_a_q.dart';

class ProviderHelpCenter with ChangeNotifier{

  bool _loadingView = true;
  bool _loadingDetailView = true;
  bool _viewEmpty = false;
  List<ItemsFaq>? _fac = [];
  ItemsFaq? _facSelect;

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
  //FAQ
  List<ItemsFaq>? get fac {
    return _fac;
  }
  set fac( List<ItemsFaq>?  fac) {
    this._fac=fac;
    notifyListeners();
  }
  ItemsFaq? get facSelect {
    return _facSelect;
  }
  set facSelect(ItemsFaq?  facSelect) {
    this._facSelect=facSelect;
    notifyListeners();
  }
}