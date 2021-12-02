import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_create_order.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/Providers/provider_my_address.dart';
import 'package:toc_toc/src/Providers/provider_professionals.dart';
import 'package:toc_toc/src/Services/services_create_order.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class ProfessionalSelectedPage extends StatefulWidget {
  ProfessionalSelected createState() => ProfessionalSelected();
}

class ProfessionalSelected extends State<ProfessionalSelectedPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderProfessionals provider;
  late ProviderMyAddress providerAddress;
  late ProviderBookings providerBookings;
  late ProviderHome providerHome;
  late ProviderCreateOrder providerCreateOrder;
  final servicesCreateOrder = ServicesCreateOrder();

  @override
  void initState() {
    provider = Provider.of<ProviderProfessionals>(this.context, listen: false);
    providerAddress =
        Provider.of<ProviderMyAddress>(this.context, listen: false);
    providerBookings =
        Provider.of<ProviderBookings>(this.context, listen: false);
    providerHome = Provider.of<ProviderHome>(this.context, listen: false);
    providerCreateOrder = Provider.of<ProviderCreateOrder>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.loadingBtn = false;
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
    provider = Provider.of<ProviderProfessionals>(this.context);
    providerAddress = Provider.of<ProviderMyAddress>(this.context);
    providerBookings = Provider.of<ProviderBookings>(this.context);
    providerHome = Provider.of<ProviderHome>(this.context);
    providerCreateOrder = Provider.of<ProviderCreateOrder>(this.context);
    return WillPopScope(
      onWillPop: () {
        Navigator.of(context).pop({'update': true});
        return Future<bool>.value(true);
      },
      child: Scaffold(
        key: _scaffoldKey,
        drawer: Theme(
            data: Theme.of(context).copyWith(
              canvasColor: Colors.transparent,
            ),
            child: MenuDrawer()),
        body: Builder(
          builder: (context) {
            return _body(context);
          },
        ),
        resizeToAvoidBottomInset: false,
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
              color: CustomColors.grayBackground,
            ),
            /*Body form*/
            Container(
              margin: EdgeInsets.only(top: 100),
              child: SingleChildScrollView(
                child: _items(),
              ),
            ),
            /*App Bar*/
            appBarWithoutMenuDoubleLine(context, Strings.select_professionals),
          ],
        ),
      ),
    );
  }

  _items() {
    return Padding(
      padding: EdgeInsets.only(left: 25, right: 25, top: 30),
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
            _bodyInfo(),
            SizedBox(height: 15),
            _footer(),
          ],
        ),
      ),
    );
  }

  _bodyInfo() {
    return Container(
      padding: EdgeInsets.only(top: 15, bottom: 25, left: 20, right: 20),
      decoration: BoxDecoration(
          color: CustomColors.white,
          borderRadius: BorderRadius.all(Radius.circular(5)),
          border: Border.all(color: CustomColors.grayBorder, width: 1)),
      child: FadeIn(
        duration: Duration(milliseconds: 700),
        delay: Duration(milliseconds: 500),
        child: Column(
          children: [
            SizedBox(height: 25),
            Image(
              image: AssetImage('assets/images/img_logo_toctoc.png'),
              fit: BoxFit.cover,
              height: 30,
              width: 130,
            ),
            SizedBox(height: 40),
            labelText(
                context,
                Strings.experience_professional,
                Strings.font_bold,
                Dimens.fontSize20,
                TextAlign.center,
                Alignment.center,
                CustomColors.blackText),
            SizedBox(height: 25),
            labelText(
                context,
                Strings.professional_select,
                Strings.font_bold,
                Dimens.fontSize20,
                TextAlign.center,
                Alignment.center,
                CustomColors.blackText),
            SizedBox(height: 15),
            Container(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  /*Image professional*/
                  ZoomIn(
                    delay: Duration(milliseconds: 150),
                    duration: Duration(milliseconds: 500),
                    child: Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: CustomColors.grayBackground),
                      child: Stack(
                        children: [
                          Center(
                            child: Image(
                              image: AssetImage(
                                  'assets/images/img_logo_toctoc.png'),
                              fit: BoxFit.contain,
                              height: 40,
                              width: 40,
                            ),
                          ),
                          FadeIn(
                            duration: Duration(milliseconds: 550),
                            delay: Duration(milliseconds: 300),
                            child: ClipRRect(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(60)),
                              child: FadeInImage.assetNetwork(
                                fit: BoxFit.cover,
                                placeholder: '',
                                image: provider.professionalSelect!.photoUrl!,
                                height: 60,
                                width: 60,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      provider.professionalSelect?.fullname ?? "Marta Rojas",
                      textAlign: TextAlign.start,
                      maxLines: 2,
                      style: TextStyle(
                          fontFamily: Strings.font_bold,
                          fontSize: Dimens.fontSize20,
                          color: CustomColors.blue),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  _footer() {
    return Container(
      child: Row(
        children: [
          /*Btn accept*/
          Expanded(
              child: FadeInLeftBig(
                  duration: Duration(milliseconds: 500),
                  delay: Duration(milliseconds: 620),
                  child: btnCustomProfessional(
                      context,
                      _continueService,
                      Strings.accept,
                      CustomColors.blueDark,
                      CustomColors.blueDark,
                      CustomColors.white,
                      Strings.font_semiBold,
                      Dimens.fontSize18,
                      TextAlign.center,
                      15,
                      false))),
          SizedBox(width: 10),
          /*Btn change professional*/
          Expanded(
              child: FadeInRightBig(
                  duration: Duration(milliseconds: 500),
                  delay: Duration(milliseconds: 620),
                  child: btnCustomProfessional(
                      context,
                      _backService,
                      "Cambiar el profesional",
                      CustomColors.blue,
                      CustomColors.blue,
                      CustomColors.white,
                      Strings.font_semiBold,
                      Dimens.fontSize18,
                      TextAlign.center,
                      20,
                      false))),
        ],
      ),
    );
  }
  //Continue service
  _continueService(){
    functions.openFinishOrder(context);
  }

  /*Back service*/
  _backService() {
    Navigator.of(context).pop({'update': true});
  }
}
