import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_help_center.dart';
import 'package:toc_toc/src/UI/HelpCenter/Widgets/widgets_help_center.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/snack_bar_internet.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class HelpCenterDetailPage extends StatefulWidget {
  HelpCenterDetail createState() => HelpCenterDetail();
}
class HelpCenterDetail extends State<HelpCenterDetailPage>{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderHelpCenter provider;

  @override
  void initState() {
    provider = Provider.of<ProviderHelpCenter>(this.context,listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.loadingDetailView = true;
    });
    init();
    super.initState();
  }

  init()async{
    Future.delayed(const Duration(milliseconds: 2500),(){provider.loadingDetailView = false;});
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
    provider = Provider.of<ProviderHelpCenter>(this.context);
    return Scaffold(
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
            /*Background white*/
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: MediaQuery.of(context).size.height*.5,
                width: MediaQuery.of(context).size.width,
                color: CustomColors.white,
              ),
            ),
            /*Body form*/
            Container(
              margin: EdgeInsets.only(top: 70),
              child: SingleChildScrollView(child: _items(),),
            ),
            /*Bar internet*/
            Align(
              alignment: Alignment.bottomCenter,
              child: SnackBarInternet(),
            ),
            /*App Bar*/
            appBarWithoutMenu(context,Strings.center_help),
          ],
        ),
      ),
    );
  }

  _items(){
    return Padding(
      padding: EdgeInsets.only(left: 0, right: 0, bottom: 20),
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
            FadeIn(delay:Duration(milliseconds: 300),duration: Duration(milliseconds: 450),child: labelText(context, Strings.theme_tendency, Strings.font_semiBold, Dimens.fontSize20, TextAlign.center, Alignment.center, CustomColors.blackText)),
            SizedBox(height: 20),
            detailHelpCenter(context, provider.loadingDetailView, provider.facSelect)
          ],
        ),
      ),
    );
  }

}