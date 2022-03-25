import 'package:animate_do/animate_do.dart';
import 'package:feature_discovery/feature_discovery.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:page_transition/page_transition.dart';
import 'package:toc_toc/src/Models/data_item_menu.dart';
import 'package:toc_toc/src/UI/Home/home.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as animBtn;
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/singleton.dart';
import 'package:toc_toc/src/Utils/strings.dart';

Singleton singleton = Singleton();
final prefs = PreferencesUser();

Widget btnCustom(
    BuildContext context,
    Function function,
    String text,
    Color colorBtn,
    Color colorBorder,
    Color colorText,
    String fontFamily,
    double fontSize,
    TextAlign textAlign,
    double marginHorizontal,
    bool loading) {
  return Material(
    color: colorBtn,
    borderRadius: BorderRadius.all(Radius.circular(5)),
    child: InkWell(
      onTap: () {
        function();
      },
      splashColor: CustomColors.shadowGray,
      borderRadius: BorderRadius.all(Radius.circular(5)),
      child: Container(
        padding: EdgeInsets.only(
            left: marginHorizontal,
            right: marginHorizontal,
            top: 10,
            bottom: 10),
        decoration: BoxDecoration(
            color: CustomColors.transparent,
            border: Border.all(color: colorBorder, width: 1),
            borderRadius: BorderRadius.all(Radius.circular(5))),
        child: loading
            ? SpinKitThreeBounce(
                color: colorText,
                size: 20.0,
              )
            : Text(
                text,
                textAlign: textAlign,
                maxLines: 1,
                style: TextStyle(
                    fontFamily: fontFamily,
                    fontSize: fontSize,
                    color: colorText),
              ),
      ),
    ),
  );
}

Widget btnCustomDetail(
    BuildContext context,
    Function function,
    String text,
    Color colorBtn,
    Color colorBorder,
    Color colorText,
    String fontFamily,
    double fontSize,
    TextAlign textAlign,
    double marginHorizontal,
    bool loading) {
  return Material(
    color: colorBtn,
    borderRadius: BorderRadius.all(Radius.circular(5)),
    child: InkWell(
      onTap: () {
        function();
      },
      splashColor: CustomColors.shadowGray,
      borderRadius: BorderRadius.all(Radius.circular(5)),
      child: Container(
        padding: EdgeInsets.only(
            left: marginHorizontal, right: marginHorizontal, top: 2, bottom: 2),
        decoration: BoxDecoration(
            color: CustomColors.transparent,
            border: Border.all(color: colorBorder, width: 1),
            borderRadius: BorderRadius.all(Radius.circular(5))),
        child: loading
            ? SpinKitThreeBounce(
                color: colorText,
                size: 20.0,
              )
            : Text(
                text,
                textAlign: textAlign,
                maxLines: 1,
                style: TextStyle(
                    fontFamily: fontFamily,
                    fontSize: fontSize,
                    color: colorText),
              ),
      ),
    ),
  );
}

Widget btnCustomProfessional(
    BuildContext context,
    Function function,
    String text,
    Color colorBtn,
    Color colorBorder,
    Color colorText,
    String fontFamily,
    double fontSize,
    TextAlign textAlign,
    double marginHorizontal,
    bool loading) {
  return Material(
    color: colorBtn,
    borderRadius: BorderRadius.all(Radius.circular(5)),
    child: InkWell(
      onTap: () {
        function();
      },
      splashColor: CustomColors.shadowGray,
      borderRadius: BorderRadius.all(Radius.circular(5)),
      child: Container(
        alignment: Alignment.center,
        height: 53,
        padding: EdgeInsets.only(
          left: marginHorizontal,
          right: marginHorizontal,
        ),
        decoration: BoxDecoration(
            color: CustomColors.transparent,
            border: Border.all(color: colorBorder, width: 1),
            borderRadius: BorderRadius.all(Radius.circular(5))),
        child: loading
            ? SpinKitThreeBounce(
                color: colorText,
                size: 20.0,
              )
            : Text(
                text,
                textAlign: textAlign,
                maxLines: 2,
                style: TextStyle(
                    fontFamily: fontFamily,
                    fontSize: fontSize,
                    color: colorText),
              ),
      ),
    ),
  );
}

Widget btnCustomCircular(BuildContext context, String icon, Color color,
    double size, Function function) {
  return animBtn.Bounce(
    onPressed: () {
      function();
    },
    duration: Duration(milliseconds: 150),
    child: Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: CustomColors.transparent,
        shape: BoxShape.circle,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(size)),
        child: Image(
          height: size,
          width: size,
          image: AssetImage(icon),
          fit: BoxFit.fill,
        ),
      ),
    ),
  );
}

/*TextField*/
Widget textField(BuildContext context, Color color, Color colorBorder,
    String icon, Widget textField) {
  return Container(
    width: MediaQuery.of(context).size.width,
    padding: EdgeInsets.only(left: 10, right: 15, top: 0, bottom: 0),
    decoration: BoxDecoration(
      color: color,
      border: Border.all(color: colorBorder, width: 1),
      borderRadius: BorderRadius.all(Radius.circular(6)),
    ),
    child: Row(
      children: [
        Image(
          width: 30,
          height: 30,
          fit: BoxFit.cover,
          image: AssetImage(icon),
        ),
        SizedBox(
          width: 5,
        ),
        Expanded(child: textField),
      ],
    ),
  );
}

/*TextField*/
Widget textFieldWithoutIcon(
    BuildContext context, Color color, Color colorBorder, Widget textField) {
  return Container(
    width: MediaQuery.of(context).size.width,
    padding: EdgeInsets.only(left: 10, right: 15, top: 0, bottom: 0),
    decoration: BoxDecoration(
      color: color,
      border: Border.all(color: colorBorder, width: 1),
      borderRadius: BorderRadius.all(Radius.circular(6)),
    ),
    child: Row(
      children: [
        Expanded(child: textField),
      ],
    ),
  );
}

/*TextField Password*/
Widget textFieldPwd(
    BuildContext context,
    Color color,
    Color colorBorder,
    Color colorEye,
    String icon,
    bool viewPwd,
    Widget textField,
    Function function) {
  return Container(
    width: MediaQuery.of(context).size.width,
    padding: EdgeInsets.only(left: 10, right: 10, top: 0, bottom: 0),
    decoration: BoxDecoration(
      color: color,
      border: Border.all(color: colorBorder, width: 1),
      borderRadius: BorderRadius.all(Radius.circular(6)),
    ),
    child: Row(
      children: [
        Image(
          width: 30,
          height: 30,
          fit: BoxFit.cover,
          image: AssetImage(icon),
        ),
        SizedBox(
          width: 5,
        ),
        Expanded(child: textField),
        SizedBox(
          width: 5,
        ),
        InkWell(
          onTap: () {
            function();
          },
          child: Image(
            width: 30,
            height: 30,
            fit: BoxFit.cover,
            color: colorEye,
            image: AssetImage(!viewPwd
                ? 'assets/images/ic_eye.png'
                : 'assets/images/ic_not_eye.png'),
          ),
        ),
      ],
    ),
  );
}

/*TextField Password withoutIcon*/
Widget textFieldPwdWithoutIcon(
    BuildContext context,
    Color color,
    Color colorBorder,
    Color colorEye,
    bool viewPwd,
    Widget textField,
    Function function) {
  return Container(
    width: MediaQuery.of(context).size.width,
    padding: EdgeInsets.only(left: 5, right: 5, top: 0, bottom: 0),
    decoration: BoxDecoration(
      color: color,
      border: Border.all(color: colorBorder, width: 1),
      borderRadius: BorderRadius.all(Radius.circular(5)),
    ),
    child: Row(
      children: [
        Expanded(child: textField),
        SizedBox(
          width: 5,
        ),
        InkWell(
          onTap: () {
            function();
          },
          child: Image(
            width: 25,
            height: 25,
            fit: BoxFit.cover,
            color: colorEye,
            image: AssetImage(viewPwd
                ? 'assets/images/ic_eye.png'
                : 'assets/images/ic_not_eye.png'),
          ),
        ),
      ],
    ),
  );
}

/*App bar only back transparent*/
Widget aapBarOnlyBack(BuildContext context) {
  return Container(
    width: MediaQuery.of(context).size.width,
    height: 70,
    color: CustomColors.transparent,
    alignment: Alignment.topCenter,
    padding: EdgeInsets.all(10),
    child: Stack(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              child: FadeIn(
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 150),
                child: Image(
                  height: 40,
                  width: 40,
                  fit: BoxFit.cover,
                  image: AssetImage('assets/images/ic_back.png'),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

/*App bar only back transparent*/
Widget aapBarOnlyBackWithoutSafeArea(BuildContext context) {
  return Container(
    width: MediaQuery.of(context).size.width,
    height: 70,
    color: CustomColors.transparent,
    alignment: Alignment.topCenter,
    padding: EdgeInsets.only(left: 10, right: 10, top: 25),
    margin: EdgeInsets.only(left: 10, top: 10),
    child: Stack(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              child: FadeIn(
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 150),
                child: Image(
                  color: CustomColors.blueDark,
                  height: 45,
                  width: 45,
                  fit: BoxFit.cover,
                  image: AssetImage('assets/images/ic_back.png'),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

/*App bar only logo*/
Widget appBarOnlyLogo(BuildContext context) {
  return FadeInDown(
    duration: Duration(milliseconds: 500),
    delay: Duration(milliseconds: 100),
    child: Container(
      width: MediaQuery.of(context).size.width,
      height: 70,
      color: CustomColors.blue,
      child: Stack(
        children: [
          Center(
            child: FadeIn(
              duration: Duration(milliseconds: 400),
              delay: Duration(milliseconds: 500),
              child: Image(
                height: 30,
                width: 130,
                fit: BoxFit.cover,
                image: AssetImage('assets/images/img_logo_toctoc_white.png'),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FadeIn(
                  duration: Duration(milliseconds: 400),
                  delay: Duration(milliseconds: 500),
                  child: Image(
                    fit: BoxFit.cover,
                    image: AssetImage('assets/images/ic_back_blue.png'),
                    height: 30,
                    width: 30,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/*App bar menu*/
Widget appBar(BuildContext context, String title, Function function) {
  return FadeInDown(
    duration: Duration(milliseconds: 450),
    delay: Duration(milliseconds: 50),
    child: Container(
      height: 80,
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.only(left: 12, right: 12, top: 20, bottom: 20),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12)),
          color: CustomColors.blue),
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(left: 40, right: 20),
              child: FadeIn(
                duration: Duration(milliseconds: 400),
                delay: Duration(milliseconds: 500),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: TextStyle(
                      fontFamily: Strings.font_semiBold,
                      fontSize: Dimens.fontSize23,
                      color: CustomColors.white),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              function();
            },
            child: Align(
              alignment: Alignment.centerLeft,
              child: Image(
                fit: BoxFit.cover,
                image: AssetImage('assets/images/ic_menu.png'),
                height: 30,
                width: 30,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/*App bar menu*/
Widget appBarNotification(BuildContext context, String title, Function openMenu,  Function openNotification, String icon) {
  return FadeInDown(
    duration: Duration(milliseconds: 450),
    delay: Duration(milliseconds: 50),
    child: Container(
      height: 80,
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.only(left: 12, right: 12, top: 20, bottom: 20),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12)),
          color: CustomColors.blue),
      child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {
                  openMenu();
                },
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Image(
                    fit: BoxFit.cover,
                    image: AssetImage('assets/images/ic_menu.png'),
                    height: 30,
                    width: 30,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 0, right: 0),
                child: FadeIn(
                  duration: Duration(milliseconds: 400),
                  delay: Duration(milliseconds: 500),
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    style: TextStyle(
                        fontFamily: Strings.font_semiBold,
                        fontSize: Dimens.fontSize23,
                        color: CustomColors.white),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  openNotification();
                },
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Image(
                    fit: BoxFit.cover,
                    image: AssetImage('assets/images/'+icon),
                    height: 40,
                    width: 40,
                  ),
                ),
              ),
            ],
          ),
    ),
  );
}

/*App bar without menu*/
Widget appBarWithoutMenu(BuildContext context, String title) {
  return FadeInDown(
    duration: Duration(milliseconds: 0),
    delay: Duration(milliseconds: 0),
    child: Container(
      height: 80,
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.only(left: 12, right: 12, top: 20, bottom: 20),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12)),
          color: CustomColors.blue),
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(left: 40, right: 40),
              child: FadeIn(
                duration: Duration(milliseconds: 400),
                delay: Duration(milliseconds: 500),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: TextStyle(
                      fontFamily: Strings.font_semiBold,
                      fontSize: Dimens.fontSize23,
                      color: CustomColors.white),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Align(
              alignment: Alignment.centerLeft,
              child: Image(
                fit: BoxFit.cover,
                image: AssetImage('assets/images/ic_back_blue.png'),
                height: 30,
                width: 30,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
/*App bar without menu Notifications*/
Widget appBarWithoutMenuNotif(BuildContext context, String title, Function function) {
  return FadeInDown(
    duration: Duration(milliseconds: 0),
    delay: Duration(milliseconds: 0),
    child: Container(
      height: 80,
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.only(left: 12, right: 12, top: 20, bottom: 20),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12)),
          color: CustomColors.blue),
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(left: 40, right: 40),
              child: FadeIn(
                duration: Duration(milliseconds: 400),
                delay: Duration(milliseconds: 500),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: TextStyle(
                      fontFamily: Strings.font_semiBold,
                      fontSize: Dimens.fontSize23,
                      color: CustomColors.white),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Align(
              alignment: Alignment.centerLeft,
              child: Image(
                fit: BoxFit.cover,
                image: AssetImage('assets/images/ic_back_blue.png'),
                height: 30,
                width: 30,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/*App bar without menu*/
Widget appBarFinishOrder(BuildContext context, String title) {
  return FadeInDown(
    duration: Duration(milliseconds: 0),
    delay: Duration(milliseconds: 0),
    child: Container(
      height: 80,
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.only(left: 12, right: 12, top: 20, bottom: 20),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12)),
          color: CustomColors.blue),
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(left: 40, right: 40),
              child: FadeIn(
                duration: Duration(milliseconds: 400),
                delay: Duration(milliseconds: 500),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: TextStyle(
                      fontFamily: Strings.font_semiBold,
                      fontSize: Dimens.fontSize23,
                      color: CustomColors.white),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.pop(context);
            //  Navigator.pushReplacement(context, functions.openHome(context));
            },
            child: Align(
              alignment: Alignment.centerLeft,
              child: Image(
                fit: BoxFit.cover,
                image: AssetImage('assets/images/ic_back_blue.png'),
                height: 30,
                width: 30,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/*App bar without menu and double line*/
Widget appBarWithoutMenuDoubleLine(BuildContext context, String title) {
  return FadeInDown(
    duration: Duration(milliseconds: 0),
    delay: Duration(milliseconds: 0),
    child: Container(
      height: 110,
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.only(left: 12, right: 12, top: 20, bottom: 20),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12)),
          color: CustomColors.blue),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(left: 40, right: 40),
              child: FadeIn(
                duration: Duration(milliseconds: 400),
                delay: Duration(milliseconds: 500),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  style: TextStyle(
                      fontFamily: Strings.font_semiBold,
                      fontSize: Dimens.fontSize23,
                      color: CustomColors.white),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.of(context).pop({'update': false});
              /*Navigator.pushReplacement(context,
                  functions.openHome(context));*/
            },
            child: Align(
              alignment: Alignment.topLeft,
              child: Image(
                fit: BoxFit.cover,
                image: AssetImage('assets/images/ic_back_blue.png'),
                height: 30,
                width: 30,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/*App bar without menu and search box*/
Widget appBarWithoutMenuAndSearchBox(
    BuildContext context, String title, Widget search) {
  return FadeInDown(
    duration: Duration(milliseconds: 0),
    delay: Duration(milliseconds: 0),
    child: Container(
      height: 150,
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.only(left: 12, right: 12, top: 15, bottom: 10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12)),
          color: CustomColors.blue),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(left: 40, right: 40),
              child: FadeIn(
                duration: Duration(milliseconds: 400),
                delay: Duration(milliseconds: 500),
                child: Column(
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: TextStyle(
                          fontFamily: Strings.font_semiBold,
                          fontSize: Dimens.fontSize20,
                          color: CustomColors.white),
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(child: search),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            height: 30,
            width: 30,
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Align(
                alignment: Alignment.topLeft,
                child: Image(
                  fit: BoxFit.cover,
                  image: AssetImage('assets/images/ic_back_blue.png'),
                  height: 30,
                  width: 30,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/*App bar set address*/
Widget appBarSetAddress(BuildContext context, String? address, bool loading) {
  return FadeInDown(
    duration: Duration(milliseconds: 450),
    delay: Duration(milliseconds: 50),
    child: Container(
      height: 130,
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.only(left: 12, right: 12, top: 20, bottom: 20),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12)),
          color: CustomColors.blue),
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(left: 40, right: 40),
              child: FadeIn(
                duration: Duration(milliseconds: 400),
                delay: Duration(milliseconds: 500),
                child: Column(
                  children: [
                    Text(
                      Strings.my_address,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      style: TextStyle(
                          fontFamily: Strings.font_semiBold,
                          fontSize: Dimens.fontSize23,
                          color: CustomColors.white),
                    ),
                    SizedBox(height: 5),
                    Text(
                      Strings.your_location,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      style: TextStyle(
                          fontFamily: Strings.font_medium,
                          fontSize: Dimens.fontSize17,
                          color: CustomColors.white),
                    ),
                    loading
                        ? SpinKitThreeBounce(
                            color: CustomColors.white,
                            size: 20.0,
                          )
                        : Text(
                            address!,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            style: TextStyle(
                                fontFamily: Strings.font_semiBold,
                                fontSize: Dimens.fontSize19,
                                color: CustomColors.white),
                          ),
                  ],
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Align(
              alignment: Alignment.topLeft,
              child: Image(
                fit: BoxFit.cover,
                image: AssetImage('assets/images/ic_back_blue.png'),
                height: 30,
                width: 30,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/*App bar without menu and without curve*/
Widget appBarWithoutMenuWithoutCurve(BuildContext context, String title) {
  return FadeInDown(
    duration: Duration(milliseconds: 0),
    delay: Duration(milliseconds: 0),
    child: Container(
      height: 70,
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.only(left: 12, right: 12, top: 20, bottom: 20),
      decoration: BoxDecoration(color: CustomColors.blue),
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(left: 40, right: 40),
              child: FadeIn(
                duration: Duration(milliseconds: 400),
                delay: Duration(milliseconds: 500),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: TextStyle(
                      fontFamily: Strings.font_semiBold,
                      fontSize: Dimens.fontSize23,
                      color: CustomColors.white),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Align(
              alignment: Alignment.centerLeft,
              child: ZoomIn(
                delay: Duration(milliseconds: 300),
                duration: Duration(milliseconds: 500),
                child: Image(
                  fit: BoxFit.cover,
                  image: AssetImage('assets/images/ic_back_blue.png'),
                  height: 30,
                  width: 30,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/*App bar without menu and without curve and made pushReplacement to inicialize table calendar*/
Widget appBarWithoutMenuWithoutCurveP(BuildContext context, String title) {
  return FadeInDown(
    duration: Duration(milliseconds: 0),
    delay: Duration(milliseconds: 0),
    child: Container(
      height: 70,
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.only(left: 12, right: 12, top: 20, bottom: 20),
      decoration: BoxDecoration(color: CustomColors.blue),
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(left: 40, right: 40),
              child: FadeIn(
                duration: Duration(milliseconds: 400),
                delay: Duration(milliseconds: 500),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: TextStyle(
                      fontFamily: Strings.font_semiBold,
                      fontSize: Dimens.fontSize23,
                      color: CustomColors.white),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.pushReplacement(context, functions.openHome(context));
            },
            child: Align(
              alignment: Alignment.centerLeft,
              child: ZoomIn(
                delay: Duration(milliseconds: 300),
                duration: Duration(milliseconds: 500),
                child: Image(
                  fit: BoxFit.cover,
                  image: AssetImage('assets/images/ic_back_blue.png'),
                  height: 30,
                  width: 30,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/*App bar without menu and subtitle*/
Widget appBarWithoutMenuSubtitle(
    BuildContext context, String title, String subtitle) {
  return FadeInDown(
    duration: Duration(milliseconds: 0),
    delay: Duration(milliseconds: 0),
    child: Stack(
      children: [
        FadeInDown(
          duration: Duration(milliseconds: 500),
          delay: Duration(milliseconds: 450),
          child: Container(
            margin: EdgeInsets.only(top: 70),
            width: MediaQuery.of(context).size.width,
            height: 60,
            color: CustomColors.blue,
            child: Column(
              children: [
                Divider(
                  color: CustomColors.blueLight.withOpacity(0.4),
                  height: 2,
                  thickness: 1,
                  indent: 20,
                  endIndent: 20,
                ),
                SizedBox(height: 10),
                FadeIn(
                    duration: Duration(milliseconds: 500),
                    delay: Duration(milliseconds: 900),
                    child: labelText(
                        context,
                        subtitle,
                        Strings.font_semiBold,
                        Dimens.fontSize17,
                        TextAlign.center,
                        Alignment.center,
                        CustomColors.white)),
                SizedBox(height: 10),
                AnimatedContainer(
                  duration: Duration(milliseconds: 500),
                  height: 14,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      color: CustomColors.white,
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(35),
                          topLeft: Radius.circular(35))),
                )
              ],
            ),
          ),
        ),
        Container(
          height: 70,
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.only(left: 12, right: 12, top: 20, bottom: 20),
          decoration: BoxDecoration(color: CustomColors.blue),
          child: Stack(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(left: 40, right: 40),
                  child: FadeIn(
                    duration: Duration(milliseconds: 400),
                    delay: Duration(milliseconds: 500),
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      style: TextStyle(
                          fontFamily: Strings.font_semiBold,
                          fontSize: Dimens.fontSize23,
                          color: CustomColors.white),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: ZoomIn(
                    delay: Duration(milliseconds: 300),
                    duration: Duration(milliseconds: 500),
                    child: Image(
                      fit: BoxFit.cover,
                      image: AssetImage('assets/images/ic_back_blue.png'),
                      height: 30,
                      width: 30,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

/*App bar without menu and subtitle with custom function*/
Widget appBarWithoutMenuSubtitleCustomFunction(
    BuildContext context, String title, String subtitle, Function function) {
  return FadeInDown(
    duration: Duration(milliseconds: 0),
    delay: Duration(milliseconds: 0),
    child: Stack(
      children: [
        FadeInDown(
          duration: Duration(milliseconds: 500),
          delay: Duration(milliseconds: 450),
          child: Container(
            margin: EdgeInsets.only(top: 70),
            width: MediaQuery.of(context).size.width,
            height: 60,
            color: CustomColors.blue,
            child: Column(
              children: [
                Divider(
                  color: CustomColors.blueLight.withOpacity(0.4),
                  height: 2,
                  thickness: 1,
                  indent: 20,
                  endIndent: 20,
                ),
                SizedBox(height: 10),
                FadeIn(
                    duration: Duration(milliseconds: 500),
                    delay: Duration(milliseconds: 900),
                    child: labelText(
                        context,
                        subtitle,
                        Strings.font_semiBold,
                        Dimens.fontSize17,
                        TextAlign.center,
                        Alignment.center,
                        CustomColors.white)),
                SizedBox(height: 10),
                AnimatedContainer(
                  duration: Duration(milliseconds: 500),
                  height: 14,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      color: CustomColors.white,
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(35),
                          topLeft: Radius.circular(35))),
                )
              ],
            ),
          ),
        ),
        Container(
          height: 70,
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.only(left: 12, right: 12, top: 20, bottom: 20),
          decoration: BoxDecoration(color: CustomColors.blue),
          child: Stack(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(left: 40, right: 40),
                  child: FadeIn(
                    duration: Duration(milliseconds: 400),
                    delay: Duration(milliseconds: 500),
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      style: TextStyle(
                          fontFamily: Strings.font_semiBold,
                          fontSize: Dimens.fontSize23,
                          color: CustomColors.white),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  function();
                },
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: ZoomIn(
                    delay: Duration(milliseconds: 300),
                    duration: Duration(milliseconds: 500),
                    child: Image(
                      fit: BoxFit.cover,
                      image: AssetImage('assets/images/ic_back_blue.png'),
                      height: 30,
                      width: 30,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

/*App bar without menu and subtitle withoutCurve*/
Widget appBarWithoutMenuSubtitleWithoutCurve(
    BuildContext context, String title, String subtitle) {
  return FadeInDown(
    duration: Duration(milliseconds: 0),
    delay: Duration(milliseconds: 0),
    child: Stack(
      children: [
        FadeInDown(
          duration: Duration(milliseconds: 500),
          delay: Duration(milliseconds: 450),
          child: Container(
            margin: EdgeInsets.only(top: 70),
            width: MediaQuery.of(context).size.width,
            height: 60,
            color: CustomColors.blue,
            child: Column(
              children: [
                Divider(
                  color: CustomColors.blueLight.withOpacity(0.4),
                  height: 2,
                  thickness: 1,
                  indent: 20,
                  endIndent: 20,
                ),
                SizedBox(height: 10),
                FadeIn(
                    duration: Duration(milliseconds: 500),
                    delay: Duration(milliseconds: 900),
                    child: labelText(
                        context,
                        subtitle,
                        Strings.font_semiBold,
                        Dimens.fontSize19,
                        TextAlign.center,
                        Alignment.center,
                        CustomColors.white)),
              ],
            ),
          ),
        ),
        Container(
          height: 70,
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.only(left: 12, right: 12, top: 20, bottom: 20),
          decoration: BoxDecoration(color: CustomColors.blue),
          child: Stack(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(left: 40, right: 40),
                  child: FadeIn(
                    duration: Duration(milliseconds: 400),
                    delay: Duration(milliseconds: 500),
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      style: TextStyle(
                          fontFamily: Strings.font_semiBold,
                          fontSize: Dimens.fontSize23,
                          color: CustomColors.white),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: ZoomIn(
                    delay: Duration(milliseconds: 300),
                    duration: Duration(milliseconds: 500),
                    child: Image(
                      fit: BoxFit.cover,
                      image: AssetImage('assets/images/ic_back_blue.png'),
                      height: 30,
                      width: 30,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

/*Item menu drawer*/
Widget itemMenuDrawer(
    BuildContext context, DataItemMenu item, Function function) {
  return InkWell(
    onTap: () {
      function(item);
    },
    child: Container(
      margin: EdgeInsets.only(bottom: 7),
      padding: EdgeInsets.only(left: 15, right: 10, top: 7, bottom: 7),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(5), bottomRight: Radius.circular(5)),
          color: item.idItem == singleton.idItemMenu
              ? CustomColors.blueBackground.withOpacity(.1)
              : CustomColors.white),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          DescribedFeatureOverlay(
            featureId: item.key!, // Unique id that identifies this overlay.
            targetColor: CustomColors.white,
            textColor: CustomColors.white,
            backgroundColor: CustomColors.blackText,
            backgroundOpacity: 0.9,
            contentLocation: ContentLocation.above,
            title: Text(
              item.msgTutorial!,
              style: TextStyle(
                  fontSize: Dimens.fontSize19, fontFamily: Strings.font_book),
            ),
            pulseDuration: Duration(seconds: 1),
            enablePulsingAnimation: true,
            overflowMode: OverflowMode.extendBackground,
            openDuration: Duration(seconds: 1),
            tapTarget: Image(
              fit: BoxFit.cover,
              image: AssetImage(item.iconItem!),
              height: 22,
              width: 22,
            ),
            child: Image(
              fit: BoxFit.cover,
              image: AssetImage(item.iconItem!),
              height: 22,
              width: 22,
            ),
          ),
          SizedBox(width: 10),
          Expanded(
              child: Container(
            child: Text(
              item.nameItem!,
              textAlign: TextAlign.start,
              maxLines: 1,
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

/*Skeleton loading list*/
Widget listLoading(BuildContext context, int length, Widget item) {
  return AnimationLimiter(
    child: ListView.builder(
      padding: EdgeInsets.all(0.0),
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: length,
      scrollDirection: Axis.vertical,
      itemBuilder: (BuildContext context, int index) {
        return AnimationConfiguration.staggeredList(
            position: index,
            duration: Duration(milliseconds: 350),
            child: SlideAnimation(
              verticalOffset: 0.0,
              curve: Curves.decelerate,
              child: FadeInAnimation(child: item),
            ));
      },
    ),
  );
}

/*Skeleton loading gridview*/
Widget gridViewLoading(
    BuildContext context, int length, double aspectRatio, Widget item) {
  return AnimationLimiter(
    child: GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 5,
          mainAxisSpacing: 5,
          childAspectRatio: aspectRatio),
      padding: EdgeInsets.only(left: 10, right: 10),
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: length,
      itemBuilder: (BuildContext context, int index) {
        return AnimationConfiguration.staggeredList(
            position: index,
            duration: const Duration(milliseconds: 500),
            child: SlideAnimation(
              horizontalOffset: 25.0,
              curve: Curves.decelerate,
              child: FadeInAnimation(child: item),
            ));
      },
    ),
  );
}

/*Container view empty*/
Widget containerEmpty(
    BuildContext context, String image, String title, String message) {
  return Container(
    color: CustomColors.transparent,
    padding: EdgeInsets.only(left: 30, right: 30, top: 10, bottom: 10),
    child: Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 20),
          Container(
            child: Image(
              height: 160,
              width: 180,
              image: AssetImage(image),
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(height: 25),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
                fontFamily: Strings.font_bold,
                fontSize: Dimens.fontSize20,
                color: CustomColors.blue),
          ),
          SizedBox(height: 10),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
                fontFamily: Strings.font_light,
                fontSize: Dimens.fontSize17,
                color: CustomColors.blackText),
          ),
          SizedBox(height: 20),
        ],
      ),
    ),
  );
}
