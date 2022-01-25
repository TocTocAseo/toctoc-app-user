import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:toc_toc/src/Models/Notifications/data_get_notifications.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';

/*Item notifications*/
Widget itemNotifications (BuildContext context, ItemsNotifications item, Function function) {
  return Container(
    padding: EdgeInsets.only(left: 10, right: 10, top: 7, bottom: 7),
    color: CustomColors.white,
    child: Column(
      children: [
        /*Date notification*/
        Visibility(
          visible: false,
          child: Align(
          alignment: Alignment.topRight,
          child: Text(
            '08:50 am',
            textAlign: TextAlign.end,
            maxLines: 1,
            style: TextStyle(
                fontFamily: Strings.font_medium,
                fontSize: Dimens.fontSize14,
                color: CustomColors.blackText.withOpacity(.4)
            ),
          ),
        ),),
        /*Info*/
        Align(
          child: Container(
            child: Row(
              children: [
                Image(
                  image: AssetImage('assets/images/ic_photo_user.png'),
                  fit: BoxFit.cover,
                  height: 50, width: 50,
                ),
                SizedBox(width: 10),
                Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Toc toc te informa',
                          textAlign: TextAlign.start,
                          maxLines: 2,
                          style: TextStyle(
                              fontFamily: Strings.font_bold,
                              fontSize: Dimens.fontSize17,
                              color: CustomColors.black
                          ),
                        ),
                        Text(
                          item.message??"",
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              fontFamily: Strings.font_book,
                              fontSize: Dimens.fontSize17,
                              color: CustomColors.blackText
                          ),
                        ),
                      ],
                    )
                )
              ],
            ),
          ),
        ),
        /*Option delete notification*/
        InkWell(
          onTap: (){
            function(item.notifications?[0].id??"0");
          },
          child: Align(
            alignment: Alignment.bottomRight,
            child: Image(
              image: AssetImage('assets/images/ic_remove.png'),
              fit: BoxFit.cover,
              height: 27, width: 27,
            ),
          ),
        ),
        SizedBox(height: 10),
        Divider(color: CustomColors.grayBorder,height: 1,)
      ],
    ),
  );
}

/*Item placeholder notification*/
Widget itemLoadingNotification (BuildContext context) {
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