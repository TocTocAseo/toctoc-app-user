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
  AnimationController? _controllerAnimation;

  @override
  void initState() {
    _controllerAnimation = AnimationController(vsync: this,duration: Duration(milliseconds: 3500));
    _controllerAnimation!.value=0;
    _initAnimation();
    Future.delayed(const Duration(milliseconds: 4000),(){
      if(mounted){
        validateView();
      }

    });
    super.initState();
  }

  @override
  void dispose() {
    _controllerAnimation!.dispose();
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
      backgroundColor: CustomColors.white,
    );
  }

  Widget _body(BuildContext context) {
    return FadeIn(
      delay: Duration(milliseconds: 100),
      duration: Duration(milliseconds: 700),
      child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
              color: CustomColors.white,
              image: DecorationImage(
                fit: BoxFit.cover,
                  image: AssetImage('assets/images/img_background_splash.png')
              )
          ),
          child: Stack(
            children: [
              FadeIn(
                delay: Duration(milliseconds: 1800),
                duration: Duration(milliseconds: 700),
                child: Container(
                  child: Lottie.asset(
                    'assets/anim/anim_bubbles_splash.json',
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height*.5,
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
              FadeIn(
                delay: Duration(milliseconds: 1800),
                duration: Duration(milliseconds: 700),
                child: Container(
                  alignment: Alignment.bottomCenter,
                  child: Lottie.asset(
                    'assets/anim/anim_bubbles_splash.json',
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height*.5,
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
              Center(
                child: Container(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FadeIn(
                          delay: Duration(milliseconds: 900),
                          duration: Duration(milliseconds: 700),
                          child: Image(
                            image: AssetImage('assets/images/ic_logo_splash_1.png'),
                            fit: BoxFit.fill,
                            height: 50, width: 100,
                          ),
                        ),
                        SizedBox(width: 5),
                        ZoomIn(
                          delay: Duration(milliseconds: 2000),
                          duration: Duration(milliseconds: 700),
                          child: Swing(
                            delay: Duration(milliseconds: 3500),
                            duration: Duration(milliseconds: 700),
                            child: Image(
                              image: AssetImage('assets/images/ic_logo_splash_2.png'),
                              fit: BoxFit.cover,
                              height: 15, width: 15,
                            ),
                          ),
                        ),
                        SizedBox(width: 5),
                        FadeIn(
                          delay: Duration(milliseconds: 1700),
                          duration: Duration(milliseconds: 700),
                          child: Image(
                            image: AssetImage('assets/images/ic_logo_splash_3.png'),
                            fit: BoxFit.fill,
                            height: 50, width: 90,
                          ),
                        ),
                      ],
                    )
                ),
              ),
            ],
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
        functions.openHome(this.context);
      }
    }
  }

  /*Init Animation*/
  _initAnimation() async{
    _controllerAnimation!.duration = Duration(milliseconds: 3500);
    _controllerAnimation!.repeat();
  }

}