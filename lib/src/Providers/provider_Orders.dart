import 'dart:io';

import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_history_order.dart';

class ProviderOrders with ChangeNotifier{
  List<ItemsHistoryOrder>? _listHistoryOrder;

  List<ItemsHistoryOrder>? get listHistoryOrder {
    return _listHistoryOrder;
  }
  set listHistoryOrder(List<ItemsHistoryOrder>? listHistoryOrder) {
    this._listHistoryOrder = listHistoryOrder;
    notifyListeners();
  }
}