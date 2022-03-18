
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:toc_toc/src/Models/data_address_VO.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';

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

Widget fieldSelectDropAddress (BuildContext context, Widget field) {
  return Container(
    width: MediaQuery.of(context).size.width,
    padding: EdgeInsets.only(left: 15, right: 5),
    decoration: BoxDecoration(
      color: CustomColors.white,
      border: Border.all(color: CustomColors.grayBorder,width: 1),
      borderRadius: BorderRadius.all(Radius.circular(5)),
    ),
    child: field,
  );
}

Widget fieldTextAddress (BuildContext context, Widget field) {
  return Container(
    width: MediaQuery.of(context).size.width,
    padding: EdgeInsets.only(left: 5, right: 5,top: 0,bottom: 0),
    decoration: BoxDecoration(
      color: CustomColors.white,
      border: Border.all(color: CustomColors.grayBorder,width: 1),
      borderRadius: BorderRadius.all(Radius.circular(5)),
    ),
    child: field,
  );
}

/*Item address*/
Widget itemAddress (BuildContext context, DataAddressInfoVO item, Function functionDelete, Function selectAdress) {
  return Column(
    children: [
      Material(
        borderRadius: BorderRadius.all(Radius.circular(5)),
        color: CustomColors.white,
        child: InkWell(
          onTap: (){ selectAdress(item);},
          splashColor: CustomColors.blueLight,
          highlightColor: CustomColors.blueLight,
          borderRadius: BorderRadius.all(Radius.circular(5)),
          child: Container(
            padding: EdgeInsets.only(top: 15, bottom: 15, left: 20, right: 20),
            decoration: BoxDecoration(
              color: CustomColors.transparent,
              borderRadius: BorderRadius.all(Radius.circular(5)),
              border: Border.all(color: CustomColors.grayBorder, width: 1),
            ),
            child: Row(
              children: [
                Image(
                  image: AssetImage('assets/images/ic_address_home.png'),
                  fit: BoxFit.fill,
                  height: 35, width: 35,
                ),
                SizedBox(width: 13),
                Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.typeHouse!,
                          textAlign: TextAlign.start,
                          maxLines: 1,
                          style: TextStyle(
                              fontFamily: Strings.font_book,
                              fontSize: Dimens.fontSize14,
                              color: CustomColors.blackText
                          ),
                        ),
                        Text(
                          item.name??"",
                         // item.typeStreet!+' '+item.street!+' # '+item.streetNumber!+'-'+item.interior!,
                          textAlign: TextAlign.start,
                          maxLines: 2,
                          style: TextStyle(
                              fontFamily: Strings.font_semiBold,
                              fontSize: Dimens.fontSize16,
                              color: CustomColors.black
                          ),
                        ),
                      ],
                    )
                ),
                SizedBox(width: 10),
                InkWell(
                  onTap: (){
                    functionDelete(item);
                    },
                  child: Container(
                    child: Image(
                      image: AssetImage('assets/images/ic_remove_gray.png'),
                      fit: BoxFit.fill,
                      height: 37, width: 37,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      SizedBox(height: 12)
    ],
  );
}

/*Item placeholder address*/
Widget itemLoadingAddress (BuildContext context) {
  return Container(
    margin: EdgeInsets.only(bottom: 12),
    padding: EdgeInsets.only(top: 10, bottom: 10, left: 15, right: 15),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.all(Radius.circular(5)),
      color: CustomColors.white,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Shimmer.fromColors(
          baseColor: CustomColors.grayBorder,
          highlightColor: CustomColors.grayBorder.withOpacity(.4),
          period: Duration(milliseconds:900),
          child: Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: CustomColors.grayBorder.withOpacity(0.4),
            ),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: Column(
            children: [
              Shimmer.fromColors(
                baseColor: CustomColors.grayBorder,
                highlightColor: CustomColors.grayBorder.withOpacity(.4),
                period: Duration(milliseconds:900),
                child: Container(
                  height: 20,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    color: CustomColors.grayBorder.withOpacity(0.4),
                  ),
                ),
              ),
              SizedBox(height: 5),
              Shimmer.fromColors(
                baseColor: CustomColors.grayBorder,
                highlightColor: CustomColors.grayBorder.withOpacity(.4),
                period: Duration(milliseconds:900),
                child: Container(
                  height: 20,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    color: CustomColors.grayBorder.withOpacity(0.4),
                  ),
                ),
              ),
            ],
          ),
        )
      ],
    ),
  );
}