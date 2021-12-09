import 'package:flutter/material.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';

Widget itemNotifications (BuildContext context){
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    child: Container(
      child:Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Column(
          children: [
            Text("Date",
            style: TextStyle(
                fontFamily: Strings.font_semiBold,
                fontSize: Dimens.fontSize14,
                color: CustomColors.blue
            ),)
          ],
        ),
      ),
    ),
  );
}