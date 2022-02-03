import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:intl/intl.dart';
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

class HistorialOrders extends StatefulWidget {
  @override
  _HistorialOrdersState createState() => _HistorialOrdersState();
}

class _HistorialOrdersState extends State<HistorialOrders> {
  DateTime _startDate = DateTime.now();
  DateTime _finishDate = DateTime.now();
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  final servicesOrder = new ServicesOrder();
  late ProviderOrders providerOrders;
  bool hasData = false;


  RefreshController refreshController =
  RefreshController(initialRefresh: false);
  @override
  void initState() {
    providerOrders = Provider.of<ProviderOrders>(this.context, listen: false);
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
            Container(
              margin: EdgeInsets.only(top: 80),
              child: Column(
                children: [
                  _header(),
                  SizedBox(height: 10),
                  hasData
                      ? Container(
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height * 0.5,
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
                        )
                      : Container(
                          child: Column(
                          children: [
                            Container(
                              width: MediaQuery.of(context).size.width * 0.6,
                              child: Image(
                                image: AssetImage(
                                    'assets/images/ic_empty_notifications.png'),
                              ),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Text(
                              "Está muy vacío",
                              style: TextStyle(
                                  fontFamily: Strings.font_bold,
                                  fontSize: Dimens.fontSize19,
                                  color: CustomColors.blue),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 30),
                              child: Text(
                                Strings.no_orders_history,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontFamily: Strings.font_light,
                                    fontSize: Dimens.fontSize17,
                                    color: CustomColors.fontDarkBlueText),
                              ),
                            ),
                          ],
                        )),
                ],
              ),
            ),
            appBar(context, Strings.history_order, openMenuDrawer)
          ],
        ),
      ),
    );
  }

  _selectOrder(ItemsHistoryOrder? subOrder) {
    providerOrders.itemSelected = subOrder;
    functions.openSubOrders(context);
  }
/*Refresh list*/
  void _onRefresh() async {
    await Future.delayed(Duration(milliseconds: 1000));
    _startDate = DateTime.now();
    _finishDate = DateTime.now();
    refreshController.refreshCompleted();
    hasData = false;
    setState(() {

    });
  }

  _header() {
    return Padding(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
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
              SizedBox(height: 20),
              Text(
                "Selecciona las fechas",
                style: TextStyle(
                    fontFamily: Strings.font_semiBold,
                    fontSize: Dimens.fontSize19,
                    color: CustomColors.blackText),
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  startDate(),
                  SizedBox(
                    width: 15,
                  ),
                  finishDate()
                ],
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  btnCustom(
                      context,
                      searchHistory,
                      "Buscar",
                      CustomColors.blue,
                      CustomColors.blue,
                      CustomColors.white,
                      Strings.font_semiBold,
                      Dimens.fontSize15,
                      TextAlign.center,
                      30,
                      false),
                ],
              ),
              SizedBox(height: 10),
              Divider(
                color: CustomColors.gray,
                height: 2,
              )
            ],
          ),
        ));
  }

  /*Calendar start date*/
  Widget startDate() {
    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width*0.40,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: CustomColors.blue.withOpacity(0.3),
                spreadRadius: 0.5,
                blurRadius: 10,
                offset: Offset(0, 1), // changes position of shadow
              ),
            ],
          ),
          child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                  primary: CustomColors.white,
                  shadowColor: CustomColors.blue,
                  shape: new RoundedRectangleBorder(
                    borderRadius: new BorderRadius.circular(5),
                  )),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 1, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      DateFormat("yyyy-MM-dd").format(_startDate) ==
                              DateFormat("yyyy-MM-dd").format(DateTime.now())
                          ? "Fecha inicio"
                          : DateFormat("yyyy-MM-dd")
                              .format(_startDate)
                              .toString(),
                      style: TextStyle(
                          fontFamily: Strings.font_medium,
                          fontSize: Dimens.fontSize13,
                          color: CustomColors.gray),
                    ),
                    SizedBox(width: 2),
                    Container(
                        width: 20,
                        height: 20,
                        child: Image(
                          image: AssetImage('assets/images/ic_arrow_drop.png'),
                        ))
                  ],
                ),
              ),
              onPressed: () {
                showDatePicker(
                        context: context,
                        initialDate:
                            _startDate == null ? DateTime.now() : _startDate,
                        firstDate: DateTime(2020),
                        lastDate: DateTime.now())
                    .then((date) => {
                          setState(() {
                            _startDate = date!;
                          })
                        });
              }),
        )
      ],
    );
  }

  /*Calendar finish date*/
  Widget finishDate() {
    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width*0.40,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: CustomColors.blue.withOpacity(0.3),
                spreadRadius: 0.5,
                blurRadius: 10,
                offset: Offset(0, 1), // changes position of shadow
              ),
            ],
          ),
          child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                  primary: CustomColors.white,
                  shape: new RoundedRectangleBorder(
                    borderRadius: new BorderRadius.circular(5),
                  )),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 2, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      DateFormat("yyyy-MM-dd").format(_finishDate) ==
                              DateFormat("yyyy-MM-dd").format(DateTime.now())
                          ? "Fecha final"
                          : DateFormat("yyyy-MM-dd")
                              .format(_finishDate)
                              .toString(),
                      style: TextStyle(
                          fontFamily: Strings.font_medium,
                          fontSize: Dimens.fontSize13,
                          color: CustomColors.gray),
                    ),
                    SizedBox(width: 2),
                    Container(
                        width: 20,
                        height: 20,
                        child: Image(
                          image: AssetImage('assets/images/ic_arrow_drop.png'),
                        ))
                  ],
                ),
              ),
              onPressed: () {
                showDatePicker(
                        context: context,
                        initialDate:
                            _finishDate == null ? DateTime.now() : _finishDate,
                        firstDate: _startDate,
                        lastDate: DateTime.now()
                        // DateTime.now()
                        )
                    .then((date) => {
                          setState(() {
                            _finishDate = date!;
                          })
                        });
              }),
        )
      ],
    );
  }

  //Search all he orders that was made it
  searchHistory() {
    validators.connectionStatus(context, _eventSearchHistory);
  }

  _eventSearchHistory() async {
    if (DateFormat("yyyy-MM-dd").format(_startDate) ==
            DateFormat("yyyy-MM-dd").format(DateTime.now()) ||
        DateFormat("yyyy-MM-dd").format(_finishDate) ==
            DateFormat("yyyy-MM-dd").format(DateTime.now())) {
      functions.openSnackBarInfoYellow(context, Strings.no_date_history,
          CustomColors.yellow, 'ic_prevention.png');
    } else {
      List<ItemsHistoryOrder>? request =
          await (servicesOrder.serviceGetHistoryOrder(
              context,
              DateFormat("yyyy-MM-dd").format(_startDate).toString(),
              DateFormat("yyyy-MM-dd").format(_finishDate).toString()));
      if (request != null) {
        hasData = true;
        providerOrders.listHistoryOrder = request;
      } else {
        hasData = false;
        functions.openSnackBarInfo(
            context, Strings.no_orders_history, CustomColors.red, 'ic_sad.png');
      }
    }
  }

  /*View menu drawer*/
  openMenuDrawer() {
    _onRefresh();
    _scaffoldKey.currentState!.openDrawer();
  }
}
