
import 'package:toc_toc/src/Models/first_time/discount.dart';

class FirstTime {
  FirstTime({
      this.first, 
      this.discount,});

  FirstTime.fromJson(dynamic json) {
    first = json['first'];
    if (json['discount'] != null) {
      discount = [];
      json['discount'].forEach((v) {
        discount?.add(Discount.fromJson(v));
      });
    }
  }
  int? first;
  List<Discount>? discount;

}

