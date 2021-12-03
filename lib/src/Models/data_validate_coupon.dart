class ValidateCoupon {
  ValidateCoupon({
      this.code, 
      this.message, 
      this.status, 
      this.data,});

  ValidateCoupon.fromJson(dynamic json) {
    code = json['code'];
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? DataValidateCoupon.fromJson(json['data']) : null;
  }
  int? code;
  String? message;
  bool? status;
  DataValidateCoupon? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = code;
    map['message'] = message;
    map['status'] = status;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}

class DataValidateCoupon {
  DataValidateCoupon({
      this.items,});

  DataValidateCoupon.fromJson(dynamic json) {
    items = json['items'] != null ? ItemsValidateCoupon.fromJson(json['items']) : null;
  }
  ItemsValidateCoupon? items;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (items != null) {
      map['items'] = items?.toJson();
    }
    return map;
  }

}

class ItemsValidateCoupon {
  ItemsValidateCoupon({
      this.id, 
      this.code, 
      this.discountType, 
      this.discountValue, 
      this.maxQtyUses, 
      this.activationDate, 
      this.finishDate, 
      this.options,});

  ItemsValidateCoupon.fromJson(dynamic json) {
    id = json['id'];
    code = json['code'];
    discountType = json['discountType'];
    discountValue = json['discountValue'];
    maxQtyUses = json['maxQtyUses'];
    activationDate = json['activationDate'];
    finishDate = json['finishDate'];
    options = json['options'] != null ? Options.fromJson(json['options']) : null;
  }
  String? id;
  String? code;
  String? discountType;
  int? discountValue;
  int? maxQtyUses;
  String? activationDate;
  String? finishDate;
  Options? options;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['code'] = code;
    map['discountType'] = discountType;
    map['discountValue'] = discountValue;
    map['maxQtyUses'] = maxQtyUses;
    map['activationDate'] = activationDate;
    map['finishDate'] = finishDate;
    if (options != null) {
      map['options'] = options?.toJson();
    }
    return map;
  }

}

class Options {
  Options({
      this.status, 
      this.createdAt, 
      this.updatedAt,});

  Options.fromJson(dynamic json) {
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }
  String? status;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    return map;
  }

}