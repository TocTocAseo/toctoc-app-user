import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_global.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/connection_admin.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class SnackBarInternet extends StatefulWidget{
  @override
  SnackBarInternetState createState()=> SnackBarInternetState();
}

class SnackBarInternetState extends State<SnackBarInternet> with SingleTickerProviderStateMixin{
  late AnimationController controller;
  late Animation<Offset> offset;
  late ProviderGlobal providerGlobal;
  ConnectionAdmin connectionStatus = ConnectionAdmin();//.getInstance();

  @override
  void initState() {
    controller = AnimationController(vsync: this, duration: Duration(milliseconds: 400), reverseDuration: Duration(milliseconds: 700),);
    offset = Tween<Offset>(begin: const Offset(0.0, 1.0), end: const Offset(0.0, -0.5),).animate(controller);
    providerGlobal = Provider.of<ProviderGlobal>(this.context,listen: false);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      connectionStatus.checkConnection().then((value) {
       value == false ? controller.forward() :   Future.delayed(const Duration(milliseconds: 1000),(){ controller.reverse();});
      });
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    providerGlobal = Provider.of<ProviderGlobal>(this.context);

    connectionStatus.connectionChange.listen((value){
      value == false ? controller.forward() : Future.delayed(const Duration(milliseconds: 1000),(){ controller.reverse();});
    });

    return SlideTransition(
      position: offset,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        margin: EdgeInsets.only(left: 10, right: 10),
        padding: EdgeInsets.only(top: 5, bottom: 5, left: 15, right: 15),
        width: double.maxFinite,
        height: 50,
        decoration: BoxDecoration(
            color: providerGlobal.hasConnection?CustomColors.green:CustomColors.red,
            borderRadius: BorderRadius.all(Radius.circular(15))
        ),
        child: Center(
          child: Text(
            providerGlobal.hasConnection?Strings.internet:Strings.error_internet,
            style: TextStyle(
                color: CustomColors.white,
                //fontFamily: Strings.font_pro_semiBold,
                fontSize: Dimens.fontSize13
            ),
          ),
        ),
      ),
    );
  }
}