
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';

/*Item home*/
Widget itemQuestionHelpCenter (BuildContext context, String item, Function function) {
  return InkWell(
    onTap: (){function();},
    child: Container(
      margin: EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(6)),
        border: Border.all(color: CustomColors.grayBorder),
          color: CustomColors.blueLight
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.only(top: 10,bottom: 10,left: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(topLeft: Radius.circular(6), bottomLeft: Radius.circular(6)),
                border: Border.all(color: CustomColors.transparent),
                color: Colors.white,
              ),
              child: Text(
                item,
                textAlign: TextAlign.start,
                style: TextStyle(
                    fontFamily: Strings.font_book,
                    fontSize: Dimens.fontSize17,
                    color: CustomColors.blackText
                ),
              ),
            ),
          ),

          Container(
            width: 35,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.only(topRight: Radius.circular(6), bottomRight: Radius.circular(6)),
                color: CustomColors.blueLight
            ),
            child: Center(
              child: Image(
                image: AssetImage('assets/images/ic_arrow_blue.png'),
                fit: BoxFit.cover,
                height: 20, width: 20,
              ),
            ),
          )
        ],
      ),
    ),
  );
}

/*Item placeholder question*/
Widget itemLoadingQuestion (BuildContext context) {
  return Container(
    margin: EdgeInsets.only(bottom: 12),
    padding: EdgeInsets.only(top: 12, bottom: 12, left: 10, right: 10),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.all(Radius.circular(5)),
      color: CustomColors.white,
    ),
    child: Shimmer.fromColors(
      baseColor: CustomColors.grayBorder,
      highlightColor: CustomColors.grayBorder.withOpacity(.4),
      period: Duration(milliseconds:900),
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 20,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          color: CustomColors.grayBorder.withOpacity(0.4),
        ),
      ),
    ),
  );
}

/*Item placeholder detail question*/
Widget itemLoadingDetail (BuildContext context) {
  return Container(
    padding: EdgeInsets.only(top: 10, bottom: 10, left: 10, right: 10),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.all(Radius.circular(5)),
      color: CustomColors.white,
    ),
    child: Shimmer.fromColors(
      baseColor: CustomColors.grayBorder,
      highlightColor: CustomColors.grayBorder.withOpacity(.4),
      period: Duration(milliseconds:900),
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 20,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          color: CustomColors.grayBorder.withOpacity(0.4),
        ),
      ),
    ),
  );
}

/*Item detail question help center*/
Widget detailHelpCenter(BuildContext context, bool loading){
  return FadeInUpBig(
    delay: Duration(milliseconds: 100),
    duration: Duration(milliseconds: 650),
    child: Container(
      padding: EdgeInsets.only(top: 20, left: 20, right: 20, bottom: 25),
      decoration: BoxDecoration(
        color: CustomColors.white,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /*Question*/
          Container(
            child: Row(
              children: [
                SpinPerfect(
                  delay: Duration(milliseconds: 800),
                  duration: Duration(milliseconds: 500),
                  child: Image(
                    fit: BoxFit.cover,
                    image: AssetImage('assets/images/ic_question_help.png'),
                    height: 50, width: 50,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                    child: !loading?Text(
                      '¿Como puedo cambiar o cancelar una reserva?',
                      textAlign: TextAlign.start,
                      style: TextStyle(
                          fontFamily: Strings.font_semiBold,
                          fontSize: Dimens.fontSize19,
                          color: CustomColors.black
                      ),
                    ):
                    itemLoadingDetail(context)
                )
              ],
            ),
          ),
          SizedBox(height: 20),
          /*Answer*/
          !loading?Container(
            child: Text(
              'Lorem ipsum dolor sit amet, consectetuer adipiscing elit, sed diam nonummy nibh euismod tincidunt ut laoreet dolore magna aliquam erat volutpat. Ut wisi enim ad minim veniam, quis nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea commodo consequat. Duis autem vel eum iriure dolor in hendrerit in vulputate vcommodo consequat.',
              textAlign: TextAlign.start,
              style: TextStyle(
                  fontFamily: Strings.font_book,
                  fontSize: Dimens.fontSize17,
                  color: CustomColors.blackText
              ),
            ),
          ):
          Container(
            child: Column(
              children: [
                itemLoadingDetail(context),
                itemLoadingDetail(context),
                itemLoadingDetail(context),
                itemLoadingDetail(context),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}