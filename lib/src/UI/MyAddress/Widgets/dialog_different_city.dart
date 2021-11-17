import 'package:flutter/material.dart';
import 'package:flutter_animated_dialog/flutter_animated_dialog.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';

dialogDifferentCity(BuildContext context, String message, String title, String txtBtnRight,
    Function functionLeft, Function functionRight) {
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
                  margin: EdgeInsets.only(left: 40, right: 40, top: 80),
                  child: Column(
                    children: [
                      /*Info*/
                      Container(
                        decoration: BoxDecoration(
                            color: CustomColors.white,
                            borderRadius: BorderRadius.all(Radius.circular(10)),),
                        child: Center(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 2, right: 2),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [Image(
                                    image: AssetImage('assets/images/ic_close_gray.png'),
                                  ),],
                                ),
                              ),
                              Image(
                                image: AssetImage('assets/images/ic_location.png'),
                              ),
                              Text(
                                title,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontFamily: Strings.font_semiBold,
                                    fontSize: Dimens.fontSize28,
                                    color: CustomColors.titleGray),
                              ),
                              SizedBox(height: 10),
                              Text(
                                message,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontFamily: Strings.font_book,
                                    fontSize: Dimens.fontSize16,
                                    color: CustomColors.darkGray),
                              ),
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
