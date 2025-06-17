import 'package:animate_do/animate_do.dart';
import 'package:feature_discovery/feature_discovery.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:toc_toc/src/Models/data_services_VO.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_global.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/Services/services_bookings.dart';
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
import 'package:toc_toc/src/Utils/validators.dart';

import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  Home createState() => Home();
}

class Home extends State<HomePage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderHome provider;
  late ProviderBookings providerBookings;
  late ProviderGlobal providerG;
  final servicesBookings = new ServicesBookings();
  ConnectionAdmin connectionStatus = ConnectionAdmin();
  String idShowCoachMenu = 'keyMenu';
  String idShowCoachService = 'keyService';
  RefreshController refreshController =
      RefreshController(initialRefresh: false);
  var limit = 10;

  @override
  void initState() {
   // connectionStatus.initialize('www.google.com');
    provider = Provider.of<ProviderHome>(this.context, listen: false);
    providerG = Provider.of<ProviderGlobal>(this.context, listen: false);
    providerBookings = Provider.of<ProviderBookings>(this.context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) async {

      connectionStatus.checkConnection().then((value) {
        print("Initial connection status: $value");
        providerG.hasConnection = value;
      });

      provider.page = 0;
      provider.totalPage = 0;
      provider.loadingView = true;
      provider.viewEmpty = false;
      provider.serviceSelect = null;
      provider.services = [];
      providerBookings.tip =0;
      providerBookings.selectedDays = {};
      if (prefs.viewTutorialHome == '0') {
        FeatureDiscovery.discoverFeatures(
            context, <String>[idShowCoachMenu, idShowCoachService]);
        prefs.viewTutorialHome = '1';
      }
    });
    _services();
    super.initState();
  }

/*  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }*/

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
    provider = Provider.of<ProviderHome>(this.context);
    providerG = Provider.of<ProviderGlobal>(this.context);
    connectionStatus.connectionChange.listen((value) {
      print("validate internet connection $value");
      providerG.hasConnection = value;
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
        body:Builder(
          builder: (context) {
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
            provider.viewEmpty
                ? Center(
                    child: containerEmpty(
                        context,
                        'assets/images/ic_empty_notifications.png',
                        Strings.notifications_empty,
                        Strings.services_empty_msg))
                : Container(
                    margin: EdgeInsets.only(top: 70),
                    child: SmartRefresher(
                      enablePullDown: true,
                      enablePullUp: provider.services.length ==
                              ((provider.page!) + 1) * limit
                          ? true
                          : false,
                      footer: ClassicFooter(
                        loadingText: 'Cargando...',
                        textStyle: TextStyle(
                            fontFamily: Strings.font_book,
                            fontSize: Dimens.fontSize17,
                            color: CustomColors.blue),
                      ),
                      header: MaterialClassicHeader(
                        color: CustomColors.white,
                        backgroundColor: CustomColors.blue,
                      ),
                      physics: BouncingScrollPhysics(),
                      controller: refreshController,
                      onRefresh: _onRefresh,
                      onLoading: _onLoading,
                      child: SingleChildScrollView(
                        child: _items(),
                      ),
                    ),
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
                        featureId:
                            idShowCoachMenu, // Unique id that identifies this overlay.
                        targetColor: CustomColors.blue,
                        textColor: CustomColors.white,
                        backgroundColor: CustomColors.blackText,
                        backgroundOpacity: 0.9,
                        contentLocation: ContentLocation.below,
                        title: Text(
                          Strings.msg_tutorial_home_menu,
                          style: TextStyle(
                              fontSize: Dimens.fontSize19,
                              fontFamily: Strings.font_book),
                        ),
                        pulseDuration: Duration(seconds: 1),
                        enablePulsingAnimation: true,
                        overflowMode: OverflowMode.extendBackground,
                        openDuration: Duration(seconds: 1),
                        tapTarget: Image(
                          fit: BoxFit.cover,
                          image: AssetImage('assets/images/ic_menu.png'),
                          height: 30,
                          width: 30,
                        ),
                        child: Container(
                          height: 20,
                          width: 20,
                          decoration:
                              BoxDecoration(color: CustomColors.transparent),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
            /*App Bar*/
            appBarNotification(context, Strings.schedule_service, openMenuDrawer, goNotification, providerG.icon),
          ],
        ),
      ),
    );
  }

  _listItems() {
    return AnimationLimiter(
      child: ListView.builder(
        padding: EdgeInsets.all(0.0),
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: provider.services.length,
        scrollDirection: Axis.vertical,
        itemBuilder: (BuildContext context, int index) {
          return AnimationConfiguration.staggeredList(
              position: index,
              delay: Duration(milliseconds: 250),
              duration: Duration(milliseconds: 700),
              child: SlideAnimation(
                verticalOffset: 50.0,
                curve: Curves.decelerate,
                child: FadeInAnimation(
                  child: itemHome(context, idShowCoachService,
                      provider.services[index], _openService),
                ),
              ));
        },
      ),
    );
  }

  _items() {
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
            FadeInDown(
                delay: Duration(milliseconds: 300),
                duration: Duration(milliseconds: 450),
                child: labelText(
                    context,
                    Strings.select_type_service,
                    Strings.font_semiBold,
                    Dimens.fontSize16,
                    TextAlign.center,
                    Alignment.topCenter,
                    CustomColors.blackText)),
            SizedBox(height: 20),
            provider.loadingView
                ? listLoading(
                    this.context, 10, itemLoadingServiceHome(this.context))
                : _listItems()
          ],
        ),
      ),
    );
  }

  /*View menu drawer*/
  openMenuDrawer() {
    _scaffoldKey.currentState!.openDrawer();
  }
  goNotification(){
    functions.goNotifications(context);
  }
  /*View service*/
  _openService(DataServicesInfoVO item) {
    if(prefs.dataUser!="0"){
      provider.serviceSelect = item;
      if(provider.serviceSelect?.type == "gang"){
        functions.openBookingGangHome(context);
      }else{
        functions.openBookingHome(context);
      }
    }else{
      functions.openLogin(context);
    }
  }

  _eventTimeOutServices() {
    _services();
  }

  /*List services*/
  _services() {
    validators.connectionStatus(context, _eventServices);
  }

  _eventServices() async {
    if(provider.page == 0 ){
      provider.services = [];
    }

    var request = await (servicesBookings.services(
        this.context, limit, provider.page, _eventTimeOutServices));
    if (request!.property != null) {
      await Future.delayed(Duration(milliseconds: 500));
      for (var item in request.property!) {
        provider.addService = item;
      }
      provider.totalPage = request.totalPages;
      provider.loadingView = false;
      provider.viewEmpty = false;
    } else {
      if (provider.services.length != 0) {
        provider.viewEmpty = false;
        provider.loadingView = false;
      } else {
        provider.viewEmpty = true;
        provider.loadingView = false;
        if(provider.page == 0){
          provider.services = [];
        }

      }
    }
  }

  /*Refresh list*/
  void _onRefresh() async {
    await Future.delayed(Duration(milliseconds: 1000));
    provider.viewEmpty = false;
    provider.loadingView = true;
    provider.page = 0;
    provider.services = [];
    _services();
    refreshController.refreshCompleted();
  }

  /*Refresh list loading*/
  void _onLoading() async {
    await Future.delayed(Duration(milliseconds: 1000));
    if (mounted) if (provider.services.length ==
        ((provider.page!) + 1) * limit) {
      provider.page = (provider.page!) + 1;
      _services();
      refreshController.loadComplete();
    }
  }
}
