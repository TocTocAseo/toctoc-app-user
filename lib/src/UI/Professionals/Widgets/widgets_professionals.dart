import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as btn;
import 'package:shimmer/shimmer.dart';
import 'package:toc_toc/src/Models/data_professionals_VO.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';

/*Items professionals*/
Widget itemProfessional (BuildContext context, DataProfessionalsVO item, Function function, Function functionSelect) {
  return Column(
    children: [
      btn.Bounce(
        duration: Duration(milliseconds: 50),
        onPressed: (){functionSelect(item);},
        child: Container(
          padding: EdgeInsets.only(left: 12,right: 12,top: 15,bottom: 10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5)),
              color: item.select?CustomColors.blueBackgroundLight.withOpacity(.1):CustomColors.white,
              border: Border.all(color: item.select?CustomColors.blue:CustomColors.grayBorder)
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /*Image professional*/
              ZoomIn(
                delay: Duration(milliseconds: 150),
                duration: Duration(milliseconds: 500),
                child: Container(
                  height: 60,width: 60,
                  decoration: BoxDecoration(shape: BoxShape.circle,color: CustomColors.grayBackground),
                  child: Stack(
                    children: [
                      Center(
                        child: Image(
                          image: AssetImage('assets/images/img_logo_toctoc.png'),
                          fit: BoxFit.contain,
                          height: 40,
                          width: 40,
                        ),
                      ),
                      FadeIn(
                        duration: Duration(milliseconds: 550),
                        delay: Duration(milliseconds: 300),
                        child: ClipRRect(
                          borderRadius: BorderRadius.all(Radius.circular(60)),
                          child: FadeInImage.assetNetwork(
                            fit: BoxFit.cover,
                            placeholder: '',
                            image: item.photoUrl,
                            height: 60, width: 60,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 20),
              /*Info professional*/
              Expanded(
                child: FadeIn(
                  delay: Duration(milliseconds: 150),
                  duration: Duration(milliseconds: 500),
                  child: Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          textAlign: TextAlign.start,
                          maxLines: 2,
                          style: TextStyle(
                              fontFamily: Strings.font_semiBold,
                              fontSize: Dimens.fontSize19,
                              color: CustomColors.blackText
                          ),
                        ),
                        Text(
                          item.position,
                          textAlign: TextAlign.start,
                          maxLines: 2,
                          style: TextStyle(
                              fontFamily: Strings.font_book,
                              fontSize: Dimens.fontSize14,
                              color: CustomColors.blackText
                          ),
                        ),
                        SizedBox(height: 10),
                        InkWell(
                          onTap: (){function();},
                          child: Container(
                            padding: EdgeInsets.only(left: 8,right: 8,top: 3,bottom: 3),
                            decoration: BoxDecoration(
                                color: CustomColors.white,
                                border: Border.all(color: CustomColors.blue,width: 1),
                                borderRadius: BorderRadius.all(Radius.circular(5))
                            ),
                            child: Text(
                              Strings.view_more,
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              style: TextStyle(
                                  fontFamily: Strings.font_medium,
                                  fontSize: Dimens.fontSize14,
                                  color: CustomColors.blue
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 15),
              Image(image: item.select?AssetImage('assets/images/ic_check_select.png'):AssetImage('assets/images/ic_check_no_select.png'),width: 18,height: 18,fit: BoxFit.cover,),
            ],
          ),
        ),
      ),
      SizedBox(height: 15)
    ],
  );
}

/*Item placeholder professionals*/
Widget itemLoadingProfessionals (BuildContext context) {
  return Container(
    margin: EdgeInsets.only(bottom: 10),
    padding: EdgeInsets.only(top: 10, bottom: 10, left: 10, right: 10),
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
            height: 60,
            width: 60,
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
                  height: 60,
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