import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:toc_toc/src/Models/Notifications/data_get_notifications.dart';
import 'package:toc_toc/src/Providers/provider_global.dart';
import 'package:toc_toc/src/Providers/provider_notifications.dart';
import 'package:toc_toc/src/Services/services_notification.dart';
import 'package:toc_toc/src/UI/Notifications/Widgets/widgets_notifications.dart';
import 'package:toc_toc/src/UI/Widgets/container_no_internet.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_default.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/back_handle.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class NotificationsPage extends StatefulWidget {
  final bool can;
  NotificationsPage({Key? key, required this.can}) : super(key: key);
  Notifications createState() => Notifications();
}
class Notifications extends State<NotificationsPage>{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderNotifications provider;
  ServicesNotifications servicesNotifications = ServicesNotifications();
  late ProviderGlobal providerGlobal;
  RefreshController refreshController =
  RefreshController(initialRefresh: false);
  @override
  void initState() {
    provider = Provider.of<ProviderNotifications>(this.context,listen: false);
    providerGlobal = Provider.of<ProviderGlobal>(this.context,listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.loadingView = true;
      provider.viewEmpty = false;
      providerGlobal.icon = "ic_bell.png";
    });
    init();
    super.initState();
  }

  init()async{
    List<ItemsNotifications>? notifications = await servicesNotifications.serviceNotifications(context);
    provider.notificationsList = notifications;
    Future.delayed(const Duration(milliseconds: 2500),(){provider.loadingView = false;});
  }

  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
    provider = Provider.of<ProviderNotifications>(this.context);
    providerGlobal = Provider.of<ProviderGlobal>(this.context);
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
            provider.notificationsList?.length ==0?
            Center(
                child: containerEmpty(context, 'assets/images/ic_empty_notifications.png', Strings.notifications_empty, Strings.notifications_empty_msg)
            ):
            Container(
              margin: EdgeInsets.only(top: 70),
              child:SmartRefresher(
                enablePullDown: true,
                enablePullUp: true,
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
                child: SingleChildScrollView(child: provider.loadingView?
                Padding(padding: const EdgeInsets.only(top: 10), child: listLoading(this.context, 10, itemLoadingNotification(this.context)),)
                    :_listNotifications(),),
              ),
            ),
            /*No internet*/
            ContainerNoInternet(),
            /*App Bar*/
            Builder(builder: (context){
              if(widget.can){
                //_onRefresh();
                //singleton.idItemMenu = 1;
                return appBarFinishOrder(context, Strings.notifications);
               // return appBarWithoutMenuNotif(context, Strings.notifications, (){functions.openHome(context);});
              }else{
                return appBar(context, Strings.notifications, (){
                  _onRefresh();
                  openMenuDrawer();
                });
              }
            },)
           // appBar(context,Strings.notifications,openMenuDrawer),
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
          itemCount: provider.notificationsList?.length??0,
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
                      child: itemNotifications(context, provider.notificationsList![index],_removeNotification)
                  ),
                )
            );
          },
        ),
      ),
    );
  }
  /*Refresh list*/
  void _onRefresh() async {
    await Future.delayed(Duration(milliseconds: 1000));
    provider.viewEmpty = false;
    provider.loadingView = true;
    provider.notificationsList =[];
    init();
    refreshController.refreshCompleted();
  }

  /*Refresh list loading*/
  void _onLoading() async {
    await Future.delayed(Duration(milliseconds: 1000));
    init();
      refreshController.loadComplete();
    }

  _removeNotification(int id)async{
    bool deleteNotification = await servicesNotifications.serviceDeleteNotification(context,id);
    if (deleteNotification){
      _onRefresh();
      dialogDefault(context, '', Strings.acept_notification,
          Strings.accept, () {
            Navigator.pop(context);
          });
    }else{
      functions.openSnackBarInfo(
          context, Strings.error_delete_notification, CustomColors.red, 'ic_sad.png');
    }
  }
  /*View menu drawer*/
  openMenuDrawer(){
    _onRefresh();
    _scaffoldKey.currentState!.openDrawer();}

}