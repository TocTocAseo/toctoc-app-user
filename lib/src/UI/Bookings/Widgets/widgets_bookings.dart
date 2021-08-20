import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';

/*Item selector type hour service*/
Widget itemSelectorHour(BuildContext context, String nameItem, int hour, bool select, Function function) {
  return Bounce(
    duration: Duration(milliseconds: 160),
    onPressed: (){function(hour);},
    child: Container(
      height: 50,
      padding: EdgeInsets.only(top: 10,bottom: 10,left: 15,right: 15),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(5)),
          border: Border.all(color: select?CustomColors.blue:CustomColors.grayBorder,width: 1),
          color: select?CustomColors.blueLight:CustomColors.grayLightBackground
      ),
      child: Row(
        children: [
          Image(image: select?AssetImage('assets/images/ic_check_select.png'):AssetImage('assets/images/ic_check_no_select.png'),width: 20,height: 20,fit: BoxFit.cover,),
          SizedBox(width: 15),
          Expanded(
            child: Text(
              nameItem,
              textAlign: TextAlign.start,
              maxLines: 1,
              style: TextStyle(
                  fontFamily: Strings.font_book,
                  fontSize: Dimens.fontSize17,
                  color: CustomColors.blackText
              ),
            ),
          )
        ],
      ),
    ),
  );
}

/*Check same hour service*/
Widget checkServiceSameHour(bool selectSameHour,Function function) {
  return Container(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        InkWell(onTap:(){function();},child: Image(image: selectSameHour?AssetImage('assets/images/ic_checkbox_select.png'):AssetImage('assets/images/ic_checkbox_no_select.png'),width: 30,height: 30,fit: BoxFit.cover,)),
        SizedBox(width: 5),
        Expanded(
          child: Text(
            Strings.service_same_hour,
            textAlign: TextAlign.start,
            style: TextStyle(
                fontFamily: Strings.font_book,
                fontSize: Dimens.fontSize16,
                color: CustomColors.blackText
            ),
          ),
        )
      ],
    ),
  );
}

/*Select range time*/
Widget fieldSelectDropRangeTime (BuildContext context, Widget field) {
  return Container(
    width: MediaQuery.of(context).size.width,
    padding: EdgeInsets.only(left: 15, right: 5),
    decoration: BoxDecoration(
      color: CustomColors.blueLight.withOpacity(.8),
      border: Border.all(color: CustomColors.blue.withOpacity(.8),width: 1),
      borderRadius: BorderRadius.all(Radius.circular(6)),
    ),
    child: field,
  );
}

/*Item day with same hour*/
Widget itemDayServiceSameHour(BuildContext context,String date,String hour) {
  return Column(
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(alignment:Alignment.centerLeft,width: 4,height: 30,decoration: BoxDecoration(color: CustomColors.blue,borderRadius: BorderRadius.all(Radius.circular(20))),),
          Expanded(
            child: Stack(
              children: [
                Container(
                  margin: EdgeInsets.only(top: 5,right: 5),
                  padding: EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                    border: Border.all(color: CustomColors.blue.withOpacity(.6),width: 1),
                    color: CustomColors.blueLight.withOpacity(.6)
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          date,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: TextStyle(
                              fontFamily: Strings.font_book,
                              fontSize: Dimens.fontSize15,
                              color: CustomColors.blackText
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Container(width: 1,height: 30,color: CustomColors.grayBorder,),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          hour,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: TextStyle(
                              fontFamily: Strings.font_book,
                              fontSize: Dimens.fontSize15,
                              color: CustomColors.blackText
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Image(
                    height: 20,width: 20,
                    fit: BoxFit.fill,
                    image: AssetImage('assets/images/ic_close_red.png'),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
      SizedBox(height: 10,),
    ],
  );
}