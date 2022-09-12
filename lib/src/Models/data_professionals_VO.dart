class ResponseServicesProfessional{
  int? code;
  DataProfessionalsVO? data;
  bool? status;
  String? message;
  ResponseServicesProfessional({ this.code, this.data, this.status, this.message});
  ResponseServicesProfessional.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataProfessionalsVO.fromJson(json['data']) : null;
    status = json['status'];
    message = json['message'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = this.status;
    data['message'] = this.message;
    return data;
  }
}
class DataProfessionalsVO {
  int? totalItems;
  List<DataServiceProfessionalInfoVO>?items;
  DataProfessionalsVO({this.totalItems, this.items});
  DataProfessionalsVO.fromJson(Map<String, dynamic> json){
    totalItems = json['totalItems'];
    if(json['items'].toString().isEmpty){
    }else{
      if(json['items'] != null){
        items =[];
        json['items'].forEach((v){items!.add(new DataServiceProfessionalInfoVO.fromJson(v));});
      }
    }
  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['totalItems'] = this.totalItems;
    if(this.items != null){
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
class DataServiceProfessionalInfoVO{
  String? id;
  String? fullname;
  String? occupation;
  String? photoUrl;
  String? skill;
  int? rate;
  DataServiceProfessionalInfoVO({this.id, this.fullname, this.occupation, this.photoUrl, this.skill, this.rate});
  DataServiceProfessionalInfoVO.fromJson(Map<String, dynamic> json){
    id = json['professionalId'];
    fullname = json['professional_fullname'];
    occupation = json['professional_ocupation'];
    photoUrl = json['professional_photoUrl'];
    skill = json['professional_skill'];
    rate = json['professional_rate'];
  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['professionalId'] = this.id;
    data['professional_fullname'] = this.fullname;
    data['professional_ocupation'] = this.occupation;
    data['professional_photoUrl'] = this.photoUrl;
    data['professional_skill'] = this.skill;
    data['professional_rate'] = this.rate;
    return data;

  }
}