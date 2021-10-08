import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_professionals_VO.dart';

class ProviderProfessionals with ChangeNotifier{
  bool _loadingView = true;
  bool _viewEmpty = false;
  bool _loadingBtn = false;
  List<DataProfessionalsVO> _professionals = [];
  DataProfessionalsVO? _professionalSelect;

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

  List<DataProfessionalsVO> get professionals {
    return _professionals;
  }
  set professionals(List<DataProfessionalsVO> professionals) {
    this._professionals=professionals;
    notifyListeners();
  }

  set addProfessional(DataProfessionalsVO professional) {
    this._professionals.add(professional);
    notifyListeners();
  }

  DataProfessionalsVO? get professionalSelect {
    return _professionalSelect;
  }
  set professionalSelect(DataProfessionalsVO? professionalSelect) {
    this._professionalSelect = professionalSelect;
    notifyListeners();
  }

}