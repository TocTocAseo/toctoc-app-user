import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class WelcomeHomePage extends StatefulWidget {
  WelcomeHome createState() => WelcomeHome();
}
class WelcomeHome extends State<WelcomeHomePage>{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  ProviderHome provider;
  GlobalKey keyBtn = GlobalKey();

  @override
  void initState() {
    provider = Provider.of<ProviderHome>(this.context,listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    provider = Provider.of<ProviderHome>(this.context);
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
            ),
            /*Body form*/
            Center(
              child: Container(
                padding: EdgeInsets.only(top: 80, bottom: 30, left: 25, right: 25),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: AnimationConfiguration.toStaggeredList(
                    duration: const Duration(milliseconds: 200),
                    delay: Duration(milliseconds: 100),
                    childAnimationBuilder: (widget) => SlideAnimation(
                      verticalOffset: 0.0,
                      child: FadeInAnimation(
                        child: widget,
                      ),
                    ),
                    children: [
                      FadeIn(delay:Duration(milliseconds: 450),duration: Duration(milliseconds: 500),child: labelText(context, Strings.request_service, Strings.font_bold, Dimens.fontSize23, TextAlign.center, Alignment.topCenter, CustomColors.blackText)),
                      SizedBox(height: 20),
                      Pulse(
                        delay:Duration(milliseconds: 0),duration: Duration(milliseconds: 450),
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          child: Stack(
                            children: [
                              Image(
                                image: AssetImage('assets/images/img_welcome_home.png'),
                                fit: BoxFit.cover,
                                width: MediaQuery.of(context).size.width,
                              ),
                              Positioned(
                                bottom: 0, left: 0, right: 0,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 20, right: 20, bottom: 15, top: 15),
                                  child: Row(
                                    children: [
                                      Expanded(child: Bounce(delay:Duration(milliseconds: 650),duration: Duration(milliseconds: 450),child: btnCustom(context, _eventHome, Strings.request_here, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 20, false))),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 30),
                      FadeIn(delay:Duration(milliseconds: 450),duration: Duration(milliseconds: 500),child: labelText(context, Strings.remember_request, Strings.font_semiBold, Dimens.fontSize20, TextAlign.center, Alignment.topCenter, CustomColors.blackText)),
                    ],
                  ),
                )
              ),
            ),
            /*App Bar*/
            appBarOnlyLogo(context),
          ],
        ),
      ),
    );
  }

  /*Event for continue home*/
  _eventHome() async {
    prefs.viewWelcomeHome = "1";
    functions.openHomeSinceWelcome(context);
  }

}