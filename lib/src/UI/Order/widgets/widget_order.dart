import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_history_order.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';

Widget itemOldOrder (BuildContext context, ItemsHistoryOrder? item){
  var total = (item?.tip??0) + (item?.total??0) -(item?.discount??0) -(item?.couponValue??0);
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    child: Container(
      height: 170,
      decoration: BoxDecoration(
          color: CustomColors.white,
          border: Border.all(
              color: CustomColors.grayBorder),
          borderRadius: BorderRadius.all(Radius.circular(10))),
      child:Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height:10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Profesional "+ (item?.professional?.fullname??""),
                style: TextStyle(
                    fontFamily: Strings.font_semiBold,
                    fontSize: Dimens.fontSize19,
                    color: CustomColors.blue
                ),),
                SizedBox(width: 20),
                Text("Reserva "+(item?.id??001).toString(),
                  style: TextStyle(
                      fontFamily: Strings.font_semiBold,
                      fontSize: Dimens.fontSize17,
                      color: CustomColors.blackText
                  ),),
              ],
            ),
          SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text("Estado: ",
                  style: TextStyle(
                      fontFamily: Strings.font_semiBold,
                      fontSize: Dimens.fontSize15,
                      color: CustomColors.blackText
                  ),),
                SizedBox(width: 5),
                Text((item?.orderStatus?.name??""),
                  style: TextStyle(
                      fontFamily: Strings.font_book,
                      fontSize: Dimens.fontSize15,
                      color: CustomColors.blackText
                  ),),
              ],
            ),
            SizedBox(height: 2),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text("Dirección: ",
                  style: TextStyle(
                      fontFamily: Strings.font_semiBold,
                      fontSize: Dimens.fontSize15,
                      color: CustomColors.blackText
                  ),),
                SizedBox(width: 5),
                Text((item?.address?.typeStreet??"")+" "+ (item?.address?.street??"")+" # "+(item?.address?.streetNumber??""),
                  style: TextStyle(
                      fontFamily: Strings.font_book,
                      fontSize: Dimens.fontSize15,
                      color: CustomColors.blackText
                  ),),
              ],
            ),
            SizedBox(height: 10),
            Divider(
              color: CustomColors.gray,
              height: 1,
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text("Total: ",
                  style: TextStyle(
                      fontFamily: Strings.font_semiBold,
                      fontSize: Dimens.fontSize15,
                      color: CustomColors.blackText
                  ),),
                SizedBox(width: 5),
                Text("\$ " + utils
                    .formatMoney(total).toString(),
                  style: TextStyle(
                      fontFamily: Strings.font_book,
                      fontSize: Dimens.fontSize15,
                      color: CustomColors.blackText
                  ),),
              ],
            ),
            SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                  btnCustomDetail(context, (){}, "Ver detalle",
                      CustomColors.blueLight, CustomColors.blue, CustomColors.blue, Strings.font_medium, Dimens.fontSize17, TextAlign.center, 23, false)
              ],
            )
          ],
        ),
      ),
    ),
  );
}