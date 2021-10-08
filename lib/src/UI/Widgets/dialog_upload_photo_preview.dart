import 'package:flutter/material.dart';
import 'package:flutter_animated_dialog/flutter_animated_dialog.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';

dialogUploadPhoto(BuildContext context, Function functionBtnCamera, Function functionBtnGallery) {
  /*Close dialog*/
  _closeDialog(){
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
                            padding: EdgeInsets.only(top: 0, bottom: 10, left: 0, right: 0),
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
                                  Container(
                                    padding: EdgeInsets.only(bottom: 10, top: 10),
                                    decoration: BoxDecoration(
                                      color: CustomColors.blue,
                                    ),
                                    child: Center(
                                      child: Text(
                                        Strings.selection,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontFamily: Strings.font_book,
                                            fontSize: Dimens.fontSize17,
                                            color: CustomColors.white
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 12,bottom: 12),
                                    child: Text(
                                      Strings.camera,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontFamily: Strings.font_medium,
                                          fontSize: Dimens.fontSize17,
                                          color: CustomColors.blackText
                                      ),
                                    ),
                                  ),
                                  Divider(height: 1, color: CustomColors.grayBorder),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 12,bottom: 12),
                                    child: Text(
                                      Strings.gallery,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontFamily: Strings.font_medium,
                                          fontSize: Dimens.fontSize17,
                                          color: CustomColors.blackText
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 25),
                          /*Btn Accept*/
                          btnCustom(context, _closeDialog, Strings.accept, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 30, false)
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