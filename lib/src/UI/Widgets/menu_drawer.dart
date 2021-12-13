import 'dart:convert';

import 'package:animate_do/animate_do.dart';
import 'package:feature_discovery/feature_discovery.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:toc_toc/src/Models/data_item_menu.dart';
import 'package:toc_toc/src/Models/data_user_VO.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/singleton.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class MenuDrawer extends StatefulWidget {
  @override
  _MenuDrawerPage createState() => _MenuDrawerPage();
}

class _MenuDrawerPage extends State<MenuDrawer> {
  var dataUser = DataUserVO();
  final prefs = PreferencesUser();
  var items = [];
  var itemsHelp = [];
  Singleton singleton = Singleton();
  String idShowCoachHome = 'keyHome';
  String idShowCoachNotifications = 'keyNotifications';
  String idShowCoachBookings = 'keyBookings';
  String idShowCoachOrders = 'keyOrders';
  String idShowCoachAddress = 'keyAddress';
  String idShowCoachHelp = 'keyHelp';
  String idShowCoachKnow = 'keyKnow';
  String idShowCoachLogOut = 'keyLogOut';
  String? name;
  String? photo;

  @override
  void initState() {
    if (prefs.dataUser != "0") {
      var decodeJSON = jsonDecode(prefs.dataUser);
      dataUser = DataUserVO.fromJson(decodeJSON);
      name = dataUser.user!.fullname;
      photo = dataUser.user?.photoUrl;
    } else {
      name = 'Invitado';
      photo = 'assets/images/ic_photo_user';
    }
    addItems();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 0.0,
      child: Container(
        height: MediaQuery.of(context).size.height,
        margin: EdgeInsets.only(top: 0, bottom: 0),
        decoration: BoxDecoration(
            color: CustomColors.white,
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(70),
                bottomRight: Radius.circular(0))),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            header(context),
            Expanded(
                child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Column(
                children: [
                  bodyOptions(context),
                  divider(20),
                  bodyHelp(context)
                ],
              ),
            )),
            divider(20),
            footer(context)
          ],
        ),
      ),
    );
  }

  /*Header*/
  Widget header(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.only(top: 20, bottom: 10),
      child: Column(
        children: [
          SizedBox(height: 30),
          ZoomIn(
            delay: Duration(milliseconds: 100),
            duration: Duration(milliseconds: 400),
            child: Image(
              image: AssetImage('assets/images/img_logo_toctoc.png'),
              fit: BoxFit.fill,
              height: 38,
              width: 150,
            ),
          ),
          SizedBox(height: 15),
          Padding(
              padding: EdgeInsets.only(left: 10, right: 10),
              child: Divider(
                color: CustomColors.grayBorder,
                height: 1,
              )),
          SizedBox(height: 25),
          /*Data user*/
          InkWell(
            onTap: () {
              if (prefs.dataUser != "0") {
                if (singleton.idItemMenu != 0) {
                  Navigator.pop(context);
                  Future.delayed(const Duration(milliseconds: 500), () {
                    functions.openProfile(singleton.contextGlobal!);
                  });
                  singleton.idItemMenu = 0;
                } else {
                  Navigator.pop(context);
                }
              }
            },
            child: Container(
              color: singleton.idItemMenu == 0
                  ? CustomColors.blueBackground.withOpacity(.1)
                  : CustomColors.grayLightBackground,
              padding:
                  EdgeInsets.only(top: 10, bottom: 10, left: 15, right: 15),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  /*Photo*/
                  ZoomIn(
                    delay: Duration(milliseconds: 150),
                    duration: Duration(milliseconds: 400),
                    child: Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                          border:
                              Border.all(color: CustomColors.blue, width: 1),
                          shape: BoxShape.circle),
                      child: ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(45)),
                        child: Stack(
                          children: [
                            Image(
                              height: 45,
                              width: 45,
                              fit: BoxFit.cover,
                              image:
                                  AssetImage('assets/images/ic_photo_user.png'),
                            ),
                            FadeInImage(
                              height: 45,
                              width: 45,
                              fit: BoxFit.cover,
                              placeholder:
                                  AssetImage('assets/images/ic_photo_user.png'),
                              image: (photo != ""
                                  ? AssetImage(photo!)
                                  : AssetImage(
                                          'assets/images/ic_photo_user.png')
                                      as ImageProvider<Object>),
                              imageErrorBuilder: (_, __, ___) {
                                return Image.asset(
                                    "assets/images/ic_photo_user.png");
                              },
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  /*Name User*/
                  Expanded(
                    child: FadeIn(
                      delay: Duration(milliseconds: 250),
                      duration: Duration(milliseconds: 550),
                      child: Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              Strings.my_profile,
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                  fontFamily: Strings.font_bold,
                                  fontSize: Dimens.fontSize17,
                                  color: CustomColors.black),
                            ),
                            Text(
                              name!,
                              textAlign: TextAlign.start,
                              maxLines: 2,
                              style: TextStyle(
                                  fontFamily: Strings.font_book,
                                  fontSize: Dimens.fontSize17,
                                  color: CustomColors.blackText),
                            )
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  /*Body*/
  Widget bodyOptions(BuildContext context) {
    return Container(
      child: AnimationLimiter(
        child: ListView.builder(
          padding:
              EdgeInsets.only(top: 0.0, left: 0.0, right: 10.0, bottom: 20.0),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: items.length,
          scrollDirection: Axis.vertical,
          itemBuilder: (BuildContext context, int index) {
            var data = items[index];
            return AnimationConfiguration.staggeredList(
                position: index,
                duration: const Duration(milliseconds: 0),
                child: SlideAnimation(
                  verticalOffset: 0.0,
                  child: FadeInAnimation(
                    child: itemMenuDrawer(context, data, openMenuItem),
                  ),
                ));
          },
        ),
      ),
    );
  }

  /*Divider*/
  Widget divider(double size) {
    return Container(
      height: size,
      width: MediaQuery.of(context).size.width,
      color: CustomColors.grayLightBackground,
    );
  }

  /*Body*/
  Widget bodyHelp(BuildContext context) {
    return Container(
      child: AnimationLimiter(
        child: ListView.builder(
          padding:
              EdgeInsets.only(top: 10.0, left: 0.0, right: 10.0, bottom: 10.0),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: itemsHelp.length,
          scrollDirection: Axis.vertical,
          itemBuilder: (BuildContext context, int index) {
            var data = itemsHelp[index];
            return AnimationConfiguration.staggeredList(
                position: index,
                duration: const Duration(milliseconds: 0),
                child: SlideAnimation(
                  verticalOffset: 0.0,
                  child: FadeInAnimation(
                    child: itemMenuDrawer(context, data, openMenuItem),
                  ),
                ));
          },
        ),
      ),
    );
  }

  /*Footer*/
  Widget footer(BuildContext context) {
    return InkWell(
      onTap: () {
        _logOut();
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: EdgeInsets.only(left: 15, right: 15, top: 20, bottom: 20),
        child: Row(
          children: [
            DescribedFeatureOverlay(
              featureId:
                  idShowCoachLogOut, // Unique id that identifies this overlay.
              targetColor: CustomColors.white,
              textColor: CustomColors.white,
              backgroundColor: CustomColors.blackText,
              backgroundOpacity: 0.9,
              contentLocation: ContentLocation.above,
              title: Text(
                Strings.msg_tutorial_menu_logout,
                style: TextStyle(
                    fontSize: Dimens.fontSize19, fontFamily: Strings.font_book),
              ),
              pulseDuration: Duration(seconds: 1),
              enablePulsingAnimation: true,
              overflowMode: OverflowMode.extendBackground,
              openDuration: Duration(seconds: 1),
              tapTarget: Image(
                fit: BoxFit.cover,
                image: AssetImage('assets/images/ic_logout.png'),
                height: 22,
                width: 22,
              ),
              child: Image(
                fit: BoxFit.cover,
                image: AssetImage('assets/images/ic_logout.png'),
                height: 22,
                width: 22,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
                child: Container(
              child: Text(
                Strings.log_out,
                textAlign: TextAlign.start,
                style: TextStyle(
                    fontFamily: Strings.font_medium,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.blackText),
              ),
            ))
          ],
        ),
      ),
    );
  }

  /*Add items*/
  addItems() {
    items.add(DataItemMenu(
        idItem: 1,
        key: idShowCoachHome,
        msgTutorial: Strings.msg_tutorial_menu_home,
        nameItem: Strings.home,
        iconItem: 'assets/images/ic_home.png'));
    items.add(DataItemMenu(
        idItem: 2,
        key: idShowCoachNotifications,
        msgTutorial: Strings.msg_tutorial_menu_not,
        nameItem: Strings.notifications,
        iconItem: 'assets/images/ic_notifications.png'));
    items.add(DataItemMenu(
        idItem: 3,
        key: idShowCoachBookings,
        msgTutorial: Strings.msg_tutorial_menu_booking,
        nameItem: Strings.my_historial_orders,
        iconItem: 'assets/images/ic_bookings.png'));
    items.add(DataItemMenu(
        idItem: 4,
        key: idShowCoachOrders,
        msgTutorial: Strings.msg_tutorial_menu_orders,
        nameItem: Strings.my_orders,
        iconItem: 'assets/images/ic_orders.png'));
    items.add(DataItemMenu(
        idItem: 5,
        key: idShowCoachAddress,
        msgTutorial: Strings.msg_tutorial_menu_address,
        nameItem: Strings.my_address,
        iconItem: 'assets/images/ic_address.png'));
    itemsHelp.add(DataItemMenu(
        idItem: 6,
        key: idShowCoachHelp,
        msgTutorial: Strings.msg_tutorial_menu_help,
        nameItem: Strings.center_help,
        iconItem: 'assets/images/ic_help_center.png'));
    itemsHelp.add(DataItemMenu(
        idItem: 7,
        key: idShowCoachKnow,
        msgTutorial: Strings.msg_tutorial_menu_know,
        nameItem: Strings.you_know,
        iconItem: 'assets/images/ic_know.png'));
    if (prefs.viewTutorialMenu == '0') {
      WidgetsBinding.instance!.addPostFrameCallback((_) async {
        FeatureDiscovery.discoverFeatures(context, <String>[
          idShowCoachHome,
          idShowCoachNotifications,
          idShowCoachBookings,
          idShowCoachOrders,
          idShowCoachAddress,
          idShowCoachHelp,
          idShowCoachKnow,
          idShowCoachLogOut
        ]);
      });
      prefs.viewTutorialMenu = '1';
    }
  }

  /*Open item*/
  openMenuItem(DataItemMenu item) {
    functions.openItemMenu(context, item.idItem);
  }

  /*Event LogOut*/
  _logOut() {
    functions.openLogOut(context);
  }
}
