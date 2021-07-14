
import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as animBtn;

Widget btnCustom(BuildContext context, Function function, String text, Color colorBtn, Color colorBorder,
    Color colorText, String fontFamily, double fontSize, TextAlign textAlign, double marginHorizontal, bool loading) {
  return Material(
        color: colorBtn,
        borderRadius: BorderRadius.all(Radius.circular(5)),
        child: InkWell(
        onTap: (){function();},
        splashColor: CustomColors.shadowGray,
        borderRadius: BorderRadius.all(Radius.circular(5)),
        child: Container(
        padding: EdgeInsets.only(left: marginHorizontal, right: marginHorizontal, top: 10, bottom: 10),
        decoration: BoxDecoration(
          color: CustomColors.transparent,
          border: Border.all(color: colorBorder, width: 1),
          borderRadius: BorderRadius.all(Radius.circular(5))
        ),
        child: loading?SpinKitThreeBounce(
          color: colorText,
          size: 24.0,
          ):Text(
          text,
          textAlign: textAlign,
          maxLines: 1,
          style: TextStyle(
            fontFamily: fontFamily,
            fontSize: fontSize,
            color: colorText
          ),
        ),
      ),
    ),
  );
}

Widget btnCustomCircular (BuildContext context, String icon, Color color, double size, Function function) {
  return animBtn.Bounce(
    onPressed: (){function();},
    duration: Duration(milliseconds: 150),
    child: Container(
      height: size, width: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(size)),
        child: Image(
          height: size, width: size,
          image: AssetImage(icon),
          fit: BoxFit.fill,
        ),
      ),
    ),
  );
}

/*TextField*/
Widget textField (BuildContext context, Color color, Color colorBorder, String icon, Widget textField) {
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
          width: 30, height: 30,
          fit: BoxFit.cover,
          image: AssetImage(icon),
        ),
        SizedBox(width: 5,),
        Expanded(child: textField),
      ],
    ),
  );
}

/*TextField Password*/
Widget textFieldPwd (BuildContext context, Color color, Color colorBorder, Color colorEye, String icon, bool viewPwd, Widget textField, Function function) {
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
          width: 30, height: 30,
          fit: BoxFit.cover,
          image: AssetImage(icon),
        ),
        SizedBox(width: 5,),
        Expanded(child: textField),
        SizedBox(width: 5,),
        InkWell(
          onTap: (){function();},
          child: Image(
            width: 30, height: 30,
            fit: BoxFit.cover,
            color: colorEye,
            image: AssetImage(viewPwd?'assets/images/ic_eye.png':'assets/images/ic_not_eye.png'),
          ),
        ),
      ],
    ),
  );
}

/*App bar only back transparent*/
Widget aapBarOnlyBack (BuildContext context) {
  return Container(
    width: MediaQuery.of(context).size.width, height: 60,
    color: CustomColors.transparent,
    alignment: Alignment.topCenter,
    padding: EdgeInsets.all(10),
    child: Stack(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: InkWell(
            onTap: (){
              Navigator.pop(context);
            },
            child: Container(
              child: FadeIn(
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 150),
                child: Image(
                  height: 40, width: 40,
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