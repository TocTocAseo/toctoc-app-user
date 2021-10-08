import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_notifications.dart';
import 'package:toc_toc/src/UI/Notifications/Widgets/widgets_notifications.dart';
import 'package:toc_toc/src/UI/Widgets/container_no_internet.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/back_handle.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class NotificationsPage extends StatefulWidget {
  Notifications createState() => Notifications();
}
class Notifications extends State<NotificationsPage>{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderNotifications provider;

  @override
  void initState() {
    provider = Provider.of<ProviderNotifications>(this.context,listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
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
    provider = Provider.of<ProviderNotifications>(this.context);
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
                child: containerEmpty(context, 'assets/images/ic_empty_notifications.png', Strings.notifications_empty, Strings.notifications_empty_msg)
            ):
            Container(
              margin: EdgeInsets.only(top: 70),
              child: SingleChildScrollView(child: provider.loadingView?
              Padding(padding: const EdgeInsets.only(top: 10), child: listLoading(this.context, 10, itemLoadingNotification(this.context)),)
                  :_listNotifications(),),
            ),
            /*No internet*/
            ContainerNoInternet(),
            /*App Bar*/
            appBar(context,Strings.notifications,openMenuDrawer),
          ],
        ),
      ),
    );
  }

  _listNotifications(){
    return Padding(
      padding: const EdgeInsets.only(left: 15,right: 15, top: 15),
      child: AnimationLimiter(
        child: ListView.builder(
          padding: EdgeInsets.all(0.0),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: 6,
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
                      child: itemNotifications(context)
                  ),
                )
            );
          },
        ),
      ),
    );
  }

  /*View menu drawer*/
  openMenuDrawer(){_scaffoldKey.currentState!.openDrawer();}

}