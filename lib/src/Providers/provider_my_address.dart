import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_address_VO.dart';
import 'package:toc_toc/src/Models/data_cities_VO.dart';
import 'package:toc_toc/src/Models/data_countries_VO.dart';
import 'package:toc_toc/src/Models/data_district_VO.dart';
import 'package:toc_toc/src/Models/data_new_address.dart';
import 'package:toc_toc/src/Models/data_property_VO.dart';
import 'package:toc_toc/src/Models/data_states_VO.dart';
import 'package:toc_toc/src/Models/data_types_property_VO.dart';
import 'package:toc_toc/src/Models/data_types_via_VO.dart';

class ProviderMyAddress with ChangeNotifier{

  int? _page = 0;
  int _totalPage = 0;
  bool _loadingView = true;
  bool _loadingMarker = true;
  bool _viewEmpty = false;
  bool _loadingBtn = false;
  List<DataCountriesInfoVO> _countries = [];
  DataCountriesInfoVO? _countrySelect;
  List<DataStatesInfoVO> _states = [];
  DataStatesInfoVO? _stateSelect;
  List<DataCitiesInfoVO> _cities = [];
  DataCitiesInfoVO? _citySelect;
  List<DataDistrictInfoVO> _district = [];
  DataDistrictInfoVO? _districtSelect;
  List<DataTypesViaVO> _typesVia = [];
  DataTypesViaVO? _typeViaSelect;
  List<DataPropertyVO> _property = [];
  DataPropertyVO? _propertySelect;
  List<DataTypesPropertyVO> _typesProperty = [];
  DataTypesPropertyVO? _typePropertySelect;
  String? _address = '';
  double _latAddress = 0.0;
  double _lonAddress = -0.0;
  bool _enableGeoCode = false;
  bool _viewMarker = false;
  DataNewAddress? _newAddress;
  List<DataAddressInfoVO> _addressList = [];
  DataAddressInfoVO? _addressSelect;

 int? get page {
    return _page;
  }
  set page(int? page) {
    this._page = page;
    notifyListeners();
  }

  int get totalPage {
    return _totalPage;
  }
  set totalPage(int totalPage) {
    this._totalPage = totalPage;
    notifyListeners();
  }

  bool get loadingView {
    return _loadingView;
  }
  set loadingView(bool loadingView) {
    this._loadingView = loadingView;
    notifyListeners();
  }

  bool get loadingMarker {
    return _loadingMarker;
  }
  set loadingMarker(bool loadingMarker) {
    this._loadingMarker = loadingMarker;
    notifyListeners();
  }

  bool get viewEmpty {
    return _viewEmpty;
  }
  set viewEmpty(bool viewEmpty) {
    this._viewEmpty = viewEmpty;
    notifyListeners();
  }

  bool get loadingBtn {
    return _loadingBtn;
  }
  set loadingBtn(bool loadingBtn) {
    this._loadingBtn = loadingBtn;
    notifyListeners();
  }

  List<DataCountriesInfoVO> get countries {return _countries;}
  set countries(List<DataCountriesInfoVO> countries) {
    this._countries=countries;
    notifyListeners();
  }
  set addCountry(DataCountriesInfoVO country) {
    this._countries.add(country);
    notifyListeners();
  }
  DataCountriesInfoVO? get countrySelect {return _countrySelect;}
  set countrySelect(DataCountriesInfoVO? countrySelect) {
    this._countrySelect = countrySelect;
    notifyListeners();
  }

  List<DataStatesInfoVO> get states {return _states;}
  set states(List<DataStatesInfoVO> states) {
    this._states=states;
    notifyListeners();
  }
  set addState(DataStatesInfoVO state) {
    this._states.add(state);
    notifyListeners();
  }
  DataStatesInfoVO? get stateSelect {return _stateSelect;}
  set stateSelect(DataStatesInfoVO? stateSelect) {
    this._stateSelect = stateSelect;
    notifyListeners();
  }

  List<DataCitiesInfoVO> get cities {return _cities;}
  set cities(List<DataCitiesInfoVO> cities) {
    this._cities=cities;
    notifyListeners();
  }
  set addCity(DataCitiesInfoVO city) {
    this._cities.add(city);
    notifyListeners();
  }
  DataCitiesInfoVO? get citySelect {return _citySelect;}
  set citySelect(DataCitiesInfoVO? citySelect) {
    this._citySelect = citySelect;
    notifyListeners();
  }

  List<DataDistrictInfoVO> get district {return _district;}
  set district(List<DataDistrictInfoVO> district) {
    this._district=district;
    notifyListeners();
  }
  set addDistrict(DataDistrictInfoVO district) {
    this._district.add(district);
    notifyListeners();
  }
  DataDistrictInfoVO? get districtSelect {return _districtSelect;}
  set districtSelect(DataDistrictInfoVO? districtSelect) {
    this._districtSelect = districtSelect;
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

  DataTypesViaVO? get typeViaSelect {
    return _typeViaSelect;
  }
  set typeViaSelect(DataTypesViaVO? typeViaSelect) {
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

  DataPropertyVO? get propertySelect {
    return _propertySelect;
  }
  set propertySelect(DataPropertyVO? propertySelect) {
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

  DataTypesPropertyVO? get typePropertySelect {
    return _typePropertySelect;
  }
  set typePropertySelect(DataTypesPropertyVO? typePropertySelect) {
    this._typePropertySelect = typePropertySelect;
    notifyListeners();
  }

 String? get address {
    return _address;
  }
  set address(String? address) {
    this._address = address;
    notifyListeners();
  }

  double get latAddress {
    return _latAddress;
  }
  set latAddress(double latAddress) {
    this._latAddress = latAddress;
    notifyListeners();
  }

  double get lonAddress {
    return _lonAddress;
  }
  set lonAddress(double lonAddress) {
    this._lonAddress = lonAddress;
    notifyListeners();
  }

  bool get enableGeoCode {
    return _enableGeoCode;
  }
  set enableGeoCode(bool enableGeoCode) {
    this._enableGeoCode = enableGeoCode;
    notifyListeners();
  }

  bool get viewMarker {
    return _viewMarker;
  }
  set viewMarker(bool viewMarker) {
    this._viewMarker = viewMarker;
    notifyListeners();
  }

  DataNewAddress? get newAddress {return _newAddress;}
  set newAddress(DataNewAddress? newAddress) {
    this._newAddress = newAddress;
    notifyListeners();
  }

  List<DataAddressInfoVO> get addressList {return _addressList;}
  set addressList(List<DataAddressInfoVO> addressList) {
    this._addressList=addressList;
    notifyListeners();
  }
  set addAddress(DataAddressInfoVO address) {
    this._addressList.add(address);
    notifyListeners();
  }
  DataAddressInfoVO? get addressSelect {
    return _addressSelect;
  }
  set addressSelect(DataAddressInfoVO? addressSelect) {
    this._addressSelect = addressSelect;
    notifyListeners();
  }

}