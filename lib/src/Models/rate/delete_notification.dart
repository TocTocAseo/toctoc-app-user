class DeleteNotification {
  DeleteNotification({
      this.code, 
      this.status,});

  DeleteNotification.fromJson(dynamic json) {
    code = json['code'];
    status = json['status'];
  }
  int? code;
  bool? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = code;
    map['status'] = status;
    return map;
  }

}