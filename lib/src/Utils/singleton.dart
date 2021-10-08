import 'package:flutter/material.dart';

class Singleton {

  static final Singleton _instance = Singleton._internal();
  factory Singleton() => _instance;
  Singleton._internal(){
    //init
  }
  /*Global app context*/
  BuildContext? contextGlobal;
  /*Version app*/
  String? versionApp;
  /*Has connection*/
  bool hasConnection = true;
  /*Id item menu select*/
  int idItemMenu=1;

}