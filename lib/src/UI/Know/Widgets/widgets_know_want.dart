import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:toc_toc/src/Models/data_pets_VO.dart';
import 'package:toc_toc/src/Models/userKnow/DataComunication.dart';
import 'package:toc_toc/src/Models/userKnow/DataKnowUs.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';

/*Item Pet*/
Widget itemPet(BuildContext context, String nameItem, String iconItem,
    bool? select, DataPetsVO? petSelected, Function function) {
  return Container(
    margin: EdgeInsets.only(right: 10),
    height: 70,
    child: InkWell(
      onTap: () {
        function(petSelected);
      },
      child: Column(
        children: [
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: select!
                    ? CustomColors.blueLightLabel.withOpacity(0.48)
                    : CustomColors.grayBackground, width: 3)),
            child: Center(
              child: Image(
                height: 55,
                width: 55,
                fit: BoxFit.fill,
                image: AssetImage(iconItem),
              ),
            ),
          ),
          Text(
            nameItem,
            textAlign: TextAlign.center,
            maxLines: 1,
            style: TextStyle(
                fontFamily: Strings.font_book,
                fontSize: Dimens.fontSize16,
                color: CustomColors.blackText),
          ),
        ],
      ),
    ),
  );
}
/*Item Communication*/
Widget itemCommunication(BuildContext context, String nameItem, String iconItem,
    bool? select, DataCommunicationVO? communicationSelected, Function function) {
  return Container(
    margin: EdgeInsets.only(right: 10),
    height: 70,
    child: InkWell(
      onTap: () {
        function(communicationSelected);
      },
      child: Column(
        children: [
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: select!
                    ? CustomColors.blueLightLabel.withOpacity(0.48)
                    : CustomColors.grayBackground, width: 3)),
            child: Center(
              child: Image(
                height: 55,
                width: 55,
                fit: BoxFit.fill,
                image: AssetImage(iconItem),
              ),
            ),
          ),
          Text(
            nameItem,
            textAlign: TextAlign.center,
            maxLines: 1,
            style: TextStyle(
                fontFamily: Strings.font_book,
                fontSize: Dimens.fontSize16,
                color: CustomColors.blackText),
          ),
        ],
      ),
    ),
  );
}
/*Item home*/
Widget itemKnow(BuildContext context, String nameItem, String iconItem,
    bool? select, DataKnowUsVO? petSelected, Function function) {
  return Container(
    margin: EdgeInsets.only(right: 10),
    height: 70,
    child: InkWell(
      onTap: () {
        function(petSelected);
      },
      child: Column(
        children: [
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: select!
                    ? CustomColors.blueLightLabel.withOpacity(0.48)
                    : CustomColors.grayBackground, width: 3)),
            child: Center(
              child: Image(
                height: 55,
                width: 55,
                fit: BoxFit.fill,
                image: AssetImage(iconItem),
              ),
            ),
          ),
          Text(
            nameItem,
            textAlign: TextAlign.center,
            maxLines: 1,
            style: TextStyle(
                fontFamily: Strings.font_book,
                fontSize: Dimens.fontSize16,
                color: CustomColors.blackText),
          ),
        ],
      ),
    ),
  );
}
/*Item placeholder know want*/
Widget itemLoadingKnowWant(BuildContext context) {
  return Container(
    margin: EdgeInsets.only(bottom: 15),
    child: Shimmer.fromColors(
      baseColor: CustomColors.grayBorder,
      highlightColor: CustomColors.grayBorder.withOpacity(.4),
      period: Duration(milliseconds: 900),
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          color: CustomColors.grayBorder.withOpacity(0.4),
        ),
      ),
    ),
  );
}
