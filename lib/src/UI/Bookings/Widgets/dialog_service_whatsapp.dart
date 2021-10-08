import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animated_dialog/flutter_animated_dialog.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';

dialogServiceWhatsapp(BuildContext context, String title, String message, String txtBtn, Function functionBtn) {
  return showAnimatedDialog(
      barrierDismissible: false,
      context: context,
      animationType: DialogTransitionType.slideFromBottomFade,
      curve: Curves.easeOutQuad,
      duration: Duration(milliseconds: 600),
      builder: (BuildContext context) {
        return Builder(
            builder: (context) => WillPopScope(
              onWillPop: () {
                return;
              } as Future<bool> Function()?,
              child: Scaffold(
                backgroundColor: CustomColors.transparent,
                body: Container(
                  margin: EdgeInsets.only(left: 40, right: 40),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          /*Info*/
                          Stack(
                            children: [
                              Container(
                                margin: EdgeInsets.only(top: 30),
                                padding: EdgeInsets.only(top: 25, bottom: 25, left: 30, right: 30),
                                decoration: BoxDecoration(
                                    color: CustomColors.white,
                                    borderRadius: BorderRadius.all(Radius.circular(5)),
                                    border: Border.all(color: CustomColors.blue, width: 3)
                                ),
                                child: Center(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Visibility(
                                        visible: title.trim()==''?false:true,
                                        child: Text(
                                          title,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              fontFamily: Strings.font_semiBold,
                                              fontSize: Dimens.fontSize17,
                                              color: CustomColors.blackText
                                          ),
                                        ),
                                      ),
                                      Visibility(visible: title.trim()==''?false:true,child: SizedBox(height: 10)),
                                      Text(
                                        message,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontFamily: Strings.font_semiBold,
                                            fontSize: Dimens.fontSize17,
                                            color: CustomColors.blackText
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              /*Icon*/
                              Align(
                                alignment: Alignment.topCenter,
                                child: Container(
                                  height: 60, width: 60,
                                  decoration: BoxDecoration(shape: BoxShape.circle,color: CustomColors.white,border: Border.all(color: CustomColors.blue,width: 2)),
                                  child: Center(
                                    child: ZoomIn(
                                      delay: Duration(milliseconds: 200),
                                      duration: Duration(milliseconds: 400),
                                      child: Image(
                                        width: 40, height: 40,
                                        fit: BoxFit.contain,
                                        image: AssetImage('assets/images/ic_whatsapp.png'),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 25),
                          /*Btn*/
                          btnCustom(context, functionBtn, txtBtn, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 40, false)
                        ],
                      )
                    ],
                  ),
                ),
              ),
            )
        );
      });
}