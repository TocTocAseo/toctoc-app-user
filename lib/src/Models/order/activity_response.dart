import 'package:toc_toc/src/Models/order/activity.dart';

import 'area.dart';

class ActivityResponse {
  ActivityResponse({
    this.id,
    this.activity,
  });

  int? id;
  Activity? activity;

  factory ActivityResponse.fromJson(Map<String?, dynamic> json) => ActivityResponse(
    id: json["id"],
    activity:json["activity"]!=null? Activity.fromJson(json["activity"]): null,
  );

  Map<String?, dynamic> toJson() => {
    "id": id,
    "activity": activity!.toJson(),
  };
}
