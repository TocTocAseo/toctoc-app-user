
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';

/*Item address*/
Widget itemAddress (BuildContext context, Function function) {
  return Column(
    children: [
      Material(
        borderRadius: BorderRadius.all(Radius.circular(5)),
        color: CustomColors.white,
        child: InkWell(
          onTap: (){function();},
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
                          'Casa',
                          textAlign: TextAlign.start,
                          maxLines: 1,
                          style: TextStyle(
                              fontFamily: Strings.font_book,
                              fontSize: Dimens.fontSize12,
                              color: CustomColors.blackText
                          ),
                        ),
                        Text(
                          'Av. Boyacá N° 83 34',
                          textAlign: TextAlign.start,
                          maxLines: 2,
                          style: TextStyle(
                              fontFamily: Strings.font_semiBold,
                              fontSize: Dimens.fontSize14,
                              color: CustomColors.black
                          ),
                        ),
                      ],
                    )
                ),
                SizedBox(width: 10),
                Image(
                  image: AssetImage('assets/images/ic_remove_gray.png'),
                  fit: BoxFit.fill,
                  height: 32, width: 32,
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