
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animated_dialog/flutter_animated_dialog.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';

dialogRating(BuildContext context, String title, String? message, String txtBtn, Function functionBtn) {
  return showAnimatedDialog(
      barrierDismissible: false,
      context: context,
      animationType: DialogTransitionType.slideFromBottomFade,
      curve: Curves.easeOutQuad,
      duration: Duration(milliseconds: 600),
      builder: (BuildContext context) {
        return Builder(
            builder: (context) => WillPopScope(
              onWillPop: () async{
                return true;
              },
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
                          Container(
                            padding: EdgeInsets.only(top: 25, bottom: 25, left: 30, right: 30),
                            decoration: BoxDecoration(
                                color: CustomColors.white,
                                borderRadius: BorderRadius.all(Radius.circular(10)),
                                border: Border.all(color: CustomColors.blue, width: 3)
                            ),
                            child: Center(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image(
                                    image: AssetImage('assets/images/ic_starts_rate.png'),
                                    height: 40,
                                  ),
                                  SizedBox(height: 10),
                                  Visibility(
                                    visible: title.trim()==''?false:true,
                                    child: Text(
                                      title,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontFamily: Strings.font_semiBold,
                                          fontWeight: FontWeight.bold,
                                          fontSize: Dimens.fontSize23,
                                          color: CustomColors.blackText
                                      ),
                                    ),
                                  ),
                                  Visibility(visible: title.trim()==''?false:true,child: SizedBox(height: 10)),
                                  Text(
                                    message!,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontFamily: Strings.font_book,
                                        fontSize: Dimens.fontSize16,
                                        color: CustomColors.blackText
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 25),
                          /*Btn*/
                          btnCustom(context, functionBtn, txtBtn, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 20, false)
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