import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/Notifications/data_get_notifications.dart';

class ProviderNotifications with ChangeNotifier{

  bool _loadingView = true;
  bool _viewEmpty = false;
  List<ItemsNotifications>? _notificationsList;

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
  List<ItemsNotifications>? get notificationsList {
    return _notificationsList;
  }
  set notificationsList( List<ItemsNotifications>?  notificationsList) {
    this._notificationsList = notificationsList;
    notifyListeners();
  }
}