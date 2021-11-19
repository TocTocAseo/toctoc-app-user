import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_professionals_VO.dart';

class ProviderProfessionals with ChangeNotifier{
  bool _loadingView = true;
  bool _viewEmpty = false;
  bool _loadingBtn = false;
  List<DataServiceProfessionalInfoVO?> _professionals = [];
  DataServiceProfessionalInfoVO? _professionalSelect;



  bool get loadingView {
    return _loadingView;
  }
  set loadingView(bool loadingView) {
    this._loadingView = loadingView;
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

  List<DataServiceProfessionalInfoVO?> get professionals {
    return _professionals;
  }
  set professionals(List<DataServiceProfessionalInfoVO?> professionals) {
    this._professionals=professionals;
    notifyListeners();
  }

  set addProfessional(DataServiceProfessionalInfoVO? professional) {
    this._professionals.add(professional);
    notifyListeners();
  }

  DataServiceProfessionalInfoVO? get professionalSelect {
    return _professionalSelect;
  }
  set professionalSelect(DataServiceProfessionalInfoVO? professionalSelect) {
    this._professionalSelect = professionalSelect;
    notifyListeners();
  }

}