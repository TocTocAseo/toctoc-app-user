import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_my_address.dart';
import 'package:toc_toc/src/UI/MyAddress/Widgets/widgets_my_address.dart';
import 'package:toc_toc/src/UI/Widgets/container_no_internet.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/back_handle.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class MyAddressPage extends StatefulWidget {
  MyAddress createState() => MyAddress();
}
class MyAddress extends State<MyAddressPage>{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  ProviderMyAddress provider;

  @override
  void initState() {
    provider = Provider.of<ProviderMyAddress>(this.context,listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.loadingView = true;
      provider.viewEmpty = false;
    });
    init();
    super.initState();
  }

  init()async{
    Future.delayed(const Duration(milliseconds: 2500),(){provider.loadingView = false;});
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
    provider = Provider.of<ProviderMyAddress>(this.context);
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
            provider.viewEmpty?
            Center(
                child: containerEmpty(context, 'assets/images/ic_empty_notifications.png', Strings.my_address_empty, Strings.my_address_empty_msg)
            ):
            Container(
              margin: EdgeInsets.only(top: 70),
              child: SingleChildScrollView(child: provider.loadingView?
              Padding(padding: const EdgeInsets.only(top: 10), child: listLoading(this.context, 10, itemLoadingAddress(this.context)),)
                  :_listAddress(),),
            ),
            /*No internet*/
            ContainerNoInternet(),
            /*Footer option*/
            Align(alignment:Alignment.bottomCenter,child: _footer(),),
            /*App Bar*/
            appBar(context,Strings.my_address,openMenuDrawer),
          ],
        ),
      ),
    );
  }

  _listAddress() {
    return Padding(
      padding: const EdgeInsets.only(left: 15,right: 15, top: 15, bottom: 60),
      child: AnimationLimiter(
        child: ListView.builder(
          padding: EdgeInsets.all(0.0),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: 8,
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
                      child: itemAddress(context,_openDetailAddress)
                  ),
                )
            );
          },
        ),
      ),
    );
  }

  _footer() {
    return Container(
      height: 70,
      padding: EdgeInsets.only(left: 50, right: 50, bottom: 5),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: CustomColors.gradientWhite
        ),
      ),
      child: Row(
        children: [
          Expanded(child: btnCustom(context, _addAddress, Strings.add_location, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 20, false)),
        ],
      ),
    );
  }

  /*View menu drawer*/
  openMenuDrawer(){_scaffoldKey.currentState.openDrawer();}

  /*View detail address*/
  _openDetailAddress() {
  }

  /*View add address*/
  _addAddress() {
    functions.openAddAddress(context);
  }

}