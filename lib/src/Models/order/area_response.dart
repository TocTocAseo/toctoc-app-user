import 'area.dart';

class AreaResponse {
  AreaResponse({
    this.id,
    this.quantity,
    this.area,
  });

  int? id;
  int? quantity;
  Area? area;

  factory AreaResponse.fromJson(Map<String, dynamic> json) => AreaResponse(
    id: json["id"],
      quantity: json["quantity"],
    area: Area.fromJson(json["area"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "quantity":quantity,
    "area": area!.toJson(),
  };
}
