import 'package:feature_discovery/feature_discovery.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:toc_toc/src/Models/data_services_VO.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

/*Item home*/
Widget itemHome (BuildContext context, String idShowCoachService, DataServicesInfoVO item, Function function) {
  return InkWell(
    onTap: (){function(item);},
    child: Container(
      padding: EdgeInsets.only(left: 20),
      margin: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: CustomColors.grayBorder),
        borderRadius: BorderRadius.all(Radius.circular(5)),
        color: CustomColors.white,
        boxShadow: [
          BoxShadow(
              color: CustomColors.shadowGray,
              blurRadius: 6.0,
              spreadRadius: 0.0,
              offset: Offset(0.0, 3.0)),
        ],
      ),
      child: Row(
        children: [
          /*Info*/
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 15, bottom: 15),
              child: Row(
                children: [
                  DescribedFeatureOverlay(
                    featureId: idShowCoachService,
                    targetColor: CustomColors.white,
                    textColor: CustomColors.white,
                    backgroundColor: CustomColors.blackText,
                    backgroundOpacity: 0.9,
                    contentLocation: ContentLocation.above,
                    title: Text(
                      Strings.msg_tutorial_home_service,
                      style: TextStyle(fontSize: Dimens.fontSize19,fontFamily: Strings.font_book),
                    ),
                    pulseDuration: Duration(seconds: 1),
                    enablePulsingAnimation: true,
                    overflowMode: OverflowMode.extendBackground,
                    openDuration: Duration(seconds: 1),
                    tapTarget: FadeInImage.assetNetwork(
                      fit: BoxFit.cover,
                      placeholder: 'assets/images/ic_house.png',
                      image: item.photoUrl!,
                      height: 55, width: 55,
                    ),
                    child: FadeInImage.assetNetwork(
                      height: 55,
                      width: 55,
                      fit: BoxFit.cover,
                      placeholder: 'assets/images/ic_house.png',
                      image: item.photoUrl!,
                    ),
                  ),
                  SizedBox(width: 12),
                  Container(color: CustomColors.grayBorder,width: 1, height: 80,),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name!,
                          textAlign: TextAlign.start,
                          maxLines: 1,
                          style: TextStyle(
                              fontFamily: Strings.font_bold,
                              fontSize: Dimens.fontSize16,
                              color: CustomColors.black
                          ),
                        ),
                        Text(
                          item.description!,
                          textAlign: TextAlign.start,
                          maxLines: 3,
                          style: TextStyle(
                              fontFamily: Strings.font_book,
                              fontSize: Dimens.fontSize14,
                              color: CustomColors.blackText
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          SizedBox(width: 7),
          /*Icon*/
          Container(
            width: 30,
            height: 110,
            decoration: BoxDecoration(
              color: CustomColors.blue,
              borderRadius: BorderRadius.only(topRight: Radius.circular(5),bottomRight: Radius.circular(5)),
            ),
            child: Center(
              child:  Image(
                fit: BoxFit.cover,
                image: AssetImage('assets/images/ic_arrow_next.png'),
                height: 15, width: 20,
              ),
            ),
          )
        ],
      ),
    ),
  );
}

/*Widget target tutorial coach*/
TargetContent target(String message,ContentAlign align) {
  return TargetContent(
      align: align,
      child: Container(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              message,
              textAlign: TextAlign.start,
              style: TextStyle(
                  fontFamily: Strings.font_book,
                  fontSize: Dimens.fontSize19,
                  color: CustomColors.white
              ),
            ),
          ],
        ),
      )
  );
}

/*Item placeholder service home*/
Widget itemLoadingServiceHome (BuildContext context) {
  return Container(
    margin: EdgeInsets.only(bottom: 20),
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