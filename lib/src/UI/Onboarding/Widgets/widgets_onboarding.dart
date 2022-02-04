import 'package:animate_do/animate_do.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/container_loading_anim.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';

/*Label text*/
Widget labelText (BuildContext context, String text, String fontFamily,
    double fontSize, TextAlign align, AlignmentGeometry alignContainer,
    Color color) {
  return Container(
    alignment: alignContainer,
    child: Text(
      text,
      textAlign: align,
      style: TextStyle(
          fontFamily: fontFamily,
          fontSize: fontSize,
          color: color
      ),
    ),
  );
}

/*Label text*/
Widget labelTextIcon (BuildContext context, String text, String icon, String fontFamily,
    double fontSize, TextAlign align, AlignmentGeometry alignContainer,
    Color color) {
  return Container(
    alignment: alignContainer,
    child: Row(
      children: [
        Image(
          width: 20, height: 20,
          image: AssetImage(icon),
          fit: BoxFit.contain,
        ),
        Container(
          width: MediaQuery.of(context).size.width*0.8,
          child: Text(
            text,
            maxLines: 2,
            textAlign: align,
            style: TextStyle(
                fontFamily: fontFamily,
                fontSize: fontSize,
                color: color
            ),
          ),
        ),
      ],
    ),
  );
}

/*Label text on tap*/
Widget labelTextOnTap (BuildContext context, String text, String fontFamily,
    double fontSize, TextAlign align, AlignmentGeometry alignContainer,
    Color color, Function function) {
  return InkWell(
    onTap: (){function();},
    child: Container(
      alignment: alignContainer,
      child: Text(
        text,
        textAlign: align,
        style: TextStyle(
            fontFamily: fontFamily,
            fontSize: fontSize,
            color: color
        ),
      ),
    ),
  );
}

/*Label text on tap*/
Widget labelTextOnTapUnderLine (BuildContext context, String text, String fontFamily,
    double fontSize, TextAlign align, AlignmentGeometry alignContainer,
    Color color, Function function) {
  return InkWell(
    onTap: (){function();},
    child: Container(
      alignment: alignContainer,
      child: Text(
        text,
        textAlign: align,
        style: TextStyle(
            decoration: TextDecoration.underline,
            fontFamily: fontFamily,
            fontSize: fontSize,
            color: color
        ),
      ),
    ),
  );
}

/*Items tour*/
Widget itemTour (BuildContext context, String image, String title, String message, int position, Function functionBtn) {
  return Container(
    width: MediaQuery.of(context).size.width,
    height: MediaQuery.of(context).size.height,
    child: Stack(
      children: [
        FadeIn(
          delay: Duration(milliseconds: 0),
          duration: Duration(milliseconds: 0),
          child: Image(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            fit: BoxFit.cover,
            image: AssetImage(image),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            padding: EdgeInsets.only(left: 30, right: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FadeIn(
                  delay: Duration(milliseconds: 0),
                  duration: Duration(milliseconds: 300),
                  child: Text(
                    title,
                    textAlign: TextAlign.start,
                    style: TextStyle(
                        fontFamily: Strings.font_bold,
                        fontSize: Dimens.fontSize24,
                        color: CustomColors.white
                    ),
                  ),
                ),
                SizedBox(height: 5),
                FadeIn(
                  delay: Duration(milliseconds: 250),
                  duration: Duration(milliseconds: 300),
                  child: Text(
                    message,
                    textAlign: TextAlign.start,
                    style: TextStyle(
                        fontFamily: Strings.font_book,
                        fontSize: Dimens.fontSize15,
                        color: CustomColors.white
                    ),
                  ),
                ),
                SizedBox(height: 60),
                Align(alignment:Alignment.center,child: FadeIn(delay: Duration(milliseconds: 450),duration: Duration(milliseconds: 350),child: Row(
                  children: [
                    Expanded(child: Padding(
                      padding: const EdgeInsets.only(left: 25,right: 25),
                      child: btnCustom(context, functionBtn, position==2?Strings.continue_tour:Strings.skip, CustomColors.white.withOpacity(.2), CustomColors.white, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 30, false),
                    )),
                  ],
                ))),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

/*Divider*/
Widget dividerBlack (BuildContext context) {
  return Container(
    child: Row(
      children: [
        Expanded(child: Container(height: 1,width: MediaQuery.of(context).size.width,color: CustomColors.blueDark,)),
        SizedBox(width: 15),
        labelText(context, Strings.enter_with, Strings.font_semiBold, Dimens.fontSize15, TextAlign.center, Alignment.center, CustomColors.blueDark),
        SizedBox(width: 15),
        Expanded(child: Container(height: 1,width: MediaQuery.of(context).size.width,color: CustomColors.blueDark,)),
      ],
    ),
  );
}

/*Divider*/
Widget dividerWhite (BuildContext context) {
  return Container(
    child: Row(
      children: [
        Expanded(child: Container(height: 1,width: MediaQuery.of(context).size.width,color: CustomColors.white,)),
        SizedBox(width: 15),
        labelText(context, Strings.enter_with, Strings.font_book, Dimens.fontSize12, TextAlign.center, Alignment.center, CustomColors.white),
        SizedBox(width: 15),
        Expanded(child: Container(height: 1,width: MediaQuery.of(context).size.width,color: CustomColors.white,)),
      ],
    ),
  );
}

/*Body form recovery*/
Widget bodyFormRecovery (BuildContext context, Widget items, bool viewLoading) {
  return Container(
    child: Stack(
      children: [
        /*Header*/
        Container(
          height: 225,
          width: MediaQuery.of(context).size.width,
          color: CustomColors.white,
          child: Stack(
            children: [
              /*Background*/
              FadeIn(
                duration: Duration(milliseconds: 450),
                delay: Duration(milliseconds: 250),
                child: Image(
                  height: 225,
                  width: MediaQuery.of(context).size.width,
                  fit: BoxFit.fill,
                  image: AssetImage('assets/images/img_background_recovery.png'),
                ),
              ),
              /*Logo*/
              Center(
                child: ZoomIn(
                  duration: Duration(milliseconds: 400),
                  delay: Duration(milliseconds: 350),
                  child: Image(
                    height: 45,
                    width: 155,
                    fit: BoxFit.fill,
                    image: AssetImage('assets/images/img_logo_toctoc.png'),
                  ),
                ),
              ),
              AnimatedOpacity(
                duration: Duration(milliseconds: 250),
                opacity: viewLoading?1:0,
                child: Align(alignment: Alignment.bottomCenter,child: Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: ContainerLoadingAnim(),
                ),),
              ),
              /*App bar*/
              Align(alignment:Alignment.topCenter,child: aapBarOnlyBack(context)),
            ],
          ),
        ),
        /*Body*/
        Container(
          margin: EdgeInsets.only(top: 200),
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.only(top: 25, left: 20, right: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(15)),
            color: CustomColors.blue,
          ),
          child: items,
        )
      ],
    ),
  );
}

/*Decoration textField code*/
BoxDecoration get decorationTextFieldCode {
  return BoxDecoration(
    color: CustomColors.blueOpaque,
    border: Border.all(color: CustomColors.blueOpaque,width: 1),
    borderRadius: BorderRadius.circular(5.0),
  );
}

/*Decoration textField code phone*/
BoxDecoration get decorationTextFieldCodePhone {
  return BoxDecoration(
    color: CustomColors.grayBackground,
    border: Border.all(color: CustomColors.grayBorder,width: 1),
    borderRadius: BorderRadius.circular(10.0),
  );
}

/*Header register*/
Widget headerRegister (BuildContext context) {
  return Container(
    child: Column(
      children: [
        /*Logo*/
        ZoomIn(
          duration: Duration(milliseconds: 400),
          delay: Duration(milliseconds: 200),
          child: Image(
            height: 45,
            width: 170,
            fit: BoxFit.fill,
            image: AssetImage('assets/images/img_logo_toctoc.png'),
          ),
        ),
        SizedBox(height: 25),
        /*Title*/
        FadeIn(
          duration: Duration(milliseconds: 400),
          delay: Duration(milliseconds: 350),
          child: Text(
            Strings.sign_up,
            textAlign: TextAlign.center,
            style: TextStyle(
                fontFamily: Strings.font_bold,
                fontSize: Dimens.fontSize23,
                color: CustomColors.blue
            ),
          ),
        ),
        SizedBox(height: 20),
      ],
    ),
  );
}

/*TextField*/
Widget textFieldOnboarding (BuildContext context, Widget textField) {
  return Container(
    width: MediaQuery.of(context).size.width,
    color: CustomColors.transparent,
    child: Column(
      children: [
        Row(
          children: [
            Expanded(child: textField),
          ],
        ),
        Container(width: MediaQuery.of(context).size.width,height: 2,color: CustomColors.blue,)
      ],
    ),
  );
}

/*TextField*/
Widget textFieldPasswordOnboarding (BuildContext context, Widget textField, bool viewPwd, Function function) {
  return Container(
    width: MediaQuery.of(context).size.width,
    color: CustomColors.transparent,
    child: Column(
      children: [
        Row(
          children: [
            Expanded(child: textField),
            SizedBox(width: 5),
            InkWell(
              onTap: (){function();},
              child: Image(
                width: 25, height: 25,
                fit: BoxFit.cover,
                image: AssetImage(!viewPwd?'assets/images/ic_eye.png':'assets/images/ic_not_eye.png'),
              ),
            ),
          ],
        ),
        Container(width: MediaQuery.of(context).size.width,height: 2,color: CustomColors.blue,)
      ],
    ),
  );
}

/*Accept Terms Register*/
Widget acceptTerms (BuildContext context, bool acceptTerms, Function function) {
  return Container(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        InkWell(
          onTap: (){function();},
          child: Image(
            width: 25, height: 25,
            fit: BoxFit.cover,
            image: AssetImage(acceptTerms?'assets/images/ic_select.png':'assets/images/ic_no_select.png'),
          ),
        ),
        SizedBox(width: 5),
        Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                    fontFamily: Strings.font_book,
                    fontSize:  Dimens.fontSize16,
                    color: CustomColors.blackText
                ),
                children: <TextSpan>[
                  TextSpan(text: Strings.terms_polity_privacy),
                  TextSpan(
                    text: Strings.terms_polity_privacy_2,
                    style: TextStyle(
                        decoration: TextDecoration.underline,
                        fontFamily: Strings.font_book,
                        fontSize: Dimens.fontSize16,
                        color: CustomColors.blue
                    ),
                    recognizer: new TapGestureRecognizer()
                      ..onTap=()=>
                           // functions.openTerms(context)
                          utils.openUrlWeb('https://dev-kubo.s3.us-west-2.amazonaws.com/toc/tos/tos.pdf')
                    ,
                  )
                ]
              ),
            )

          /*Text(
              Strings.terms_polity_privacy,
              textAlign: TextAlign.start,
              style: TextStyle(
                  fontFamily: Strings.font_book,
                  fontSize: Dimens.fontSize16,
                  color: CustomColors.blackText
              ),
            )*/
        )
      ],
    ),
  );
}


