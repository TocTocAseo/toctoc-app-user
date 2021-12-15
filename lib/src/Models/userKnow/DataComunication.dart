class DataCommunicationVO {
  DataCommunicationVO({
    this.id,
    this.name,
    this.photoUrl,
    this.select});

  DataCommunicationVO.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    photoUrl = json['photoUrl'];
  }
  int? id;
  String? name;
  String? photoUrl;
  bool? select = false;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['photoUrl'] = photoUrl;
    return map;
  }

}