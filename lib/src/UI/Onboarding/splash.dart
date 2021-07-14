import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class SplashPage extends StatefulWidget {
  Splash createState() => Splash();
}
class Splash extends State<SplashPage> with SingleTickerProviderStateMixin{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  AnimationController _controllerAnimation;

  @override
  void initState() {
    _controllerAnimation = AnimationController(vsync: this,duration: Duration(milliseconds: 3500));
    _controllerAnimation.value=0;
    _initAnimation();
    Future.delayed(const Duration(milliseconds: 4000),(){validateView();});
    super.initState();
  }

  @override
  void dispose() {
    _controllerAnimation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      body: Builder(
        builder: (context){
          return _body(context);
        },
      ),
      backgroundColor: CustomColors.transparent,
    );
  }

  Widget _body(BuildContext context) {
    return Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
            color: CustomColors.white,
            image: DecorationImage(
              fit: BoxFit.cover,
                image: AssetImage('assets/images/img_background_splash.png')
            )
        ),
        child: FadeIn(
          duration: Duration(milliseconds: 900),
          delay: Duration(milliseconds: 100),
          child: Container(
            child: Lottie.asset(
              'assets/anim/anim_splash.json',
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              controller: _controllerAnimation,
              fit: BoxFit.contain,
              repeat: true,
              onLoaded: (composition) {
                _controllerAnimation
                  ..duration = composition.duration;
              },
            ),
          ),
        ),
      );
  }

  /*Validate which view to show, depending on whether you are logged in or not or if not view tour*/
  validateView() {
    if(prefs.viewTour=='0'){
      functions.openTour(this.context);
    } else{
      if(prefs.uidUser=='0'){
        functions.openSelectAccess(this.context);
      } else{
        //functions.openHome(this.context);
      }
    }
  }

  /*Init Animation*/
  _initAnimation() async{
    _controllerAnimation.duration = Duration(milliseconds: 3500);
    _controllerAnimation.forward();
  }

}