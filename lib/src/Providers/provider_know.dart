import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_pets_VO.dart';
import 'package:toc_toc/src/Models/faq/data_f_a_q.dart';
import 'package:toc_toc/src/Models/userKnow/DataComunication.dart';
import 'package:toc_toc/src/Models/userKnow/DataKnowUs.dart';

class ProviderKnow with ChangeNotifier{

  bool _loadingView = true;
  bool _loadingDetailView = true;
  List<DataPetsVO>? _pets = [];
  List<DataPetsVO>? _petsSelected = [];
  List<DataCommunicationVO>? _communication = [];
  List<DataCommunicationVO>? _communicationSelected = [];
  List<DataKnowUsVO>? _knowUs = [];
  List<DataKnowUsVO>? _knowUsSelected = [];

  String? _birthDay;

  String? get birthDay {
    return _birthDay;
  }
  set birthDay(String? birthDay) {
    this._birthDay = birthDay;
    notifyListeners();
  }

  bool get loadingView {
    return _loadingView;
  }
  set loadingView(bool loadingView) {
    this._loadingView = loadingView;
    notifyListeners();
  }

  bool get loadingDetailView {
    return _loadingDetailView;
  }
  set loadingDetailView(bool loadingDetailView) {
    this._loadingDetailView = loadingDetailView;
    notifyListeners();
  }
 //Pets
  List<DataPetsVO>? get pets {
    return _pets;
  }
  set pets(List<DataPetsVO>? pets) {
    this._pets=pets;
    notifyListeners();
  }
  List<DataPetsVO>? get petsSelected {
    return _petsSelected;
  }
  set petsSelected(List<DataPetsVO>? petsSelected) {
    this._petsSelected=petsSelected;
    notifyListeners();
  }
  set addPets(DataPetsVO pet) {
    this._pets?.add(pet);
    notifyListeners();
  }
  //Communication
  List<DataCommunicationVO>? get communication {
    return _communication;
  }
  set communication(List<DataCommunicationVO>? communication) {
    this._communication=communication;
    notifyListeners();
  }
  List<DataCommunicationVO>? get communicationSelected {
    return _communicationSelected;
  }
  set communicationSelected(List<DataCommunicationVO>? communicationSelected) {
    this._communicationSelected=communicationSelected;
    notifyListeners();
  }
  set addCommunication(DataCommunicationVO communication) {
    this._communication?.add(communication);
    notifyListeners();
  }
  //KnowUs
  List<DataKnowUsVO>? get knowUs {
    return _knowUs;
  }
  set knowUs(List<DataKnowUsVO>? knowUs) {
    this._knowUs=knowUs;
    notifyListeners();
  }
  List<DataKnowUsVO>? get knowUsSelected {
    return _knowUsSelected;
  }
  set knowUsSelected(List<DataKnowUsVO>? knowUsSelected) {
    this._knowUsSelected=knowUsSelected;
    notifyListeners();
  }
  set addKnowUs(DataKnowUsVO knowUs) {
    this._knowUs?.add(knowUs);
    notifyListeners();
  }

}