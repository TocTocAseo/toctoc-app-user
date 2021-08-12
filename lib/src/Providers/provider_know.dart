import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_pets_VO.dart';

class ProviderKnow with ChangeNotifier{

  bool _loadingView = true;
  bool _loadingDetailView = true;
  List<DataPetsVO> _pets = List<DataPetsVO>();

  get loadingView {
    return _loadingView;
  }
  set loadingView(bool loadingView) {
    this._loadingView = loadingView;
    notifyListeners();
  }

  get loadingDetailView {
    return _loadingDetailView;
  }
  set loadingDetailView(bool loadingDetailView) {
    this._loadingDetailView = loadingDetailView;
    notifyListeners();
  }

  List<DataPetsVO> get pets {
    return _pets;
  }
  set pets(List<DataPetsVO> pets) {
    this._pets=pets;
    notifyListeners();
  }

  set addPets(DataPetsVO pet) {
    this._pets.add(pet);
    notifyListeners();
  }

}