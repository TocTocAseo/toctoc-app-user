import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_history_order.dart';
import 'package:toc_toc/src/Models/order/activity_response.dart';
import 'package:toc_toc/src/Models/order/area_response.dart';
import 'package:toc_toc/src/Providers/provider_Orders.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/validators.dart';
import 'package:transparent_image/transparent_image.dart';

class DetailSubOrder extends StatefulWidget {
  @override
  _DetailSubOrderState createState() => _DetailSubOrderState();
}

class _DetailSubOrderState extends State<DetailSubOrder> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderOrders providerOrders;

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
    return Scaffold(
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
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /*Professional selected*/
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 25),
                        child: Container(
                          decoration: BoxDecoration(
                              color:
                                  CustomColors.backgroundBlue.withOpacity(0.80),
                              border: Border.all(
                                  color: CustomColors.blue, width: 1),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5))),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 30, horizontal: 8),
                            child: Row(
                              children: [
                                /*Image*/
                                Padding(
                                  padding: const EdgeInsets.only(left: 10),
                                  child: Container(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(100)),
                                      child: FadeInImage.memoryNetwork(
                                        fit: BoxFit.fill,
                                        placeholder: kTransparentImage,
                                        image: providerOrders.itemSelected!
                                                .professional?.photoUrl ??
                                            'assets/images/img_logo_toctoc.png',
                                        height: 70,
                                        width: 70,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                /*Information*/
                                Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                          providerOrders.itemSelected!
                                                  .professional?.fullname ??
                                              "",
                                          style: TextStyle(
                                              fontFamily: Strings.font_semiBold,
                                              fontSize: Dimens.fontSize19,
                                              color: CustomColors.black)),
                                      SizedBox(height: 5),
                                      Text(
                                        "Profesional de limpieza",
                                        style: TextStyle(
                                            fontFamily: Strings.font_book,
                                            fontSize: Dimens.fontSize14,
                                            color: CustomColors.black),
                                      )
                                    ]),
                                SizedBox(width: 30),
                                /*Redirect button*/
                                Column(
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Navigator.pop(context);
                                      },
                                      child: Image(
                                        fit: BoxFit.cover,
                                        image: AssetImage(
                                            'assets/images/ic_go_blue.png'),
                                        height: 30,
                                        width: 30,
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                          "Servicio No." +
                              (providerOrders.subOrder?.id ?? 0).toString(),
                          style: TextStyle(
                              fontFamily: Strings.font_semiBold,
                              fontSize: Dimens.fontSize19,
                              color: CustomColors.blue)),
                      SizedBox(height: 10),
                      Divider(
                        height: 1,
                        color: CustomColors.gray,
                      ),
                      SizedBox(height: 20),
                      /*Date*/
                      Text("Fecha y hora en la que se agenda el servicio",
                          style: TextStyle(
                              fontFamily: Strings.font_semiBold,
                              fontSize: Dimens.fontSize16,
                              color: CustomColors.black)),
                      Row(
                        children: [
                          Text(
                              validators.formatDate(
                                      DateFormat("yyyy-MM-dd").parse(
                                          providerOrders.subOrder?.date ?? ""),
                                      'dd \'de\' MMMM',
                                      'es_CO') +
                                  " - " +
                                  (providerOrders.subOrder?.startHour ?? "0") +
                                  ":00",
                              style: TextStyle(
                                  fontFamily: Strings.font_book,
                                  fontSize: Dimens.fontSize14,
                                  color: CustomColors.black)),
                        ],
                      ),
                      SizedBox(height: 10),
                      Divider(
                        color: CustomColors.gray,
                        height: 1,
                      ),
                      SizedBox(height: 20),
                      /*Directions*/
                      Text("Dirección del servicio",
                          style: TextStyle(
                              fontFamily: Strings.font_semiBold,
                              fontSize: Dimens.fontSize16,
                              color: CustomColors.black)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                              providerOrders.itemSelected!.address!.typeStreet! +
                                  ' ' +
                                  providerOrders
                                      .itemSelected!.address!.street! +
                                  ' # ' +
                                  providerOrders
                                      .itemSelected!.address!.streetNumber!,
                              style: TextStyle(
                                  fontFamily: Strings.font_book,
                                  fontSize: Dimens.fontSize14,
                                  color: CustomColors.black)),
                          Visibility(
                            visible: providerOrders
                                    .itemSelected!.address!.interior! !=
                                "",
                            child: Text(
                                '-' +
                                    providerOrders
                                        .itemSelected!.address!.interior!,
                                style: TextStyle(
                                    fontFamily: Strings.font_book,
                                    fontSize: Dimens.fontSize14,
                                    color: CustomColors.black)),
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text("Indicaciones: ",
                              style: TextStyle(
                                  fontFamily: Strings.font_semiBold,
                                  fontSize: Dimens.fontSize16,
                                  color: CustomColors.black)),
                          Text(
                              providerOrders
                                      .itemSelected!.address?.indication ??
                                  "",
                              style: TextStyle(
                                  fontFamily: Strings.font_book,
                                  fontSize: Dimens.fontSize14,
                                  color: CustomColors.black)),
                        ],
                      ),
                      SizedBox(height: 10),
                      Divider(
                        color: CustomColors.gray,
                        height: 1,
                      ),
                      SizedBox(height: 5),
                      _type(providerOrders.itemSelected),
                      SizedBox(height: 10),
                      (providerOrders.itemSelected?.gifts?.length??0) != 0 ?
                      Visibility(
                        visible: (providerOrders.itemSelected?.gifts?.length??0) != 0 ,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("¡Beneficios Extra!",
                                style: TextStyle(
                                    fontFamily: Strings.font_bold,
                                    fontSize: Dimens.fontSize16,
                                    color: CustomColors.black)),
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image(
                                  height: 20,
                                  width: 20,
                                  fit: BoxFit.cover,
                                  image: AssetImage(
                                      'assets/images/ic_star_select.png'),
                                ),
                                SizedBox(width: 10),
                                Text(
                                    providerOrders.itemSelected?.gifts?[0].gift?.giftProperties?.name?? "",
                                    style: TextStyle(
                                        fontFamily: Strings.font_book,
                                        fontSize: Dimens.fontSize16,
                                        color: CustomColors.black)),
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                btnCustom(
                                    context,
                                    () {
                                        functions.openStatusService(context);
                                    },
                                    Strings.watch_status,
                                    CustomColors.blueDark,
                                    CustomColors.blueDark,
                                    CustomColors.white,
                                    Strings.font_semiBold,
                                    Dimens.fontSize17,
                                    TextAlign.center,
                                    20,
                                    false),
                              ],
                            ),
                            SizedBox(height: 20),

                          ],
                        ),
                      ):Container(),
                      Visibility(
                        visible: providerOrders.itemSelected!.orderStatus?.name == "Terminada",
                        child: Padding(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 20),
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.8,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(12),
                                    topRight: Radius.circular(12)),
                                color: CustomColors.blue),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 30, vertical: 25),
                              child: btnCustom(context, () {
                                functions.openRatingService(context);
                              },
                                  Strings.rate_service,
                                  CustomColors.blue,
                                  CustomColors.white,
                                  CustomColors.white,
                                  Strings.font_semiBold,
                                  Dimens.fontSize17,
                                  TextAlign.center,
                                  25,
                                  false),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            appBarWithoutMenuWithoutCurve(context, "Mis reservas")
          ],
        ),
      ),
    );
  }

  _type(ItemsHistoryOrder? itemSelected) {
    switch (itemSelected?.type ?? "") {
      case "general":
        return (_areas());
      case "specific":
        return (_activities());
      case "gang":
        return (_specificAreas());
    }
  }

  Widget _areas() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 25),
      child: Container(
        decoration: BoxDecoration(
            color: CustomColors.white,
            border: Border.all(color: CustomColors.gray, width: 1),
            borderRadius: BorderRadius.all(Radius.circular(5))),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
          child: Column(
            children: [
              Text("Áreas",
                  style: TextStyle(
                      fontFamily: Strings.font_semiBold,
                      fontSize: Dimens.fontSize17,
                      color: CustomColors.black)),
              Visibility(
                  visible: providerOrders.subOrder?.areas?.length != 0
                      ? true
                      : false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _areasList(),
                    ],
                  )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _activities() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 25),
      child: Container(
        decoration: BoxDecoration(
            color: CustomColors.white,
            border: Border.all(color: CustomColors.gray, width: 1),
            borderRadius: BorderRadius.all(Radius.circular(5))),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
          child: Column(
            children: [
              Text("Actividades",
                  style: TextStyle(
                      fontFamily: Strings.font_semiBold,
                      fontSize: Dimens.fontSize17,
                      color: CustomColors.black)),
              Visibility(
                  visible: providerOrders.subOrder?.activities?.length != 0
                      ? true
                      : false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _activityList(),
                    ],
                  )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _specificAreas() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 25),
      child: Container(
        decoration: BoxDecoration(
            color: CustomColors.white,
            border: Border.all(color: CustomColors.gray, width: 1),
            borderRadius: BorderRadius.all(Radius.circular(5))),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
          child: Column(
            children: [
              Text("Actividades",
                  style: TextStyle(
                      fontFamily: Strings.font_semiBold,
                      fontSize: Dimens.fontSize17,
                      color: CustomColors.black)),
              Visibility(
                  visible: providerOrders.subOrder?.activities?.length != 0
                      ? true
                      : false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10),
                      _activityList(),
                      SizedBox(height: 10),
                      Divider(
                        height: 1,
                        color: CustomColors.gray,
                      ),
                    ],
                  )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _areasList() {
    return AnimationLimiter(
      child: ListView.builder(
        padding: EdgeInsets.all(0.0),
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: providerOrders.subOrder!.areas!.length,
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
                  child: _areasG(providerOrders.subOrder!.areas![index]),
                ),
              ));
        },
      ),
    );
  }

  Widget _areasG(AreaResponse? area) {
    return Column(
      children: [
        SizedBox(height: 10),
        Row(
          children: [
            /*Image*/
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Container(
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  child: FadeInImage.memoryNetwork(
                    fit: BoxFit.fill,
                    placeholder: kTransparentImage,
                    image: area?.area?.photoUrl ??
                        'assets/images/img_logo_toctoc.png',
                    height: 50,
                    width: 50,
                  ),
                ),
              ),
            ),
            SizedBox(width: 10),
            /*Information*/
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(area?.area?.name ?? "",
                  style: TextStyle(
                      fontFamily: Strings.font_book,
                      fontSize: Dimens.fontSize17,
                      color: CustomColors.black)),
              SizedBox(height: 5),
              Container(
                decoration: BoxDecoration(
                    color: CustomColors.blueLight,
                    border: Border.all(color: CustomColors.blueLight, width: 1),
                    borderRadius: BorderRadius.all(Radius.circular(5))),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 2, horizontal: 5),
                  child: Text(
                    area?.quantity.toString() ?? "1",
                    style: TextStyle(
                        fontFamily: Strings.font_book,
                        fontSize: Dimens.fontSize14,
                        color: CustomColors.black),
                  ),
                ),
              )
            ]),
          ],
        ),
        SizedBox(height: 10),
        Divider(
          height: 1,
          color: CustomColors.gray,
        ),
      ],
    );
  }

  Widget _activityList() {
    return AnimationLimiter(
      child: ListView.builder(
        padding: EdgeInsets.all(0.0),
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: providerOrders.subOrder!.activities!.length,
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
                  child:
                      _activitiesG(providerOrders.subOrder!.activities![index]),
                ),
              ));
        },
      ),
    );
  }

  Widget _activitiesG(ActivityResponse? activity) {
    return Column(
      children: [
        SizedBox(height: 10),
        Row(
          children: [
            /*Image*/
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Container(
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  child: FadeInImage.memoryNetwork(
                    fit: BoxFit.fill,
                    placeholder: kTransparentImage,
                    image: activity?.activity?.photoUrl ??
                        'assets/images/img_logo_toctoc.png',
                    height: 50,
                    width: 50,
                  ),
                ),
              ),
            ),
            SizedBox(width: 10),
            /*Information*/
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(activity?.activity?.name ?? "",
                  style: TextStyle(
                      fontFamily: Strings.font_book,
                      fontSize: Dimens.fontSize17,
                      color: CustomColors.black)),
              SizedBox(height: 5),
              Container(
                decoration: BoxDecoration(
                    color: CustomColors.blueLight,
                    border: Border.all(color: CustomColors.blueLight, width: 1),
                    borderRadius: BorderRadius.all(Radius.circular(5))),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 2, horizontal: 5),
                  child: Text(
                    "1",
                    style: TextStyle(
                        fontFamily: Strings.font_book,
                        fontSize: Dimens.fontSize14,
                        color: CustomColors.black),
                  ),
                ),
              )
            ]),
          ],
        ),
        SizedBox(height: 10),
        Divider(
          height: 1,
          color: CustomColors.gray,
        ),
      ],
    );
  }
}
