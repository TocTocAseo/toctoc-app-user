
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_onboarding.dart';
import 'package:toc_toc/src/Utils/colors.dart';

class ContainerLoadingAnim extends StatefulWidget{
  @override
  ContainerLoadingAnimState createState()=> ContainerLoadingAnimState();
}

class ContainerLoadingAnimState extends State<ContainerLoadingAnim> with SingleTickerProviderStateMixin{

  AnimationController? _controllerAnimation;
  ProviderOnboarding? providerOnboarding;

  @override
  void initState() {
    _controllerAnimation = AnimationController(vsync: this,duration: Duration(milliseconds: 2000));
    _controllerAnimation!.value=0;
    providerOnboarding = Provider.of<ProviderOnboarding>(this.context,listen: false);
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
    providerOnboarding = Provider.of<ProviderOnboarding>(this.context);
    return Visibility(
      visible: true,
      child: Container(
        color: CustomColors.transparent,
        padding: EdgeInsets.only(left: 0, right: 0, top: 0, bottom: 0),
        child: Container(
          child: Lottie.asset(
            'assets/anim/anim_bubbles.json',
            width: MediaQuery.of(context).size.width,
            height: 250,
            controller: _controllerAnimation,
            fit: BoxFit.contain,
            repeat: true,
            onLoaded: (composition) {
              _controllerAnimation!
                ..duration = composition.duration;
            },
          ),
        ),
      ),
    );
  }

  /*Init Animation*/
  _initAnimation() {
    _controllerAnimation!.duration = Duration(milliseconds: 2000);
    _controllerAnimation!.repeat();
  }
}