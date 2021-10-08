
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_global.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class ContainerNoInternet extends StatefulWidget{
  @override
  ContainerNoInternetState createState()=> ContainerNoInternetState();
}

class ContainerNoInternetState extends State<ContainerNoInternet> with SingleTickerProviderStateMixin{

  AnimationController? _controllerAnimation;
  late ProviderGlobal providerGlobal;

  @override
  void initState() {
    _controllerAnimation = AnimationController(vsync: this,duration: Duration(seconds: 3));
    _controllerAnimation!.value=0;
    providerGlobal = Provider.of<ProviderGlobal>(this.context,listen: false);
    _initAnimation();
    super.initState();
  }

  @override
  void dispose() {
    _controllerAnimation!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    providerGlobal = Provider.of<ProviderGlobal>(this.context);
    return Visibility(
      visible: !providerGlobal.hasConnection,
      child: Container(
        color: CustomColors.grayBackground,
        padding: EdgeInsets.only(left: 30, right: 30, top: 30, bottom: 30),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 20),
              Container(
                child: Lottie.asset(
                  'assets/anim/anim_no_internet.json',
                  width: 200,
                  height: 200,
                  controller: _controllerAnimation,
                  fit: BoxFit.contain,
                  repeat: true,
                  onLoaded: (composition) {
                    _controllerAnimation!
                      ..duration = composition.duration;
                  },
                ),
              ),
              Text(
                Strings.ooh,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize24,
                    color: CustomColors.blackText
                ),
              ),
              SizedBox(height: 10),
              Text(
                Strings.no_internet_message,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: Strings.font_semiBold,
                    fontSize: Dimens.fontSize17,
                    color: CustomColors.blackText
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  /*Init Animation*/
  _initAnimation(){
    _controllerAnimation!.duration = Duration(milliseconds: 2500);
    _controllerAnimation!.repeat();
  }

}