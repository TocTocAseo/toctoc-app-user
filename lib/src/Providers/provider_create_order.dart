import 'package:flutter/material.dart';

class ProviderCreateOrder with ChangeNotifier{
  int _createOrderId =0;

  int get createOrderId{
    return _createOrderId;
  }

  set createOrderId (int createOrderId){
    this._createOrderId = createOrderId;
    notifyListeners();
  }
}