import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/faq/data_f_a_q.dart';
import 'package:toc_toc/src/Providers/provider_help_center.dart';
import 'package:toc_toc/src/Services/services_info_user.dart';
import 'package:toc_toc/src/UI/HelpCenter/Widgets/widgets_help_center.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/container_no_internet.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/back_handle.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class HelpCenterPage extends StatefulWidget {
  HelpCenter createState() => HelpCenter();
}
class HelpCenter extends State<HelpCenterPage>{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderHelpCenter provider;
  ServicesPets servicesPets = ServicesPets();


  @override
  void initState() {
    provider = Provider.of<ProviderHelpCenter>(this.context,listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.loadingView = true;
      provider.viewEmpty = false;
      provider.fac = [];
      provider.facSelect = null;
    });
    init();
    super.initState();
  }

  init()async{
    List<ItemsFaq>? temp = await servicesPets.serviceGetFaq(context);
    provider.fac = temp;
    Future.delayed(const Duration(milliseconds: 2500),(){provider.loadingView = false;});
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
    provider = Provider.of<ProviderHelpCenter>(this.context);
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
              color: CustomColors.white,
            ),
            /*Body form*/
            Container(
              margin: EdgeInsets.only(top: 70),
              child: SingleChildScrollView(child: _items(),),
            ),
            /*No internet*/
            ContainerNoInternet(),
            /*App Bar*/
            appBar(context,Strings.center_help,openMenuDrawer),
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
            FadeInDown(delay:Duration(milliseconds: 300),duration: Duration(milliseconds: 450),child: labelText(context, Strings.theme_tendency, Strings.font_semiBold, Dimens.fontSize16, TextAlign.start, Alignment.centerLeft, CustomColors.blackText)),
            SizedBox(height: 25),
            provider.loadingView?listLoading(context, 10, itemLoadingQuestion(context)):_listQuestion()
          ],
        ),
      ),
    );
  }

  _listQuestion(){
    return AnimationLimiter(
      child: ListView.builder(
        padding: EdgeInsets.all(0.0),
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: provider.fac?.length??0,
        scrollDirection: Axis.vertical,
        itemBuilder: (BuildContext context, int index){
          return AnimationConfiguration.staggeredList(
              position: index,
              delay: Duration(milliseconds: 250),
              duration: Duration(milliseconds: 700),
              child: SlideAnimation(
                verticalOffset: 50.0,
                curve: Curves.decelerate,
                child: FadeInAnimation(
                    child: itemQuestionHelpCenter(context, provider.fac?[index].name??"",provider.fac?[index],_openQuestion)
                ),
              )
          );
        },
      ),
    );
  }

  /*View menu drawer*/
  openMenuDrawer(){_scaffoldKey.currentState!.openDrawer();}

  /*View detail question*/
  _openQuestion(ItemsFaq? item) {
    provider.facSelect = item;
    functions.openHelpCenterDetail(context);
  }

}