class Discount {
  Discount({
    this.id,
    this.discountPercent,});

  Discount.fromJson(dynamic json) {
    id = json['id'];
    discountPercent = json['discountPercent'];
  }
  int? id;
  int? discountPercent;

}