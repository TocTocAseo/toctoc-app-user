import 'package:flutter/material.dart';

class Singleton {

  static final Singleton _instance = Singleton._internal();
  factory Singleton() => _instance;
  Singleton._internal(){
  }
  /*Global app context*/
  BuildContext? contextGlobal;
  /*Version app*/
  String? versionApp;
  /*Has connection*/
  //bool hasConnection = false;
  /*Id item menu select*/
  int idItemMenu=1;

}