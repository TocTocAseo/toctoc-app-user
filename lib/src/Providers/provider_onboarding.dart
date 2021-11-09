import 'dart:io';

import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_register_user_VO.dart';
import 'package:toc_toc/src/Models/data_user_VO.dart';

class ProviderOnboarding with ChangeNotifier{

  bool _viewPwdOld = true;
  bool _viewPwd = true;
  bool _viewPwdConfirm = true;
  bool _viewKeyBoard = false;
  bool _loadingBtn = false;
  bool _acceptTerms = false;
  bool _animWelcome = true;
  String? _emailRecovery = '';
  File? _imageUser;
  DataRegisterUserVO _dataUserRegister = DataRegisterUserVO();
  DataUserVO? _dataUserVO;
  String _phoneVerify = '';
  String _code = '';
  String _nameUser = '';

  String get code {
    return _code;
  }
  set code (String code){
    this._code = code;
  }
  DataUserVO? get dataUserVO{
    return _dataUserVO;
  }
  set dataUserVO (DataUserVO? dataUserVO){
    this._dataUserVO = dataUserVO;
    notifyListeners();
  }
 bool get viewPwdOld {
    return _viewPwdOld;
  }
  set viewPwdOld(bool viewPwdOld) {
    this._viewPwdOld = viewPwdOld;
    notifyListeners();
  }

 bool get viewPwd {
    return _viewPwd;
  }
  set viewPwd(bool viewPwd) {
    this._viewPwd = viewPwd;
    notifyListeners();
  }

   bool get viewPwdConfirm {
    return _viewPwdConfirm;
  }
  set viewPwdConfirm(bool viewPwdConfirm) {
    this._viewPwdConfirm = viewPwdConfirm;
    notifyListeners();
  }

  bool get viewKeyBoard {
    return _viewKeyBoard;
  }
  set viewKeyBoard(bool viewKeyBoard) {
    this._viewKeyBoard = viewKeyBoard;
    notifyListeners();
  }

  bool get loadingBtn {
    return _loadingBtn;
  }
  set loadingBtn(bool loadingBtn) {
    this._loadingBtn = loadingBtn;
    notifyListeners();
  }

  bool get acceptTerms {
    return _acceptTerms;
  }
  set acceptTerms(bool acceptTerms) {
    this._acceptTerms = acceptTerms;
    notifyListeners();
  }

 bool get animWelcome {
    return _animWelcome;
  }
  set animWelcome(bool animWelcome) {
    this._animWelcome = animWelcome;
    notifyListeners();
  }

    String? get emailRecovery {
    return _emailRecovery;
  }
  set emailRecovery(String? emailRecovery) {
    this._emailRecovery = emailRecovery;
    notifyListeners();
  }

   File? get imageUser {
    return _imageUser;
  }
  set imageUser(File? imageUser) {
    this._imageUser = imageUser;
    notifyListeners();
  }

  DataRegisterUserVO get dataUserRegister {
    return _dataUserRegister;
  }
  set dataUserRegister(DataRegisterUserVO dataUserRegister) {
    this._dataUserRegister = dataUserRegister;
    notifyListeners();
  }

  String get phoneVerify {
    return _phoneVerify;
  }
  set phoneVerify(String phoneVerify) {
    this._phoneVerify = phoneVerify;
    notifyListeners();
  }

  String get nameUser {
    return _nameUser;
  }
  set nameUser(String nameUser) {
    this._nameUser = nameUser;
    notifyListeners();
  }

}