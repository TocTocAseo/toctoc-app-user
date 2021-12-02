import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_validate_coupon.dart';

class ProviderCreateOrder with ChangeNotifier{
  int _createOrderId =0;
  ItemsValidateCoupon? _itemValidateCoupon;

  int get createOrderId{
    return _createOrderId;
  }

  set createOrderId (int createOrderId){
    this._createOrderId = createOrderId;
    notifyListeners();
  }
  ItemsValidateCoupon? get itemValidateCoupon{
    return _itemValidateCoupon;
  }

  set itemValidateCoupon (ItemsValidateCoupon? itemValidateCoupon){
    this._itemValidateCoupon = itemValidateCoupon;
    notifyListeners();
  }
}