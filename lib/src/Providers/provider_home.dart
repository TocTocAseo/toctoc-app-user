import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_services_VO.dart';

import '../Models/data_duration_services_VO.dart';

class ProviderHome with ChangeNotifier{

  bool _loadingBtn = false;
  bool _viewMsgTutorialHome = true;
  int? _page = 0;
  int? _totalPage = 0;
  List<DataServicesInfoVO> _services = [];
  DataServicesInfoVO? _serviceSelect;
  bool _loadingView = true;
  bool _viewEmpty = false;

  DataDurationServicesInfoVO? _serviceTypeSelect;


  bool get loadingBtn {
    return _loadingBtn;
  }
  set loadingBtn(bool loadingBtn) {
    this._loadingBtn = loadingBtn;
    notifyListeners();
  }


  DataDurationServicesInfoVO? get serviceTypeSelect => _serviceTypeSelect;

  set serviceTypeSelect(DataDurationServicesInfoVO? value) {
    _serviceTypeSelect = value;
    notifyListeners();
  }

  bool get viewMsgTutorialHome {
    return _viewMsgTutorialHome;
  }
  set viewMsgTutorialHome(bool viewMsgTutorialHome) {
    this._viewMsgTutorialHome = viewMsgTutorialHome;
    notifyListeners();
  }

  int? get page {
    return _page;
  }
  set page(int? page) {
    this._page = page;
    notifyListeners();
  }

  int? get totalPage {
    return _totalPage;
  }
  set totalPage(int? totalPage) {
    this._totalPage = totalPage;
    notifyListeners();
  }

  List<DataServicesInfoVO> get services {
    return _services;
  }
  set services(List<DataServicesInfoVO> services) {
    this._services=services;
    notifyListeners();
  }

  set addService(DataServicesInfoVO service) {
    this._services.add(service);
    notifyListeners();
  }

  DataServicesInfoVO? get serviceSelect {
    return _serviceSelect;
  }
  set serviceSelect(DataServicesInfoVO? serviceSelect) {
    this._serviceSelect = serviceSelect;
    notifyListeners();
  }

  bool get loadingView {
    return _loadingView;
  }
  set loadingView(bool loadingView) {
    this._loadingView = loadingView;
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