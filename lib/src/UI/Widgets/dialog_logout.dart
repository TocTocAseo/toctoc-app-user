import 'package:flutter/material.dart';
import 'package:flutter_animated_dialog/flutter_animated_dialog.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

final prefs = PreferencesUser();

dialogLogOut(BuildContext context) {
  /*Event Btn Exit*/
  void functionExit(){
    Navigator.pop(context);
    Future.delayed(const Duration(milliseconds: 600),(){
      prefs.uidUser="0";
      prefs.dataUser = "0";
      singleton.idItemMenu=1;
      functions.logOutUser(context);
    });
  }
  void functionCancel(){
    Navigator.pop(context);
  }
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
                          Container(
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
                                  Text(
                                    Strings.log_out_message,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontFamily: Strings.font_bold,
                                        fontSize: Dimens.fontSize19,
                                        color: CustomColors.black
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 25),
                          /*Btn*/
                          Container(
                            child: Row(
                              children: [
                                Expanded(child: btnCustom(context, functionCancel, Strings.cancel, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_semiBold, Dimens.fontSize17, TextAlign.center, 20, false)),
                                SizedBox(width: 10),
                                Expanded(child: btnCustom(context, functionExit, Strings.accept, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_semiBold, Dimens.fontSize17, TextAlign.center, 20, false)),
                              ],
                            ),
                          )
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