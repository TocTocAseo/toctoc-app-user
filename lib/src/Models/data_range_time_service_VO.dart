class ResponseRangeTimeService{
  int code;
  DataRangeTimeServiceVO data;
  bool status;
  String message;
  ResponseRangeTimeService({ this.code, this.data, this.status, this.message});
  ResponseRangeTimeService.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataRangeTimeServiceVO.fromJson(json['data']) : null;
    status = json['status'];
    message = json['message'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    if (this.data != null) {
      data['data'] = this.data.toJson();
    }
    data['status'] = this.status;
    data['message'] = this.message;
    return data;
  }
}

class DataRangeTimeServiceVO {
  List<DataRangeTimeServiceObjectVO> hoursInitial;
  DataRangeTimeServiceVO({this.hoursInitial});
  DataRangeTimeServiceVO.fromJson(Map<String, dynamic> json) {
    if(json['hours'].toString().isEmpty){
    }else{
      if (json['hours'] != null) {
        hoursInitial = new List<DataRangeTimeServiceObjectVO>();
        json['hours'].forEach((v) { hoursInitial.add(new DataRangeTimeServiceObjectVO.fromJson(v)); });
      }
    }
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.hoursInitial != null) {
      data['hours'] = this.hoursInitial.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DataRangeTimeServiceObjectVO {
  List<DataRangeTimeServiceInfoVO> hours;
  DataRangeTimeServiceObjectVO({this.hours});
  DataRangeTimeServiceObjectVO.fromJson(Map<String, dynamic> json) {
    if(json['hours'].toString().isEmpty){
    }else{
      if (json['hours'] != null) {
        hours = new List<DataRangeTimeServiceInfoVO>();
        json['hours'].forEach((v) { hours.add(new DataRangeTimeServiceInfoVO.fromJson(v)); });
      }
    }
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.hours != null) {
      data['hours'] = this.hours.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DataRangeTimeServiceInfoVO {
  int id;
  String open;
  String close;
  bool select=false;
  DataRangeTimeServiceInfoVO({this.id, this.open, this.close});
  DataRangeTimeServiceInfoVO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    open = json['open'];
    close = json['close'].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['open'] = this.open;
    data['close'] = this.close;
    return data;
  }
}