import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_onboarding.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class WelcomePage extends StatefulWidget {
  Welcome createState() => Welcome();
}
class Welcome extends State<WelcomePage> with SingleTickerProviderStateMixin{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  ProviderOnboarding provider;
  AnimationController _controllerAnimation;

  @override
  void initState() {
    _controllerAnimation = AnimationController(vsync: this,duration: Duration(milliseconds: 4000));
    _controllerAnimation.value=0;
    provider = Provider.of<ProviderOnboarding>(this.context,listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.loadingBtn = false;
      provider.animWelcome = true;
    });
    _initAnimation();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    provider = Provider.of<ProviderOnboarding>(this.context);
    return WillPopScope(
      onWillPop: (){return;},
      child: Scaffold(
        key: _scaffoldKey,
        body: Builder(
          builder: (context){
            return _body(context);
          },
        ),
        backgroundColor: CustomColors.blue,
      ),
    );
  }

  Widget _body(BuildContext context) {
    return SafeArea(
      child: Container(
        width: MediaQuery.of(context).size.width,
        child: Stack(
          children: [
            /*Background*/
            Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              color: CustomColors.white,
              child: Image(
                height: MediaQuery.of(context).size.height, width: MediaQuery.of(context).size.width,
                fit: BoxFit.cover,
                image: AssetImage('assets/images/img_background_welcome.png'),
              ),
            ),
            /*Body form*/
            Center(
              child: FadeIn(
                delay: Duration(milliseconds: 650),
                duration: Duration(milliseconds: 600),
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 450),
                  padding: EdgeInsets.only(top: 30, bottom: 30, left: 25, right: 25),
                  margin: EdgeInsets.only(left: 25, right: 25, top: 30, bottom: 30),
                  decoration: BoxDecoration(
                    borderRadius: provider.animWelcome?BorderRadius.all(Radius.circular(200)):BorderRadius.all(Radius.circular(12)),
                    color: CustomColors.transparent,
                    //shape: provider.animWelcome?BoxShape.circle:BoxShape.rectangle,
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage('assets/images/img_background_flurry.png')
                    )
                  ),
                  child: !provider.animWelcome?Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: AnimationConfiguration.toStaggeredList(
                      duration: const Duration(milliseconds: 200),
                      delay: Duration(milliseconds: 100),
                      childAnimationBuilder: (widget) => SlideAnimation(
                        verticalOffset: 25.0,
                        child: FadeInAnimation(
                          child: widget,
                        ),
                      ),
                      children: [
                        labelText(context, Strings.welcome, Strings.font_semiBold, Dimens.fontSize23, TextAlign.center, Alignment.topCenter, CustomColors.blueText),
                        labelText(context, provider.dataUserRegister.fullName.toString(), Strings.font_semiBold, Dimens.fontSize23, TextAlign.center, Alignment.topCenter, CustomColors.blackText),
                        SizedBox(height: 25),
                        labelText(context, Strings.msg_verification_user+provider.dataUserRegister.email.toString()+Strings.msg_verification_user_2, Strings.font_medium, Dimens.fontSize17, TextAlign.center, Alignment.topCenter, CustomColors.blackText),
                        SizedBox(height: 25),
                        Row(
                          children: [
                            Expanded(child: btnCustom(context, _eventContinueLogin, Strings.log_in, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 20, false)),
                          ],
                        )
                      ],
                    ),
                  ):
                  Container(
                    child: Lottie.asset(
                      'assets/anim/anim_register.json',
                      width: 250,
                      height: 250,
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
              ),
            ),
          ],
        ),
      ),
    );
  }

  /*Event for continue login*/
  _eventContinueLogin() async {
    await Future.delayed(Duration(milliseconds: 500));
    _openLogin();
  }

  /*View Login*/
  _openLogin() async{
    functions.openLoginReset(context);
  }

  /*Init Animation*/
  _initAnimation() async{
    await Future.delayed(Duration(milliseconds: 800));
    _controllerAnimation.duration = Duration(milliseconds: 2500);
    _controllerAnimation.forward();
    await Future.delayed(Duration(milliseconds: 2900));
    provider.animWelcome = false;
  }

}