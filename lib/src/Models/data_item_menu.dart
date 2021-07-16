import 'package:flutter/material.dart';

class DataItemMenu {
  int idItem;
  GlobalKey key;
  String nameItem;
  String iconItem;
  bool select = false;
  DataItemMenu({this.idItem,this.key,this.nameItem,this.iconItem,this.select});
}