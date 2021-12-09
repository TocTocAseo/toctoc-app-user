class Activity {
  Activity({
    this.id,
    this.name,
    this.description,
    this.hours,
    this.price,
    this.photoUrl,
    this.icon,
    this.aditionalText,
    this.value,
  });

  int? id;
  String? name;
  String? description;
  String? hours;
  String? price;
  String? photoUrl;
  String? icon;
  String? aditionalText;
  String? value;

  factory Activity.fromJson(Map<String, dynamic> json) => Activity(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    hours: json["hours"].toString(),
    price: json["price"] == null ? null : json["price"].toString(),
    photoUrl: json["photoUrl"],
    icon: json["icon"],
    aditionalText: json["aditionalText"] == null ? null : json["aditionalText"],
    value: json["value"] == null ? null : json["value"].toString(),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "description": description,
    "hours": hours,
    "price": price == null ? null : price,
    "photoUrl": photoUrl,
    "icon": icon,
    "aditionalText": aditionalText == null ? null : aditionalText,
    "value": value == null ? null : value,
  };
}