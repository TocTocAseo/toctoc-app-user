import 'package:flutter/material.dart';
import 'package:flutter_animated_dialog/flutter_animated_dialog.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';

dialogDifferentCity(BuildContext context, String message, String title,
    String txtBtnRight, Function functionLeft, Function functionRight) {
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
                return Future<bool>.value(true);
              },
              child: Scaffold(
                backgroundColor: CustomColors.transparent,
                body: Container(
                  margin: EdgeInsets.only(left: 20, right: 20, top: 307),
                  child: Column(
                    children: [
                      /*Info*/
                      Container(
                        decoration: BoxDecoration(
                          color: CustomColors.white,
                          borderRadius: BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
                        ),
                        child: Center(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 2, right: 2),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    IconButton(
                                      padding: EdgeInsets.all(0.0),
                                      color: Colors.red,
                                      icon: Image.asset(
                                          'assets/images/ic_close_gray.png'),
                                      iconSize: 30,
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                    )
                                  ],
                                ),
                              ),
                              Image(
                                image:
                                    AssetImage('assets/images/ic_location.png'),
                              ),
                              SizedBox(height: 40),
                              Text(
                                title,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontFamily: Strings.font_semiBold,
                                    fontSize: Dimens.fontSize28,
                                    color: CustomColors.titleGray),
                              ),
                              SizedBox(height: 25),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                child: Text(
                                  message,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontFamily: Strings.font_book,
                                      fontSize: Dimens.fontSize16,
                                      color: CustomColors.darkGray),
                                ),
                              ),
                              SizedBox(height: 25),
                              Text(
                                Strings.change_direction,
                                style: TextStyle(
                                    fontFamily: Strings.font_book,
                                    fontSize: Dimens.fontSize16,
                                    color: CustomColors.darkGray),
                              ),
                              SizedBox(height: 25),
                              Material(
                                color: CustomColors.blue,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(5)),
                                child: InkWell(
                                  onTap: () {
                                    functionRight();
                                  },
                                  splashColor: CustomColors.shadowGray,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(5)),
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        left: 10,
                                        right: 20,
                                        top: 10,
                                        bottom: 10),
                                    decoration: BoxDecoration(
                                        color: CustomColors.transparent,
                                        border: Border.all(
                                            color: CustomColors.blue, width: 1),
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(5))),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 50),
                                      child: Text(
                                        Strings.put_on,
                                        textAlign: TextAlign.center,
                                        maxLines: 1,
                                        style: TextStyle(
                                            fontFamily: Strings.font_bold,
                                            fontSize: Dimens.fontSize19,
                                            color: CustomColors.white),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 25)
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              )),
        );
      });
}
