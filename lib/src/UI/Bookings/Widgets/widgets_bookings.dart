import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as btn;
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:shimmer/shimmer.dart';
import 'package:toc_toc/src/Models/data_activities_service.dart';
import 'package:toc_toc/src/Models/data_areas_service_VO.dart';
import 'package:toc_toc/src/Models/data_duration_services_VO.dart';
import 'package:toc_toc/src/Models/data_gifts.dart';
import 'package:toc_toc/src/Models/data_machines_VO.dart';
import 'package:toc_toc/src/Models/data_range_time_service_VO.dart';
import 'package:toc_toc/src/Models/data_service_date_different_hour.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_default.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';
import 'package:transparent_image/transparent_image.dart';

/*Item selector type hour service*/
Widget itemSelectorHour(
    BuildContext context, DataDurationServicesInfoVO item, Function function) {
  return btn.Bounce(
    duration: Duration(milliseconds: 160),
    onPressed: () {
      function(item);
    },
    child: Container(
      padding: EdgeInsets.only(top: 5, bottom: 5, left: 15, right: 15),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(5)),
          border: Border.all(
              color: item.select! ? CustomColors.blue : CustomColors.grayBorder,
              width: 1),
          color:
          item.select!
              ? CustomColors.blueLight
              : CustomColors.grayLightBackground
      ),
      child: Column(
        children: [
          Row(
            children: [
              Image(
                image: item.select!
                    ? AssetImage('assets/images/ic_check_select.png')
                    : AssetImage('assets/images/ic_check_no_select.png'),
                width: 20,
                height: 20,
                fit: BoxFit.cover,
              ),
              SizedBox(width: 15),
              Expanded(
                child: Text(
                  (item.serviceType?.hours ?? 0).toString() + " horas",//item.serviceType?.name ?? "",
                  textAlign: TextAlign.start,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontFamily: Strings.font_book,
                      fontSize: Dimens.fontSize17,
                      color: CustomColors.blackText),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Divider(
              color: item.select!
              ? CustomColors.blue : CustomColors.grayBorder,
            ),
          ),
          SizedBox(height: 2),
          /*Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             /* Container(
                width: 5,
                height: 5,
                decoration: BoxDecoration(
                    shape: BoxShape.circle, color: CustomColors.black),
              ),
              SizedBox(
                width: 5,
              ),*/
              Text(
                (item.serviceType?.hours ?? 0).toString() + " horas",
                textAlign: TextAlign.start,
                maxLines: 1,
                style: TextStyle(
                    fontFamily: Strings.font_book,
                    fontSize: Dimens.fontSize14,
                    color: CustomColors.blackText),
              ),
            ],
          ),*/
        ],
      ),
    ),
  );
}

/*Check same hour service*/
Widget checkServiceSameHour(bool selectSameHour, Function function) {
  return Container(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        InkWell(
            onTap: () {
              function();
            },
            child: Image(
              image: selectSameHour
                  ? AssetImage('assets/images/ic_checkbox_select.png')
                  : AssetImage('assets/images/ic_checkbox_no_select.png'),
              width: 30,
              height: 30,
              fit: BoxFit.cover,
            )),
        SizedBox(width: 5),
        Expanded(
          child: Text(
            Strings.service_same_hour,
            textAlign: TextAlign.start,
            style: TextStyle(
                fontFamily: Strings.font_book,
                fontSize: Dimens.fontSize16,
                color: CustomColors.blackText),
          ),
        )
      ],
    ),
  );
}

/*Select range time*/
Widget fieldSelectDropRangeTime(BuildContext context, Widget field) {
  return Container(
    width: MediaQuery.of(context).size.width,
    padding: EdgeInsets.only(left: 15, right: 5),
    decoration: BoxDecoration(
      color: CustomColors.blueLight.withOpacity(.8),
      border: Border.all(color: CustomColors.blue.withOpacity(.8), width: 1),
      borderRadius: BorderRadius.all(Radius.circular(6)),
    ),
    child: field,
  );
}

/*Item day with same hour*/
Widget itemDayServiceSameHour(BuildContext context, String date, String hour,
    DataServiceDateDifferentHour item, DateTime? day, Function function) {
  void _removeDate() async {
    Navigator.pop(context);
    await Future.delayed(Duration(milliseconds: 650));
    function(day, item);
  }

  void _cancelRemove() {
    Navigator.pop(context);
  }

  return Column(
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            alignment: Alignment.centerLeft,
            width: 4,
            height: 30,
            decoration: BoxDecoration(
                color: CustomColors.blue,
                borderRadius: BorderRadius.all(Radius.circular(20))),
          ),
          Expanded(
            child: Stack(
              children: [
                Container(
                  margin: EdgeInsets.only(top: 5, right: 5),
                  padding:
                      EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                      border: Border.all(
                          color: CustomColors.blue.withOpacity(.6), width: 1),
                      color: CustomColors.blueLight.withOpacity(.6)),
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
                              color: CustomColors.blackText),
                        ),
                      ),
                      SizedBox(width: 10),
                      Container(
                        width: 1,
                        height: 30,
                        color: CustomColors.grayBorder,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          hour,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: TextStyle(
                              fontFamily: Strings.font_book,
                              fontSize: Dimens.fontSize15,
                              color: CustomColors.blackText),
                        ),
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: InkWell(
                    onTap: () {
                      functions.openDialogDelete(
                          context, _cancelRemove, _removeDate);
                    },
                    child: Container(
                      child: Image(
                        height: 20,
                        width: 20,
                        fit: BoxFit.fill,
                        image: AssetImage('assets/images/ic_close_red.png'),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
      SizedBox(
        height: 10,
      ),
    ],
  );
}

/*Item day with different hour*/
Widget itemDayServiceDifferentHour(
    BuildContext context,
    DataServiceDateDifferentHour item,
    DateTime? day,
    Function function,
    Function functionAddHour) {
  void _removeDate() async {
    Navigator.pop(context);
    await Future.delayed(Duration(milliseconds: 650));
    function(day, item);
  }

  void _cancelRemove() {
    Navigator.pop(context);
  }

  return Column(
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            alignment: Alignment.centerLeft,
            width: 4,
            height: 30,
            decoration: BoxDecoration(
                color: CustomColors.blue,
                borderRadius: BorderRadius.all(Radius.circular(20))),
          ),
          Expanded(
            child: Stack(
              children: [
                Container(
                  margin: EdgeInsets.only(top: 5, right: 5),
                  padding:
                      EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                      border: Border.all(
                          color: CustomColors.blue.withOpacity(.6), width: 1),
                      color: CustomColors.blueLight.withOpacity(.6)),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          utils.formatDate(item.date.toString()),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: TextStyle(
                              fontFamily: Strings.font_book,
                              fontSize: Dimens.fontSize15,
                              color: CustomColors.blackText),
                        ),
                      ),
                      SizedBox(width: 10),
                      Container(
                        width: 1,
                        height: 30,
                        color: CustomColors.grayBorder,
                      ),
                      SizedBox(width: 10),
                      item.hour!.trim() != '' || item.hour!.trim().isNotEmpty
                          ? Expanded(
                              child: Text(
                                item.hour!,
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                style: TextStyle(
                                    fontFamily: Strings.font_book,
                                    fontSize: Dimens.fontSize15,
                                    color: CustomColors.blackText),
                              ),
                            )
                          : Expanded(
                              child: InkWell(
                                onTap: () {
                                  functionAddHour(item);
                                },
                                child: Container(
                                  margin: EdgeInsets.only(right: 10, left: 5),
                                  padding: EdgeInsets.only(
                                      left: 10, right: 10, top: 6, bottom: 6),
                                  decoration: BoxDecoration(
                                      color: CustomColors.blueLight
                                          .withOpacity(.2),
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(6)),
                                      border: Border.all(
                                          color: CustomColors.blueLight
                                              .withOpacity(.2),
                                          width: 1)),
                                  child: Text(
                                    Strings.add_hour,
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    style: TextStyle(
                                        fontFamily: Strings.font_semiBold,
                                        fontSize: Dimens.fontSize17,
                                        color: CustomColors.blue),
                                  ),
                                ),
                              ),
                            ),
                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: InkWell(
                    onTap: () {
                      functions.openDialogDelete(
                          context, _cancelRemove, _removeDate);
                    },
                    child: Container(
                      child: Image(
                        height: 25,
                        width: 25,
                        fit: BoxFit.fill,
                        image: AssetImage('assets/images/ic_close_red.png'),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
      SizedBox(
        height: 10,
      ),
    ],
  );
}

/*Item day summary booking*/
Widget itemDayServiceSummaryBooking(
    BuildContext context,
    String date,
    String hour,
    DataServiceDateDifferentHour item,
    DateTime? day,
    Function function) {
  void _removeDate() async {
    Navigator.pop(context);
    await Future.delayed(Duration(milliseconds: 650));
    function(day, item);
  }

  void _cancelRemove() {
    Navigator.pop(context);
  }

  return Column(
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            alignment: Alignment.centerLeft,
            width: 4,
            height: 30,
            decoration: BoxDecoration(
                color: CustomColors.blue,
                borderRadius: BorderRadius.all(Radius.circular(20))),
          ),
          Expanded(
            child: Stack(
              children: [
                Container(
                  margin: EdgeInsets.only(top: 5, right: 5),
                  padding:
                      EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                      border:
                          Border.all(color: CustomColors.grayBorder, width: 1),
                      color: CustomColors.white),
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
                              color: CustomColors.blackText),
                        ),
                      ),
                      SizedBox(width: 10),
                      Container(
                        width: 1,
                        height: 30,
                        color: CustomColors.grayBorder,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          hour,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: TextStyle(
                              fontFamily: Strings.font_book,
                              fontSize: Dimens.fontSize15,
                              color: CustomColors.blackText),
                        ),
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: InkWell(
                    onTap: () {
                      functions.openDialogDelete(
                          context, _cancelRemove, _removeDate);
                    },
                    child: Container(
                      child: Image(
                        height: 20,
                        width: 20,
                        fit: BoxFit.fill,
                        image: AssetImage('assets/images/ic_close_red.png'),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
      SizedBox(
        height: 10,
      ),
    ],
  );
}

/*Item day summary booking confirmation*/
Widget itemDayServiceSummaryBookingConfirmation(
    BuildContext context,
    String date,
    String hour,
    DataServiceDateDifferentHour item,
    DateTime? day) {
  return Column(
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            alignment: Alignment.centerLeft,
            width: 4,
            height: 30,
            decoration: BoxDecoration(
                color: CustomColors.blue,
                borderRadius: BorderRadius.all(Radius.circular(20))),
          ),
          Expanded(
            child: Stack(
              children: [
                Container(
                  margin: EdgeInsets.only(top: 5, right: 5),
                  padding:
                      EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                      border:
                          Border.all(color: CustomColors.grayBorder, width: 1),
                      color: CustomColors.white),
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
                              color: CustomColors.blackText),
                        ),
                      ),
                      SizedBox(width: 10),
                      Container(
                        width: 1,
                        height: 30,
                        color: CustomColors.grayBorder,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          hour,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: TextStyle(
                              fontFamily: Strings.font_book,
                              fontSize: Dimens.fontSize15,
                              color: CustomColors.blackText),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ],
  );
}

/*Item range hour*/
Widget itemRangeHour(
    BuildContext context, DataRangeTimeServiceInfoVO item, Function function) {
  return Column(
    children: [
      InkWell(
        onTap: () {
          function(item);
        },
        child: Container(
          margin: EdgeInsets.only(top: 5, right: 5),
          padding: EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5)),
              border: Border.all(
                  color:
                      item.select ? CustomColors.blue : CustomColors.grayBorder,
                  width: 1),
              color: item.select
                  ? CustomColors.blueLight
                  : CustomColors.white.withOpacity(.6)),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    color: item.select
                        ? CustomColors.blue.withOpacity(.3)
                        : CustomColors.grayBorder),
                height: 30,
                width: 30,
                child: Image(
                  height: 22,
                  width: 22,
                  fit: BoxFit.contain,
                  image: item.select
                      ? AssetImage('assets/images/ic_time_blue.png')
                      : AssetImage('assets/images/ic_time_gray.png'),
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: Text(
                  item.open! + ' - ' + item.close!,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: TextStyle(
                      fontFamily: Strings.font_book,
                      fontSize: Dimens.fontSize16,
                      color: CustomColors.blackText),
                ),
              ),
              SizedBox(width: 15),
              Image(
                height: 18,
                width: 18,
                fit: BoxFit.fill,
                image: item.select
                    ? AssetImage('assets/images/ic_check_select.png')
                    : AssetImage('assets/images/ic_check_no_select.png'),
              ),
            ],
          ),
        ),
      ),
      SizedBox(
        height: 10,
      ),
    ],
  );
}

/*Item placeholder range time*/
Widget itemLoadingRangeTime(BuildContext context) {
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
          period: Duration(milliseconds: 900),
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
                period: Duration(milliseconds: 900),
                child: Container(
                  height: 40,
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

/*Item placeholder type services*/
Widget itemLoadingTypeServices(BuildContext context) {
  return Container(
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
          period: Duration(milliseconds: 900),
          child: Container(
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: CustomColors.grayBorder.withOpacity(0.4),
            ),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: Shimmer.fromColors(
            baseColor: CustomColors.grayBorder,
            highlightColor: CustomColors.grayBorder.withOpacity(.4),
            period: Duration(milliseconds: 900),
            child: Container(
              height: 30,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                color: CustomColors.grayBorder.withOpacity(0.4),
              ),
            ),
          ),
        )
      ],
    ),
  );
}

/*Item placeholder areas*/
Widget itemLoadingAreas(BuildContext context) {
  return Container(
    padding: EdgeInsets.only(top: 5, bottom: 5, left: 5, right: 5),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.all(Radius.circular(5)),
      color: CustomColors.white,
    ),
    child: Column(
      children: [
        Shimmer.fromColors(
          baseColor: CustomColors.grayBorder,
          highlightColor: CustomColors.grayBorder.withOpacity(.4),
          period: Duration(milliseconds: 900),
          child: Container(
            height: 100,
            width: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5)),
              color: CustomColors.grayBorder.withOpacity(0.4),
            ),
          ),
        ),
        SizedBox(height: 10),
        Shimmer.fromColors(
          baseColor: CustomColors.grayBorder,
          highlightColor: CustomColors.grayBorder.withOpacity(.4),
          period: Duration(milliseconds: 900),
          child: Container(
            height: 25,
            width: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5)),
              color: CustomColors.grayBorder.withOpacity(0.4),
            ),
          ),
        ),
      ],
    ),
  );
}

/*Item placeholder areas custom*/
Widget itemLoadingAreasCustom(BuildContext context) {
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
          period: Duration(milliseconds: 900),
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
                period: Duration(milliseconds: 900),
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

/*Container contact custom service*/
Widget containerCustomService(
    BuildContext context, bool viewLoading, String? phone, Function function) {
  return Container(
    padding: EdgeInsets.only(left: 20, right: 20, top: 15, bottom: 15),
    decoration: BoxDecoration(
        color: CustomColors.grayLightBackground,
        borderRadius: BorderRadius.all(Radius.circular(5))),
    child: Column(
      children: [
        Text(
          Strings.custom_service,
          textAlign: TextAlign.start,
          style: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize16,
              color: CustomColors.blackText),
        ),
        Divider(
          color: CustomColors.grayBorder,
          height: 20,
        ),
        Container(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image(
                height: 38,
                width: 38,
                fit: BoxFit.cover,
                image: AssetImage('assets/images/ic_whatsapp.png'),
              ),
              SizedBox(width: 15),
              Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      Strings.more_information,
                      textAlign: TextAlign.start,
                      style: TextStyle(
                          fontFamily: Strings.font_bold,
                          fontSize: Dimens.fontSize19,
                          color: CustomColors.black),
                    ),
                    !viewLoading
                        ? Text(
                            phone!,
                            textAlign: TextAlign.start,
                            style: TextStyle(
                                fontFamily: Strings.font_medium,
                                fontSize: Dimens.fontSize14,
                                color: CustomColors.blackText),
                          )
                        : Container(
                            child: SpinKitThreeBounce(
                              color: CustomColors.blueDark,
                              size: 20,
                            ),
                          ),
                  ],
                ),
              )
            ],
          ),
        ),
        SizedBox(height: 20),
        Container(
          margin: EdgeInsets.only(left: 53, right: 25),
          child: Row(
            children: [
              btnCustom(
                  context,
                  function,
                  Strings.write_us,
                  CustomColors.blueDark,
                  CustomColors.blueDark,
                  CustomColors.white,
                  Strings.font_book,
                  Dimens.fontSize14,
                  TextAlign.center,
                  30,
                  false)
            ],
          ),
        ),
      ],
    ),
  );
}

/*Item benefits*/
Widget itemBenefits(BuildContext context, ItemsGift item, Function function) {
  return Column(
    children: [
      InkWell(
        onTap: () {
          function(item);
        },
        child: Container(
            child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image(
                  height: 20,
                  width: 20,
                  fit: BoxFit.cover,
                  image: item.select!
                      ? AssetImage('assets/images/ic_star_select.png')
                      : AssetImage('assets/images/ic_star_no_select.png'),
                ),
                SizedBox(width: 10),
                Text(
                  _calculateBenefit(item),
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      fontFamily: Strings.font_book,
                      fontSize: Dimens.fontSize16,
                      color: CustomColors.blackText),
                ),
              ],
            ),
          ],
        )),
      ),
      SizedBox(height: 10)
    ],
  );
}

/*Calculate gift with discount, machine or reforichment*/
_calculateBenefit(ItemsGift item) {
  switch (item.giftProperties!.giftType) {
    case "machine":
      String text = item.giftProperties?.machine?.name ?? "";
      return text;
    case "discount":
      String text = "Descuento de " +
          (((item.giftProperties?.discountPercent ?? 0) * 100))
              .toStringAsFixed(0) +
          "%";
      return text;
    case "reinforcement":
      String text = "Refuerzo de " +
          (item.giftProperties?.hours ?? 0).toString() +
          " horas ";
      return text;
    default:
      {
        return "";
      }
  }
}

/*Item Machine*/
Widget itemMachine(
    BuildContext context, DataMachinesInfoVO? machine, Function onOk) {
  print("mACHINE URL ${machine?.photoUrl }");
  return Container(
    color: CustomColors.grayLightBackground.withOpacity(1),
    padding: EdgeInsets.symmetric(vertical: 10),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        /*Image*/
        Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                    child: FadeInImage.memoryNetwork(
                      fit: BoxFit.fill,
                      placeholder: kTransparentImage,
                      image: machine?.photoUrl ??
                          'https://picsum.photos/250?image=9',
                      height: 100,
                      width: 100,
                      imageErrorBuilder: (_,__,___){
                        return Container(
                          height: 100,
                          width: 100,
                          color: Colors.transparent,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(width: 10),
        /*Price and button detail*/
        Container(
          padding: EdgeInsets.symmetric(vertical: 5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                Strings.price,
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.blueDark,
                    fontWeight: FontWeight.bold),
              ),
              Text(
                String.fromCharCodes(new Runes('\u0024')) +
                    utils.formatMoney(machine!.price ?? 0).toString(),
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize20,
                    color: CustomColors.blue,
                    fontWeight: FontWeight.bold),
              ),
              InkWell(
                onTap: () {
                  functions.openBookingDetailSpecificMachine(context);
                },
                child: Container(
                  padding:
                      EdgeInsets.only(top: 5, bottom: 5, left: 7, right: 2),
                  decoration: BoxDecoration(
                      color: CustomColors.blue,
                      borderRadius: BorderRadius.all(Radius.circular(5))),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        Strings.view_more,
                        textAlign: TextAlign.start,
                        maxLines: 1,
                        style: TextStyle(
                            fontFamily: Strings.font_book,
                            fontSize: Dimens.fontSize14,
                            color: CustomColors.white),
                      ),
                      SizedBox(width: 5),
                      Image(
                        image: AssetImage('assets/images/ic_arrow_next.png'),
                        width: 20,
                        height: 20,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 40),
        /*Add button*/
        Column(
          children: [
            Container(
              child: Row(
                children: [
                  Text(
                    Strings.add,
                    style: TextStyle(
                        fontFamily: Strings.font_light,
                        fontSize: Dimens.fontSize13,
                        color: CustomColors.grayText),
                  ),
                  IconButton(
                    padding: EdgeInsets.all(0.0),
                    color: Colors.red,
                    icon: Image.asset('assets/images/ic_add.png', width: 30),
                    onPressed: () {
                      dialogDefault(context, '', Strings.verification_machine,
                          Strings.accept, () {
                        onOk();
                        Navigator.pop(context);
                      });
                    },
                  )
                ],
              ),
            )
          ],
        ),
      ],
    ),
  );
}

/*Container values service*/
Widget containerValuesService(BuildContext context, String? discount,
    String? costBasic, String? total, Function function) {
  return Container(
    decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12), topRight: Radius.circular(12)),
        color: CustomColors.blue),
    child: Column(
      children: [
        SizedBox(height: 20),
        /*Cost Basic*/
        Container(
          padding: EdgeInsets.only(top: 10, bottom: 10, left: 30, right: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                Strings.cost_basic,
                textAlign: TextAlign.start,
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.white),
              ),
              Text(
                Strings.signe_price +
                    utils
                        .formatMoney(utils.convertDoubleToInt(costBasic ?? '0'))
                        .trim(),
                textAlign: TextAlign.end,
                style: TextStyle(
                    fontFamily: Strings.font_book,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.white),
              ),
            ],
          ),
        ),
        /*Discount*/
        Visibility(
          visible:  (discount !="0.0"),
          child: Container(
            padding: EdgeInsets.only(top: 10, bottom: 10, left: 30, right: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  Strings.discount,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      fontFamily: Strings.font_bold,
                      fontSize: Dimens.fontSize16,
                      color: CustomColors.white),
                ),
                Text(
                  (discount == "0.0")
                      ? Strings.signe_price +
                          utils
                              .formatMoney(
                                  utils.convertDoubleToInt(discount ?? '0'))
                              .trim()
                      : ("-" +
                          Strings.signe_price +
                          utils
                              .formatMoney(
                                  utils.convertDoubleToInt(discount ?? '0'))
                              .trim()),
                  textAlign: TextAlign.end,
                  style: TextStyle(
                      fontFamily: Strings.font_book,
                      fontSize: Dimens.fontSize16,
                      color: CustomColors.white),
                ),
              ],
            ),
          ),
        ),
        /*Cost Total*/
        Container(
          padding: EdgeInsets.only(top: 10, bottom: 10, left: 30, right: 30),
          color: CustomColors.blueLightLabel,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                Strings.total,
                textAlign: TextAlign.start,
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize23,
                    color: CustomColors.white),
              ),
              Text(
                Strings.signe_price +
                    utils
                        .formatMoney(utils.convertDoubleToInt(total ?? '0'))
                        .trim(),
                textAlign: TextAlign.end,
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize23,
                    color: CustomColors.white),
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
        Container(
          margin: EdgeInsets.only(left: 30, right: 30),
          child: Row(
            children: [
              Expanded(
                  child: btnCustom(
                      context,
                      function,
                      Strings.continue_tour,
                      CustomColors.blueLightButton,
                      CustomColors.white,
                      CustomColors.white,
                      Strings.font_semiBold,
                      Dimens.fontSize17,
                      TextAlign.center,
                      20,
                      false))
            ],
          ),
        ),
        SizedBox(height: 20),
      ],
    ),
  );
}

/*Container values of created order*/
Widget containerValuesCreatedOrder(
    BuildContext context,
    double percent,
    String? discount,
    String? costBasic,
    String coupon,
    int valueCoupon,
    String? total,
    int price,
    String tip,
    Function function,
    Function functionCancel) {
  return Container(
    decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12), topRight: Radius.circular(12)),
        color: CustomColors.blue),
    child: Column(
      children: [
        /*Title*/
        Container(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /*  Text(
                "Total costos",
                textAlign: TextAlign.start,
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.white),
              ),*/
            ],
          ),
        ),
        /*Cost Basic*/
        Container(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                Strings.cost_basic,
                textAlign: TextAlign.start,
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.white),
              ),
              Text(
                Strings.signe_price +
                    utils
                        .formatMoney(utils.convertDoubleToInt(costBasic ?? '0'))
                        .trim(),
                textAlign: TextAlign.end,
                style: TextStyle(
                    fontFamily: Strings.font_book,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.white),
              ),
            ],
          ),
        ),
        /*Discount*/
        Visibility(
          visible:  (discount !='0.0'),
          child: Container(
            padding: EdgeInsets.only(top: 10, bottom: 10, left: 30, right: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  Strings.discount + " " + percent.toStringAsFixed(0) + "%",
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      fontFamily: Strings.font_bold,
                      fontSize: Dimens.fontSize16,
                      color: CustomColors.white),
                ),
                Text(
                  (discount == "0.0")
                      ? Strings.signe_price +
                          utils
                              .formatMoney(
                                  utils.convertDoubleToInt(discount ?? '0'))
                              .trim()
                      : ("-" +
                          Strings.signe_price +
                          utils
                              .formatMoney(
                                  utils.convertDoubleToInt(discount ?? '0'))
                              .trim()),
                  textAlign: TextAlign.end,
                  style: TextStyle(
                      fontFamily: Strings.font_book,
                      fontSize: Dimens.fontSize16,
                      color: CustomColors.white),
                ),
              ],
            ),
          ),
        ),
        /*Machina*/
        Container(
          padding: EdgeInsets.only(top: 10, bottom: 10, left: 30, right: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                Strings.mach_cost,
                textAlign: TextAlign.start,
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.white),
              ),
              Text(
                (price == 0)
                    ? Strings.signe_price +
                        utils
                            .formatMoney(
                                utils.convertDoubleToInt(price.toString()))
                            .trim()
                    : (Strings.signe_price +
                        utils
                            .formatMoney(
                                utils.convertDoubleToInt(price.toString()))
                            .trim()),
                textAlign: TextAlign.end,
                style: TextStyle(
                    fontFamily: Strings.font_book,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.white),
              ),
            ],
          ),
        ),
        /*Cost Coupon*/
        Visibility(
          visible: valueCoupon != 0,
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Cupón #" + coupon,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      fontFamily: Strings.font_bold,
                      fontSize: Dimens.fontSize16,
                      color: CustomColors.white),
                ),
                Text(
                  (valueCoupon == 0)
                      ? Strings.signe_price +
                          utils.formatMoney(valueCoupon).trim()
                      : "-" +
                          Strings.signe_price +
                          utils.formatMoney(valueCoupon).trim(),
                  textAlign: TextAlign.end,
                  style: TextStyle(
                      fontFamily: Strings.font_book,
                      fontSize: Dimens.fontSize16,
                      color: CustomColors.white),
                ),
              ],
            ),
          ),
        ),
        /*Tip*/
        Container(
          padding: EdgeInsets.only(top: 10, bottom: 10, left: 30, right: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                Strings.tip,
                textAlign: TextAlign.start,
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.white),
              ),
              Text(
              Strings.signe_price +
                    utils
                        .formatMoney(
                        utils.convertDoubleToInt(tip))
                        .trim(),
                textAlign: TextAlign.end,
                style: TextStyle(
                    fontFamily: Strings.font_book,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.white),
              ),
            ],
          ),
        ),
        /*Cost Total*/
        Container(
          padding: EdgeInsets.only(top: 10, bottom: 10, left: 30, right: 30),
          color: CustomColors.blueLightLabel,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                Strings.total,
                textAlign: TextAlign.start,
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize23,
                    color: CustomColors.white),
              ),
              Text(
                Strings.signe_price +
                    utils
                        .formatMoney(utils.convertDoubleToInt(total ?? '0'))
                        .trim(),
                textAlign: TextAlign.end,
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize23,
                    color: CustomColors.white),
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
        Container(
          margin: EdgeInsets.only(left: 30, right: 30),
          child: Row(
            children: [
              Expanded(
                  child: btnCustom(
                      context,
                      function,
                      Strings.continue_tour,
                      CustomColors.blueLightButton,
                      CustomColors.white,
                      CustomColors.white,
                      Strings.font_semiBold,
                      Dimens.fontSize17,
                      TextAlign.center,
                      20,
                      false))
            ],
          ),
        ),
        SizedBox(height: 20),
        Container(
          margin: EdgeInsets.only(left: 30, right: 30),
          child: Row(
            children: [
              Expanded(
                  child: btnCustom(
                      context,
                      functionCancel,
                      Strings.cancel,
                      CustomColors.lightRed,
                      CustomColors.white,
                      CustomColors.white,
                      Strings.font_semiBold,
                      Dimens.fontSize17,
                      TextAlign.center,
                      20,
                      false))
            ],
          ),
        ),
        SizedBox(height: 20),
      ],
    ),
  );
}

/*Container values of specific service*/
Widget containerValuesSpecificService(
    BuildContext context,
    double percent,
    String? discount,
    String? costBasic,
    String? total,
    int price,
    Function function) {
  return Container(
    decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12), topRight: Radius.circular(12)),
        color: CustomColors.blue),
    child: Column(
      children: [
        SizedBox(height: 20),
        /*Cost Basic*/
        Container(
          padding: EdgeInsets.only(top: 10, bottom: 10, left: 30, right: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                Strings.cost_basic,
                textAlign: TextAlign.start,
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.white),
              ),
              Text(
                Strings.signe_price +
                    utils
                        .formatMoney(utils.convertDoubleToInt(costBasic ?? '0'))
                        .trim(),
                textAlign: TextAlign.end,
                style: TextStyle(
                    fontFamily: Strings.font_book,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.white),
              ),
            ],
          ),
        ),
        /*Discount*/
        Visibility(
            visible:  (price !=0),
          child: Container(
            padding: EdgeInsets.only(top: 10, bottom: 10, left: 30, right: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  Strings.mach_cost,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      fontFamily: Strings.font_bold,
                      fontSize: Dimens.fontSize16,
                      color: CustomColors.white),
                ),
                Text(
                  (price == 0)
                      ? Strings.signe_price +
                          utils
                              .formatMoney(
                                  utils.convertDoubleToInt(price.toString()))
                              .trim()
                      : (Strings.signe_price +
                          utils
                              .formatMoney(
                                  utils.convertDoubleToInt(price.toString()))
                              .trim()),
                  textAlign: TextAlign.end,
                  style: TextStyle(
                      fontFamily: Strings.font_book,
                      fontSize: Dimens.fontSize16,
                      color: CustomColors.white),
                ),
              ],
            ),
          ),
        ),
        /*Discount*/
        Visibility(
          visible:  (discount !='0'),
          child: Container(
            padding: EdgeInsets.only(top: 10, bottom: 10, left: 30, right: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  Strings.discount + " " + percent.toStringAsFixed(0) + "%",
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      fontFamily: Strings.font_bold,
                      fontSize: Dimens.fontSize16,
                      color: CustomColors.white),
                ),
                Text(
                  Strings.signe_price +
                      utils
                          .formatMoney(utils.convertDoubleToInt(discount ?? '0'))
                          .trim(),
                  textAlign: TextAlign.end,
                  style: TextStyle(
                      fontFamily: Strings.font_book,
                      fontSize: Dimens.fontSize16,
                      color: CustomColors.white),
                ),
              ],
            ),
          ),
        ),
        /*Cost Total*/
        Container(
          padding: EdgeInsets.only(top: 10, bottom: 10, left: 30, right: 30),
          color: CustomColors.blueLightLabel,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                Strings.total,
                textAlign: TextAlign.start,
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize23,
                    color: CustomColors.white),
              ),
              Text(
                Strings.signe_price +
                    utils
                        .formatMoney(utils.convertDoubleToInt(total ?? '0'))
                        .trim(),
                textAlign: TextAlign.end,
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize23,
                    color: CustomColors.white),
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
        Container(
          margin: EdgeInsets.only(left: 30, right: 30),
          child: Row(
            children: [
              Expanded(
                  child: btnCustom(
                      context,
                      function,
                      Strings.continue_tour,
                      CustomColors.blueLightButton,
                      CustomColors.white,
                      CustomColors.white,
                      Strings.font_semiBold,
                      Dimens.fontSize17,
                      TextAlign.center,
                      20,
                      false))
            ],
          ),
        ),
        SizedBox(height: 20),
      ],
    ),
  );
}

/*Item check same/different routine other services*/
Widget itemCheckSameDifferentRoutine(
    BuildContext context, String name, bool state, Function function) {
  return Column(
    children: [
      InkWell(
        onTap: () {
          function();
        },
        child: Container(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image(
                height: 25,
                width: 25,
                fit: BoxFit.cover,
                image: state
                    ? AssetImage('assets/images/ic_check.png')
                    : AssetImage('assets/images/ic_unckeck.png'),
              ),
              SizedBox(width: 5),
              Expanded(
                child: Text(
                  name,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      fontFamily: Strings.font_light,
                      fontSize: Dimens.fontSize16,
                      color: CustomColors.blackText),
                ),
              ),
            ],
          ),
        ),
      ),
      SizedBox(height: 10)
    ],
  );
}

/*Item Specific area*/
Widget itemSpecificActivity(BuildContext context, ItemsActivity? item,
    int? idActivity, Function function, Function functionSelect) {
  return Container(
      decoration: BoxDecoration(
          color: CustomColors.grayLightBackground,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(10),
            bottomRight: Radius.circular(10),
          )),
      child: Stack(
        children: [
          InkWell(
            onTap: () {
              functionSelect(item, idActivity);
            },
            child: Container(
              height: 160,
              width: 154,
              decoration: BoxDecoration(
                  color: CustomColors.grayBackground,
                  border: Border.all(
                      color: CustomColors.grayBackground,
                      width: 1),
                  borderRadius: BorderRadius.all(Radius.circular(5))),
              child: Stack(
                children: [
                  Container(
              decoration: BoxDecoration(
              color: CustomColors.grayBackground,
                  border: Border.all(
                      color: item?.activity?.select ?? false
                          ? CustomColors.blueLightLabel
                          : CustomColors.grayBackground,
                      width: 1),
                  borderRadius: BorderRadius.all(Radius.circular(5))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                      child: FadeInImage.memoryNetwork(
                        fit: BoxFit.fill,
                        placeholder: kTransparentImage,
                        image: item?.activity?.photoUrl ??
                            'assets/images/img_logo_toctoc.png',
                        height: 150,
                        width: 154,
                      ),
                    ),
                  ),
                  Visibility(
                    visible: item?.activity?.select ?? false,
                    child: Container(
                      height: 150,
                      width: 154,
                      decoration: BoxDecoration(
                        color: CustomColors.shadowGray,
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                      ),
                      child: Image(
                          height: 20,
                          width: 40,
                          image:
                              AssetImage('assets/images/ic_white_check.png')),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 130),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /*Btn view more*/
                Align(
                  alignment: Alignment.topCenter,
                  child: InkWell(
                    onTap: () {
                      function(item);
                    },
                    child: Container(
                      padding:
                          EdgeInsets.only(top: 5, bottom: 5, left: 7, right: 2),
                      decoration: BoxDecoration(
                          color: CustomColors.blue,
                          borderRadius: BorderRadius.all(Radius.circular(5))),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            Strings.view_more,
                            textAlign: TextAlign.start,
                            maxLines: 1,
                            style: TextStyle(
                                fontFamily: Strings.font_book,
                                fontSize: Dimens.fontSize14,
                                color: CustomColors.white),
                          ),
                          SizedBox(width: 5),
                          Image(
                            image:
                                AssetImage('assets/images/ic_arrow_next.png'),
                            width: 20,
                            height: 20,
                            fit: BoxFit.cover,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  item?.activity?.name ?? "",
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontFamily: Strings.font_medium,
                      fontSize: Dimens.fontSize16,
                      color: CustomColors.blackText),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  child: Column(
                    children: [
                      Divider(
                        color: CustomColors.gray,
                      ),
                      SizedBox(height: 3),
                      Row(
                        children: [
                          SizedBox(width: 35),
                          Text(
                            "valor",
                            style: TextStyle(
                                fontFamily: Strings.font_medium,
                                fontSize: Dimens.fontSize10,
                                color: CustomColors.blackText),
                          )
                        ],
                      ),
                      Row(
                        children: [
                          SizedBox(width: 20),
                          Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: CustomColors.blue),
                          ),
                          SizedBox(width: 8),
                          Text(
                            "\$ " +
                                utils.formatMoney(item?.activity?.price ?? 0),
                            style: TextStyle(
                                fontFamily: Strings.font_bold,
                                fontSize: Dimens.fontSize16,
                                color: CustomColors.blue),
                          )
                        ],
                      ),
                      /*Tiempo*/
                      SizedBox(height: 3),
                      Row(
                        children: [
                          SizedBox(width: 35),
                          Text(
                            "Tiempo",
                            style: TextStyle(
                                fontFamily: Strings.font_medium,
                                fontSize: Dimens.fontSize10,
                                color: CustomColors.blackText),
                          )
                        ],
                      ),
                      Row(
                        children: [
                          SizedBox(width: 20),
                          Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: CustomColors.blue),
                          ),
                          SizedBox(width: 8),
                          Text(
                            (item?.activity?.hours ?? 0).toString() + " horas",
                            style: TextStyle(
                                fontFamily: Strings.font_medium,
                                fontSize: Dimens.fontSize16,
                                color: CustomColors.black),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ));
}

/*Item areas*/
Widget itemArea(
    BuildContext context,
    Area item,
    int? idArea,
    bool select,
    Function functionLess,
    Function functionMore,
    Function function,
    Function functionSelect) {

  int totalQuantity = item.hours! * item.quantityUpdate;

  return Container(
    child: Stack(
      children: [
        /*Image*/
        InkWell(
          onTap: () {
            functionSelect(item, idArea);
          },
          child: Container(
            height: 145,
            width: 145,
            decoration: BoxDecoration(
                color: CustomColors.grayBackground,
                border: Border.all(
                    color: select
                        ? CustomColors.blueLightLabel
                        : CustomColors.grayBackground,
                    width: 1),
                borderRadius: BorderRadius.all(Radius.circular(5))),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                  child: FadeInImage.memoryNetwork(
                    fit: BoxFit.fill,
                    placeholder: kTransparentImage,
                    image: item.photoUrl ?? 'assets/images/img_logo_toctoc.png',
                    height: 145,
                    width: 145,
                  ),
                ),
                Visibility(
                  visible:select,
                  child: Container(
                    height: 145,
                    width: 145,
                    decoration: BoxDecoration(
                      color: CustomColors.shadowGray,
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                    ),
                    child: Image(
                        height: 20,
                        width: 40,
                        image: AssetImage('assets/images/ic_white_check.png')),
                  ),
                ),
              ],
            ),
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 130),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /*Btn view more*/
              Align(
                alignment: Alignment.topCenter,
                child: InkWell(
                  onTap: () {
                    function(item);
                  },
                  child: Container(
                    padding:
                        EdgeInsets.only(top: 5, bottom: 5, left: 7, right: 2),
                    decoration: BoxDecoration(
                        color: CustomColors.blue,
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          Strings.view_more,
                          textAlign: TextAlign.start,
                          maxLines: 1,
                          style: TextStyle(
                              fontFamily: Strings.font_book,
                              fontSize: Dimens.fontSize14,
                              color: CustomColors.white),
                        ),
                        SizedBox(width: 5),
                        Image(
                          image: AssetImage('assets/images/ic_arrow_next.png'),
                          width: 20,
                          height: 20,
                          fit: BoxFit.cover,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 5),
              Text(
                item.name!,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontFamily: Strings.font_medium,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.blackText),
              ),
             /* Visibility(
                  visible: item.quantityUpdate == 0 ? false : true,
                  child: Padding(
                    padding: EdgeInsets.only(left: 15, right: 15),
                    child: Divider(
                      color: CustomColors.grayBorder,
                    ),
                  )),*/
              /*Count*/
              Padding(
                padding: EdgeInsets.only(left: 15, right: 15),
                child: Divider(
                  color: CustomColors.grayBorder,
                ),
              ),
              Container(
                padding: EdgeInsets.only(left: 25, right: 25),
                child: Row(
                  children: [
                    InkWell(
                        onTap: () {
                          functionLess(item, idArea);
                        },
                        child: Container(
                            child: Image(
                          image: AssetImage('assets/images/ic_less.png'),
                          width: 30,
                          height: 30,
                          fit: BoxFit.cover,
                        ))),
                    Expanded(
                      child: Text(
                        item.quantityUpdate.toString(),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        style: TextStyle(
                            fontFamily: Strings.font_book,
                            fontSize: Dimens.fontSize15,
                            color: CustomColors.blackText),
                      ),
                    ),
                    InkWell(
                        onTap: () {
                          functionMore(item, idArea);
                        },
                        child: Container(
                            child: Image(
                          image: AssetImage('assets/images/ic_more.png'),
                          width: 30,
                          height: 30,
                          fit: BoxFit.cover,
                        ))),
                  ],
                ),
              ),
              SizedBox(height: 5),
              Container(
                  decoration: BoxDecoration(
                      border: Border.all(color: CustomColors.borderBlue),
                      color: CustomColors.blueLight,
                      borderRadius: BorderRadius.all(Radius.circular(5))),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                    child: Text(
                     // item.hours.toString() + " horas",
                     "$totalQuantity horas",  //  item.quantityUpdate.toString()  == "" || item.quantityUpdate.toString()  == "1" ? item.hours.toString() + " hora" :  item.quantityUpdate.toString() +"horas",
                      style: TextStyle(
                          fontFamily: Strings.font_book,
                          fontSize: Dimens.fontSize16,
                          color: CustomColors.blackText),
                    ),
                  ))
            ],
          ),
        ),
      ],
    ),
  );
}

/*Item other areas*/
/*Widget itemOtherArea(BuildContext context, Area item, int? idArea,
    Function function, Function functionSelect) {
  return Container(
    child: Stack(
      children: [
        /*Image*/
        InkWell(
          onTap: () {
            functionSelect(item, idArea);
          },
          child: Container(
            height: 145,
            width: 145,
            decoration: BoxDecoration(
                color: CustomColors.grayBackground,
                borderRadius: BorderRadius.all(Radius.circular(5))),
            child: Stack(
              children: [
                Center(
                  child: Image(
                    image: AssetImage('assets/images/img_logo_toctoc.png'),
                    fit: BoxFit.contain,
                    height: 80,
                    width: 80,
                  ),
                ),
                FadeIn(
                  duration: Duration(milliseconds: 550),
                  delay: Duration(milliseconds: 300),
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                    child: FadeInImage.assetNetwork(
                      fit: BoxFit.cover,
                      placeholder: '',
                      image: item.photoUrl!,
                      height: 145,
                      width: 145,
                    ),
                  ),
                ),
                Visibility(
                  visible: item.select!,
                  child: Container(
                    height: 145,
                    width: 145,
                    decoration: BoxDecoration(
                      color: CustomColors.shadowGray,
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 180),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /*Btn view more*/
              Align(
                alignment: Alignment.topCenter,
                child: InkWell(
                  onTap: () {
                    function(item);
                  },
                  child: Container(
                    padding:
                        EdgeInsets.only(top: 5, bottom: 5, left: 5, right: 5),
                    decoration: BoxDecoration(
                        color: CustomColors.blue,
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          Strings.view_more,
                          textAlign: TextAlign.start,
                          maxLines: 1,
                          style: TextStyle(
                              fontFamily: Strings.font_book,
                              fontSize: Dimens.fontSize14,
                              color: CustomColors.white),
                        ),
                        SizedBox(width: 5),
                        Image(
                          image: AssetImage('assets/images/ic_arrow_next.png'),
                          width: 20,
                          height: 20,
                          fit: BoxFit.cover,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 5),
              Text(
                item.name!,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontFamily: Strings.font_medium,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.blackText),
              ),
            ],
          ),
        )
      ],
    ),
  );
}*/

/*TextField*/
Widget textFieldBooking(BuildContext context, Widget textField) {
  return Container(
    width: MediaQuery.of(context).size.width,
    decoration: BoxDecoration(
      color: CustomColors.grayBackground,
      borderRadius: BorderRadius.all(Radius.circular(5)),
    ),
    child: Column(
      children: [
        Row(
          children: [
            Expanded(child: textField),
          ],
        ),
      ],
    ),
  );
}

/*Item information detail area*/
Widget itemInformationDetailArea(BuildContext context, AreaSections? area) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        width: MediaQuery.of(context).size.width,
        color: CustomColors.lightBackgroundBlue,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 25),
          child: Text(
            area?.name ?? "",
            style: TextStyle(
                fontFamily: Strings.font_semiBold,
                fontSize: Dimens.fontSize19,
                color: CustomColors.black),
          ),
        ),
      ),
      Container(
        margin: EdgeInsets.only(bottom: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 0, right: 0, top: 0),
              child: AnimationLimiter(
                child: ListView.builder(
                  padding: EdgeInsets.all(0.0),
                  shrinkWrap: true,
                  itemCount: area?.areaSectionDescription?.length ?? 0,
                  scrollDirection: Axis.vertical,
                  itemBuilder: (BuildContext context, int index) {
                    return AnimationConfiguration.staggeredList(
                      position: index,
                      delay: Duration(milliseconds: 250),
                      duration: Duration(milliseconds: 700),
                      child: SlideAnimation(
                        verticalOffset: 50.0,
                        curve: Curves.decelerate,
                        child: FadeInAnimation(
                          child: areaSection(
                              context, area!.areaSectionDescription![index]),
                        ),
                      ),
                    );
                  },
                ),
              ),
            )
          ],
        ),
      ),
    ],
  );
}

/*AreaSection*/
areaSection(BuildContext context, AreaSectionDescription areaSections) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 25),
    child: Row(
      children: [
        Container(
          width: 9,
          height: 9,
          decoration:
              BoxDecoration(shape: BoxShape.circle, color: CustomColors.blue),
        ),
        SizedBox(width: 8),
        Container(
          width: MediaQuery.of(context).size.width * 0.8,
          child: Text(
            areaSections.item?.text ?? "",
            maxLines: 3,
            style: TextStyle(
                fontFamily: Strings.font_medium,
                fontSize: Dimens.fontSize16,
                color: CustomColors.black),
          ),
        )
      ],
    ),
  );
}

/*Item area summary service*/
Widget itemMachineSummaryService(
    BuildContext context, DataMachinesInfoVO item, Function function) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 15),
    child: Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(5)),
          border:
              Border.all(color: CustomColors.gray.withOpacity(.3), width: 1)),
      child: Column(
        children: [
          SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                height: 60,
                width: 60,
                margin: EdgeInsets.only(top: 5, right: 5),
                padding:
                    EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 10),
                child: Stack(
                  children: [
                    Center(
                      child: Image(
                        image: AssetImage('assets/images/img_logo_toctoc.png'),
                        fit: BoxFit.contain,
                        height: 60,
                        width: 60,
                      ),
                    ),
                    FadeIn(
                      duration: Duration(milliseconds: 550),
                      delay: Duration(milliseconds: 300),
                      child: ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                        child: FadeInImage.assetNetwork(
                          fit: BoxFit.cover,
                          placeholder: '',
                          image: item.photoUrl ?? "",
                          height: 60,
                          width: 60,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name!,
                      textAlign: TextAlign.start,
                      style: TextStyle(
                          fontFamily: Strings.font_book,
                          fontSize: Dimens.fontSize17,
                          color: CustomColors.blackText),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () {
                    function();
                  },
                  child: Container(
                    child: Image(
                      height: 30,
                      width: 30,
                      fit: BoxFit.fill,
                      image: AssetImage('assets/images/ic_close_red.png'),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 15)
            ],
          )
        ],
      ),
    ),
  );
}

/*Item activity summary service*/
Widget itemActivitySummaryService(BuildContext context, Activity? item) {
  return Container(
    child: Column(
      children: [
        SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                  color: CustomColors.grayBackground),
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
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                      child: FadeInImage.assetNetwork(
                        fit: BoxFit.cover,
                        placeholder: '',
                        image:
                         item?.photoUrl??"",
                        height: 60,
                        width: 60,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item?.name ?? "",
                    textAlign: TextAlign.start,
                    style: TextStyle(
                        fontFamily: Strings.font_book,
                        fontSize: Dimens.fontSize17,
                        color: CustomColors.blackText),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Divider(
          color: CustomColors.grayBorder,
          height: 1,
        )
      ],
    ),
  );
}

/*Item area summary service*/
Widget itemAreaSummaryService(BuildContext context, PropertyServiceArea item) {
  return Container(
    child: Column(
      children: [
        SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                  color: CustomColors.grayBackground),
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
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                      child: FadeInImage.assetNetwork(
                        fit: BoxFit.cover,
                        placeholder: '',
                        image: item.area!.photoUrl!,
                        height: 60,
                        width: 60,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.area!.name!,
                    textAlign: TextAlign.start,
                    style: TextStyle(
                        fontFamily: Strings.font_book,
                        fontSize: Dimens.fontSize17,
                        color: CustomColors.blackText),
                  ),
                  Visibility(
                    visible: item.area!.quantityUpdate == 0 ? false : true,
                    child: Container(
                      padding:
                          EdgeInsets.only(top: 3, bottom: 3, left: 8, right: 8),
                      margin: EdgeInsets.only(top: 5),
                      decoration: BoxDecoration(
                          color: CustomColors.blueLightLabel.withOpacity(.2),
                          borderRadius: BorderRadius.all(Radius.circular(5))),
                      child: Text(
                        item.area!.quantityUpdate.toString(),
                        textAlign: TextAlign.start,
                        style: TextStyle(
                            fontFamily: Strings.font_book,
                            fontSize: Dimens.fontSize15,
                            color: CustomColors.blackText),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Divider(
          color: CustomColors.grayBorder,
          height: 1,
        )
      ],
    ),
  );
}
