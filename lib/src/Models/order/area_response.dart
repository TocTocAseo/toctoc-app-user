import 'area.dart';

class AreaResponse {
  AreaResponse({
    this.id,
    this.area,
  });

  int? id;
  Area? area;

  factory AreaResponse.fromJson(Map<String, dynamic> json) => AreaResponse(
    id: json["id"],
    area: Area.fromJson(json["area"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "area": area!.toJson(),
  };
}
