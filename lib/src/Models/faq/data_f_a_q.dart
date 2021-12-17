class DataFAQ {
  DataFAQ({
      this.code, 
      this.message, 
      this.status, 
      this.data,});

  DataFAQ.fromJson(dynamic json) {
    code = json['code'];
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? DataFaq.fromJson(json['data']) : null;
  }
  int? code;
  String? message;
  bool? status;
  DataFaq? data;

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

class DataFaq {
  DataFaq({
      this.totalItems, 
      this.items,});

  DataFaq.fromJson(dynamic json) {
    totalItems = json['totalItems'];
    if (json['items'] != null) {
      items = [];
      json['items'].forEach((v) {
        items?.add(ItemsFaq.fromJson(v));
      });
    }
  }
  int? totalItems;
  List<ItemsFaq>? items;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalItems'] = totalItems;
    if (items != null) {
      map['items'] = items?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class ItemsFaq {
  ItemsFaq({
      this.id, 
      this.name, 
      this.answers,});

  ItemsFaq.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    if (json['answers'] != null) {
      answers = [];
      json['answers'].forEach((v) {
        answers?.add(Answers.fromJson(v));
      });
    }
  }
  int? id;
  String? name;
  List<Answers>? answers;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    if (answers != null) {
      map['answers'] = answers?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Answers {
  Answers({
      this.name,});

  Answers.fromJson(dynamic json) {
    name = json['name'];
  }
  String? name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    return map;
  }

}