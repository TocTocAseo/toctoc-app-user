import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_dates_create_order.dart';
import 'package:toc_toc/src/Models/data_validate_coupon.dart';

class ProviderCreateOrder with ChangeNotifier{
  int _createOrderId =0;
  ItemsValidateCoupon? _itemValidateCoupon;
  List<DataDatesCreateOrder>? _dates;

  List<DataDatesCreateOrder>? get dates{
    return _dates;
  }

  set dates (List<DataDatesCreateOrder>? dates){
    this._dates = dates;
    notifyListeners();
  }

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