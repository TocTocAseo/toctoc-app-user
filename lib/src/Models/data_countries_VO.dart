class ResponseCountries{
  int code;
  DataCountriesVO data;
  bool status;
  String message;
  ResponseCountries({ this.code, this.data, this.status, this.message});
  ResponseCountries.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataCountriesVO.fromJson(json['data']) : null;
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

class DataCountriesVO {
  List<DataCountriesInfoVO> items;
  DataCountriesVO({this.items});
  DataCountriesVO.fromJson(Map<String, dynamic> json) {
    if(json['items'].toString().isEmpty){
    }else{
      if (json['items'] != null) {
        items = new List<DataCountriesInfoVO>();
        json['items'].forEach((v) { items.add(new DataCountriesInfoVO.fromJson(v)); });
      }
    }
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.items != null) {
      data['items'] = this.items.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
class DataCountriesInfoVO {
  String id;
  String country;
  String callingCode;
  String currency;
  DataCountriesInfoVO({this.id, this.country, this.callingCode, this.currency});
  DataCountriesInfoVO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    country = json['country'];
    callingCode = json['callingCode'].toString();
    currency = json['currency'].toString();
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['country'] = this.country;
    data['callingCode'] = this.callingCode;
    data['currency'] = this.currency;
    return data;
  }
}