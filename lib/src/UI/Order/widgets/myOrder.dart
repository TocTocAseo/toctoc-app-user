import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:toc_toc/src/Models/data_history_order.dart';
import 'package:toc_toc/src/Providers/provider_Orders.dart';
import 'package:toc_toc/src/Services/services_order.dart';
import 'package:toc_toc/src/UI/Order/widgets/widget_order.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/back_handle.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/validators.dart';

class MyOrder extends StatefulWidget {
  const MyOrder({Key? key}) : super(key: key);

  @override
  _MyOrderState createState() => _MyOrderState();
}

class _MyOrderState extends State<MyOrder> {
  RefreshController refreshController = RefreshController(initialRefresh: false);
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  final servicesOrder = new ServicesOrder();
  late ProviderOrders providerOrders;

  @override
  void initState(){
    providerOrders = Provider.of<ProviderOrders>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) async {
      providerOrders.listHistoryOrder = [];
      _getOrders();
    });
    super.initState();
  }
  @override
  void dispose() {
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    providerOrders = Provider.of<ProviderOrders>(this.context);
    singleton.contextGlobal = context;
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
          builder: (context) {
            return _body(context);
          },
        ),
        backgroundColor: CustomColors.blue,
      ),
    );
  }
  Widget _body(BuildContext context){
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
            //Data
            providerOrders.listHistoryOrder ==null ?Container(
              child: containerEmpty(
                  context,
                  'assets/images/ic_empty_notifications.png',
                  Strings.notifications_empty,
                  Strings.services_empty_msg),
            )
                :Container(
              margin: EdgeInsets.only(top: 80),
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * 0.9,
                child: SmartRefresher(
                  enablePullDown: true,
                  enablePullUp: true,
                  header: MaterialClassicHeader(
                    color: CustomColors.white,
                    backgroundColor: CustomColors.blue,
                  ),
                  footer: ClassicFooter(
                    loadingText: 'Cargando...',
                    textStyle: TextStyle(
                        fontFamily: Strings.font_book,
                        fontSize: Dimens.fontSize17,
                        color: CustomColors.blue),
                  ),
                  physics: BouncingScrollPhysics(),
                  controller: refreshController,
                  onRefresh: _onRefresh,
                  child: ListView.builder(
                      padding: const EdgeInsets.all(8),
                      itemCount:
                      providerOrders.listHistoryOrder!.length,
                      itemBuilder: (BuildContext context, int index) {
                        return itemOldOrder(
                            context,
                            providerOrders.listHistoryOrder?[index],
                            _selectOrder);
                      }),
                ),
              ),
            ),
            appBar(context, Strings.my_orders, openMenuDrawer)
          ],
        ),
      ),
    );
  }
  /*Refresh list*/
  void _onRefresh() async {
    providerOrders.listHistoryOrder =null;
    _getOrders();
    refreshController.refreshCompleted();
    setState(() {
    });
  }


  _selectOrder(ItemsHistoryOrder? subOrder) {
    providerOrders.itemSelected = subOrder;
    functions.openSubOrders(context);
  }
  /*View menu drawer*/
  openMenuDrawer() {
    _scaffoldKey.currentState!.openDrawer();
  }

  _getOrders(){
    validators.connectionStatus(context, _eventGetOrders);
  }

  _eventGetOrders()async {
    List<ItemsHistoryOrder>? request = await (servicesOrder.serviceGetOrders(context));
    if (request != null) {
      providerOrders.listHistoryOrder = request;
    } else {
      functions.openSnackBarInfo(
          context, Strings.no_orders_history, CustomColors.red, 'ic_sad.png');
    }
  }
}