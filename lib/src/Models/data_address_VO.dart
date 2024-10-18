import 'package:toc_toc/src/Models/data_cities_VO.dart';
import 'package:toc_toc/src/Models/data_district_VO.dart';

class ResponseAddress {
  int? code;
  DataAddressVO? data;
  bool? status;
  String? message;
  ResponseAddress({ this.code, this.data, this.status, this.message});
  ResponseAddress.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    data = json['data'] != null ? new DataAddressVO.fromJson(json['data']) : null;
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

class DataAddressVO {
  List<DataAddressInfoVO>? items;
  DataAddressVO({this.items});
  DataAddressVO.fromJson(Map<String, dynamic> json) {
    if(json['items'].toString().isEmpty){
    }else{
      if (json['items'] != null) {
        items = [];
        json['items'].forEach((v) { items!.add(new DataAddressInfoVO.fromJson(v)); });
      }
    }
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
class DataAddressInfoVO {
  int? id;
  String? typeStreet;
  String? neighborhood;
  String? name;
  String? typeHouse;
  String? street;
  String? streetNumber;
  String? interior;
  String? numberInterior;
  String? indication;
  String? latitude;
  String? longitude;
  DataDistrictInfoVO? district;
  DataCitiesInfoVO? city;
  DataAddressInfoVO({this.id, this.typeStreet, this.neighborhood,this.name, this.typeHouse, this.street, this.streetNumber, this.interior, this.numberInterior, this.indication, this.latitude, this.longitude, this.district, this.city});
  DataAddressInfoVO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    typeStreet = json['typeStreet'];
    neighborhood = json['neighborhood'];
    name = json['name'];
    typeHouse = json['typeHouse'];
    street = json['street'];
    streetNumber = json['streetNumber'];
    interior = json['interior'];
    numberInterior = json['numberInterior'];
    indication = json['Indication'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    district = json['district'] != null ? new DataDistrictInfoVO.fromJson(json['district']) : null;
    city = json['city'] != null ? new DataCitiesInfoVO.fromJson(json['city']) : null;
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['typeStreet'] = this.typeStreet;
    data['neighborhood'] = this.neighborhood;
    data['name'] = this.name;
    data['typeHouse'] = this.typeHouse;
    data['street'] = this.street;
    data['streetNumber'] = this.streetNumber;
    data['interior'] = this.interior;
    data['numberInterior'] = this.numberInterior;
    data['Indication'] = this.indication;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    if (this.district != null) {
      data['district'] = this.district!.toJson();
    }
    if (this.city != null) {
      data['city'] = this.city!.toJson();
    }
    return data;
  }
}