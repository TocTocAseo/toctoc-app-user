import 'dart:io';

import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_history_order.dart';

class ProviderOrders with ChangeNotifier{
  List<ItemsHistoryOrder>? _listHistoryOrder;
  ItemsHistoryOrder? _itemSelected;
  Suborder? _subOrder;

  List<ItemsHistoryOrder>? get listHistoryOrder {
    return _listHistoryOrder;
  }
  set listHistoryOrder(List<ItemsHistoryOrder>? listHistoryOrder) {
    this._listHistoryOrder = listHistoryOrder;
    notifyListeners();
  }
  ItemsHistoryOrder? get itemSelected {
    return _itemSelected;
  }
  set itemSelected(ItemsHistoryOrder? itemSelected) {
    this._itemSelected = itemSelected;
    notifyListeners();
  }
  Suborder? get subOrder {
    return _subOrder;
  }
  set subOrder(Suborder? subOrder) {
    this._subOrder = subOrder;
    notifyListeners();
  }
}