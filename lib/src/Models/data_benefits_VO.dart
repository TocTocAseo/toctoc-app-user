class ResponseBenefits{
  int code;
  DataBenefitsVO data;
  bool status;
  String message;
  ResponseBenefits({ this.code, this.data, this.status, this.message});
  ResponseBenefits.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataBenefitsVO.fromJson(json['data']) : null;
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

class DataBenefitsVO {
  List<DataBenefitsInfoVO> benefits;
  DataBenefitsVO({this.benefits});
  DataBenefitsVO.fromJson(Map<String, dynamic> json) {
    if(json['benefits'].toString().isEmpty){
    }else{
      if (json['benefits'] != null) {
        benefits = new List<DataBenefitsInfoVO>();
        json['benefits'].forEach((v) { benefits.add(new DataBenefitsInfoVO.fromJson(v)); });
      }
    }
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.benefits != null) {
      data['benefits'] = this.benefits.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DataBenefitsInfoVO {
  int id;
  String name;
  String value;
  bool select=false;
  DataBenefitsInfoVO({this.id, this.name, this.value, this.select});
  DataBenefitsInfoVO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    value = json['value'].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['value'] = this.value;
    return data;
  }
}