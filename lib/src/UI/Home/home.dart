import 'package:animate_do/animate_do.dart';
import 'package:feature_discovery/feature_discovery.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_global.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/UI/Home/Widgets/widgets_home.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/container_no_internet.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/back_handle.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/connection_admin.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class HomePage extends StatefulWidget {
  Home createState() => Home();
}
class Home extends State<HomePage>{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  ProviderHome provider;
  ProviderGlobal providerGlobal;
  ConnectionAdmin connectionStatus = ConnectionAdmin.getInstance();
  String idShowCoachMenu = 'keyMenu';
  String idShowCoachService = 'keyService';

  @override
  void initState() {
    connectionStatus.initialize('www.google.com');
    provider = Provider.of<ProviderHome>(this.context,listen: false);
    providerGlobal = Provider.of<ProviderGlobal>(this.context,listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      if(prefs.viewTutorialHome=='0'){
        FeatureDiscovery.discoverFeatures(context,<String> [idShowCoachMenu,idShowCoachService]);
        prefs.viewTutorialHome = '1';
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
    provider = Provider.of<ProviderHome>(this.context);
    providerGlobal = Provider.of<ProviderGlobal>(this.context);
    connectionStatus.connectionListen.listen((value){
      providerGlobal.hasConnection = value;
    });
    return WillPopScope(
      onWillPop: backHandle.callToast,
      child: Scaffold(
        key: _scaffoldKey,
        drawer: Theme(
            data: Theme.of(context).copyWith(
              canvasColor: Colors.transparent,
            ),
            child: MenuDrawer()),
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
              color: CustomColors.grayLightBackground,
            ),
            /*Body form*/
            Container(
              margin: EdgeInsets.only(top: 70),
              child: SingleChildScrollView(child: _items(),),
            ),
            /*No internet*/
            ContainerNoInternet(),
            /*Container for tutorial menu*/
            Align(
              alignment: Alignment.topLeft,
              child: Column(
                children: [
                  SizedBox(height: 25),
                  Row(
                      children: [
                        SizedBox(width: 20),
                        DescribedFeatureOverlay(
                          featureId: idShowCoachMenu, // Unique id that identifies this overlay.
                          targetColor: CustomColors.blue,
                          textColor: CustomColors.white,
                          backgroundColor: CustomColors.blackText,
                          backgroundOpacity: 0.9,
                          contentLocation: ContentLocation.below,
                          title: Text(
                            Strings.msg_tutorial_home_menu,
                            style: TextStyle(fontSize: Dimens.fontSize19,fontFamily: Strings.font_book),
                          ),
                          pulseDuration: Duration(seconds: 1),
                          enablePulsingAnimation: true,
                          overflowMode: OverflowMode.extendBackground,
                          openDuration: Duration(seconds: 1),
                          tapTarget: Image(
                            fit: BoxFit.cover,
                            image: AssetImage('assets/images/ic_menu.png'),
                            height: 30, width: 30,
                          ),
                          child: Container(
                            height: 20,width: 20,
                            decoration: BoxDecoration(color: CustomColors.transparent),
                          ),
                        )
                      ],
                  ),
                ],
              ),
            ),
            /*App Bar*/
            appBar(context,Strings.schedule_service,openMenuDrawer),
          ],
        ),
      ),
    );
  }

  _items(){
    return Padding(
      padding: EdgeInsets.only(left: 20, right: 20, bottom: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: AnimationConfiguration.toStaggeredList(
          duration: const Duration(milliseconds: 200),
          delay: Duration(milliseconds: 80),
          childAnimationBuilder: (widget) => SlideAnimation(
            verticalOffset: 0.0,
            child: FadeInAnimation(
              child: widget,
            ),
          ),
          children: [
            SizedBox(height: 25),
            FadeInDown(delay:Duration(milliseconds: 300),duration: Duration(milliseconds: 450),child: labelText(context, Strings.select_type_service, Strings.font_semiBold, Dimens.fontSize16, TextAlign.center, Alignment.topCenter, CustomColors.blackText)),
            SizedBox(height: 20),
            itemHome(context, idShowCoachService, Strings.house, Strings.house_message, 'assets/images/ic_house.png', _openService),
            SizedBox(height: 20),
            itemHome(context, '', Strings.office, Strings.office_message, 'assets/images/ic_office.png', _openService),
            SizedBox(height: 20),
            itemHome(context, '', Strings.brigade, Strings.brigade_message, 'assets/images/ic_brigade.png', _openService),
            SizedBox(height: 20),
            itemHome(context, '', Strings.punctual_services, Strings.punctual_services_message, 'assets/images/ic_services.png', _openService),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  /*View menu drawer*/
  openMenuDrawer(){_scaffoldKey.currentState.openDrawer();}

  /*View service*/
  _openService() {
    functions.openBookingHome(context);
  }

}