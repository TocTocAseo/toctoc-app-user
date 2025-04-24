import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:intl/intl.dart';
import 'package:toc_toc/src/Models/data_history_order.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';
import 'package:toc_toc/src/Utils/validators.dart';

Widget itemOldOrder(
    BuildContext context, ItemsHistoryOrder? item, Function function) {
  var total = (item?.tip ?? 0) +
      (item?.total ?? 0) -
      (item?.discount ?? 0) -
      (item?.couponValue ?? 0);
  return InkWell(
    onTap: () {},
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Container(
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: CustomColors.gray,
                spreadRadius: 0.5,
                blurRadius: 10,
                offset: Offset(0, 0.5), // changes position of shadow
              ),
            ],
            color: CustomColors.white,
            border: Border.all(color: CustomColors.grayBorder),
            borderRadius: BorderRadius.all(Radius.circular(10))),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Container(
                width: MediaQuery.of(context).size.width*0.3,
                child: Text(
                  "Reserva " + (item?.id ?? 001).toString(),
                  style: TextStyle(
                      fontFamily: Strings.font_semiBold,
                      fontSize: Dimens.fontSize17,
                      color: CustomColors.blackText),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Estado: ",
                    style: TextStyle(
                        fontFamily: Strings.font_semiBold,
                        fontSize: Dimens.fontSize15,
                        color: CustomColors.blackText),
                  ),
                  SizedBox(width: 5),
                  Text(
                    (item?.orderStatus?.name ?? ""),
                    style: TextStyle(
                        fontFamily: Strings.font_book,
                        fontSize: Dimens.fontSize15,
                        color: CustomColors.blackText),
                  ),
                ],
              ),
              SizedBox(height: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Dirección: ",
                    style: TextStyle(
                        fontFamily: Strings.font_semiBold,
                        fontSize: Dimens.fontSize15,
                        color: CustomColors.blackText),
                  ),
                  SizedBox(width: 5),
                  Text(
                    (item?.address?.typeStreet ?? "") +
                        " " +
                        (item?.address?.street ?? "") +
                        " # " +
                        (item?.address?.streetNumber ?? ""),
                    style: TextStyle(
                        fontFamily: Strings.font_book,
                        fontSize: Dimens.fontSize15,
                        color: CustomColors.blackText),
                  ),
                ],
              ),
              SizedBox(height: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Estado de pago: ",
                    style: TextStyle(
                        fontFamily: Strings.font_semiBold,
                        fontSize: Dimens.fontSize15,
                        color: CustomColors.blackText),
                  ),
                  SizedBox(width: 5),
                  Text(
                   getStatusPayment(item?.paymentStatus??""),
                    style: TextStyle(
                        fontFamily: Strings.font_book,
                        fontSize: Dimens.fontSize15,
                        color: CustomColors.blackText),
                  ),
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
                  Text(
                    "Total: ",
                    style: TextStyle(
                        fontFamily: Strings.font_semiBold,
                        fontSize: Dimens.fontSize15,
                        color: CustomColors.blackText),
                  ),
                  SizedBox(width: 5),
                  Text(
                    "\$ " + utils.formatMoney(total).toString(),
                    style: TextStyle(
                        fontFamily: Strings.font_book,
                        fontSize: Dimens.fontSize15,
                        color: CustomColors.blackText),
                  ),
                ],
              ),
              SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  btnCustomDetail(context, () {
                    function(item);
                  },
                      "Ver detalle",
                      CustomColors.blueLight,
                      CustomColors.blue,
                      CustomColors.blue,
                      Strings.font_medium,
                      Dimens.fontSize17,
                      TextAlign.center,
                      23,
                      false)
                ],
              )
            ],
          ),
        ),
      ),
    ),
  );
}

Widget itemOldSubOrder(
    BuildContext context, Suborder? item, Function function) {
  return InkWell(
    onTap: () {},
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Container(
        height: 180,
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: CustomColors.gray,
                spreadRadius: 0.5,
                blurRadius: 10,
                offset: Offset(0, 0.5), // changes position of shadow
              ),
            ],
            color: CustomColors.white,
            border: Border.all(color: CustomColors.grayBorder),
            borderRadius: BorderRadius.all(Radius.circular(10))),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
              validators.formatDate(DateFormat("yyyy-MM-dd").parse(item?.date??""), 'dd \'de\' MMMM \'del\' yyyy', 'es_CO'),
                    style: TextStyle(
                        fontFamily: Strings.font_semiBold,
                        fontSize: Dimens.fontSize17,
                        color: CustomColors.blue),
                  ),
                  Text(
                    "Reserva " + (item?.id ?? 001).toString(),
                    style: TextStyle(
                        fontFamily: Strings.font_semiBold,
                        fontSize: Dimens.fontSize17,
                        color: CustomColors.blackText),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Horario: ",
                    style: TextStyle(
                        fontFamily: Strings.font_semiBold,
                        fontSize: Dimens.fontSize15,
                        color: CustomColors.blackText),
                  ),
                  SizedBox(width: 5),
                  Text(
                    (item?.startHour ?? "")+ ":00" +
                        " - " +
                        (item?.endHour ?? "")+ ":00",
                    style: TextStyle(
                        fontFamily: Strings.font_book,
                        fontSize: Dimens.fontSize15,
                        color: CustomColors.blackText),
                  ),
                ],
              ),
              SizedBox(height: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width*0.4,
                    child: Text(
                      "Calificacion del profesional: ",
                      maxLines: 2,
                      style: TextStyle(
                          fontFamily: Strings.font_semiBold,
                          fontSize: Dimens.fontSize15,
                          color: CustomColors.blackText),
                    ),
                  ),
                  SizedBox(width: 5),
                  RatingBar.builder(
                    itemSize: 22,
                    initialRating: double.parse(item?.rateProfessional ?? "1"),
                    minRating: 1,
                    direction: Axis.horizontal,
                    ignoreGestures: true,
                    itemCount: 5,
                    itemBuilder: (context, _) => Icon(
                      Icons.star,
                      color: CustomColors.yellow,
                    ),
                    onRatingUpdate: (rating) {
                      print(rating);
                    },
                  )
                ],
              ),
              SizedBox(height: 10),
              Divider(
                color: CustomColors.gray,
                height: 1,
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  btnCustomDetail(context, () {
                    function(item);
                  },
                      "Ver detalle",
                      CustomColors.blueLight,
                      CustomColors.blue,
                      CustomColors.blue,
                      Strings.font_medium,
                      Dimens.fontSize17,
                      TextAlign.center,
                      23,
                      false)
                ],
              )
            ],
          ),
        ),
      ),
    ),
  );
}

String getStatusPayment(String status){
  switch(status){
    case Strings.paid:
      return Strings.paidText;
    case Strings.pending:
      return Strings.pendingText;
    case Strings.rejected:
      return Strings.rejectedText;
    default:
      return "";
  }
}

