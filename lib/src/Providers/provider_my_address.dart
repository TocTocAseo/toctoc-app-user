import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_cities_VO.dart';
import 'package:toc_toc/src/Models/data_property_VO.dart';
import 'package:toc_toc/src/Models/data_types_property_VO.dart';
import 'package:toc_toc/src/Models/data_types_via_VO.dart';

class ProviderMyAddress with ChangeNotifier{

  bool _loadingView = true;
  bool _viewEmpty = false;
  bool _loadingBtn = false;
  List<DataCitiesVO> _cities = List<DataCitiesVO>();
  DataCitiesVO _citySelect;
  List<DataTypesViaVO> _typesVia = List<DataTypesViaVO>();
  DataTypesViaVO _typeViaSelect;
  List<DataPropertyVO> _property = List<DataPropertyVO>();
  DataPropertyVO _propertySelect;
  List<DataTypesPropertyVO> _typesProperty = List<DataTypesPropertyVO>();
  DataTypesPropertyVO _typePropertySelect;
  String _address = '';
  double _latAddress = 0.0;
  double _lonAddress = -0.0;
  bool _enableGeoCode = false;
  bool _viewMarker = false;

  get loadingView {
    return _loadingView;
  }
  set loadingView(bool loadingView) {
    this._loadingView = loadingView;
    notifyListeners();
  }

  get viewEmpty {
    return _viewEmpty;
  }
  set viewEmpty(bool viewEmpty) {
    this._viewEmpty = viewEmpty;
    notifyListeners();
  }

  get loadingBtn {
    return _loadingBtn;
  }
  set loadingBtn(bool loadingBtn) {
    this._loadingBtn = loadingBtn;
    notifyListeners();
  }

  List<DataCitiesVO> get cities {
    return _cities;
  }
  set cities(List<DataCitiesVO> cities) {
    this._cities=cities;
    notifyListeners();
  }

  set addCity(DataCitiesVO city) {
    this._cities.add(city);
    notifyListeners();
  }

  get citySelect {
    return _citySelect;
  }
  set citySelect(DataCitiesVO citySelect) {
    this._citySelect = citySelect;
    notifyListeners();
  }

  List<DataTypesViaVO> get typesVia {
    return _typesVia;
  }
  set typesVia(List<DataTypesViaVO> typesVia) {
    this._typesVia=typesVia;
    notifyListeners();
  }

  set addTypeVia(DataTypesViaVO typeVia) {
    this._typesVia.add(typeVia);
    notifyListeners();
  }

  get typeViaSelect {
    return _typeViaSelect;
  }
  set typeViaSelect(DataTypesViaVO typeViaSelect) {
    this._typeViaSelect = typeViaSelect;
    notifyListeners();
  }

  List<DataPropertyVO> get property {
    return _property;
  }
  set property(List<DataPropertyVO> property) {
    this._property=property;
    notifyListeners();
  }

  set addProperty(DataPropertyVO property) {
    this._property.add(property);
    notifyListeners();
  }

  get propertySelect {
    return _propertySelect;
  }
  set propertySelect(DataPropertyVO propertySelect) {
    this._propertySelect = propertySelect;
    notifyListeners();
  }

  List<DataTypesPropertyVO> get typesProperty {
    return _typesProperty;
  }
  set typesProperty(List<DataTypesPropertyVO> typesProperty) {
    this._typesProperty=typesProperty;
    notifyListeners();
  }

  set addTypeProperty(DataTypesPropertyVO typeProperty) {
    this._typesProperty.add(typeProperty);
    notifyListeners();
  }

  get typePropertySelect {
    return _typePropertySelect;
  }
  set typePropertySelect(DataTypesPropertyVO typePropertySelect) {
    this._typePropertySelect = typePropertySelect;
    notifyListeners();
  }

  get address {
    return _address;
  }
  set address(String address) {
    this._address = address;
    notifyListeners();
  }

  get latAddress {
    return _latAddress;
  }
  set latAddress(double latAddress) {
    this._latAddress = latAddress;
    notifyListeners();
  }

  get lonAddress {
    return _lonAddress;
  }
  set lonAddress(double lonAddress) {
    this._lonAddress = lonAddress;
    notifyListeners();
  }

  get enableGeoCode {
    return _enableGeoCode;
  }
  set enableGeoCode(bool enableGeoCode) {
    this._enableGeoCode = enableGeoCode;
    notifyListeners();
  }

  get viewMarker {
    return _viewMarker;
  }
  set viewMarker(bool viewMarker) {
    this._viewMarker = viewMarker;
    notifyListeners();
  }

}