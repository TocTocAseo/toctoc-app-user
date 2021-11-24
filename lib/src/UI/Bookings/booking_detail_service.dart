import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_areas_service_VO.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/UI/Widgets/snack_bar_internet.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';

class BookingDetailSpecificService extends StatefulWidget {
  @override
  _BookingDetailSpecificServiceState createState() =>
      _BookingDetailSpecificServiceState();
}

class _BookingDetailSpecificServiceState
    extends State<BookingDetailSpecificService> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderBookings providerBookings;
  @override
  void initState() {
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      providerBookings =
          Provider.of<ProviderBookings>(this.context, listen: false);
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    providerBookings = Provider.of<ProviderBookings>(this.context);
    return Scaffold(
      key: _scaffoldKey,
      body: Builder(
        builder: (context) {
          return _body(context);
        },
      ),
      backgroundColor: CustomColors.blue,
    );
  }

  Widget _body(BuildContext context) {
    return SafeArea(
      child: Container(
        width: MediaQuery.of(context).size.width,
        child: Stack(children: [
          /*background*/
          Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            color: CustomColors.white,
          ),
          /*Body form*/
          Container(
            child: Stack(
              children: [
                _header(),
                SingleChildScrollView(
                    child: Container(
                        margin: EdgeInsets.only(
                            top: MediaQuery.of(context).size.height * 0.32),
                        child: _bodyInfo())),
              ],
            ),
          ),
          /*Bar Internet*/
          Align(
            alignment: Alignment.bottomCenter,
            child: SnackBarInternet(),
          ),
          /*Back*/
          Align(
            alignment: Alignment.topLeft,
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                margin: EdgeInsets.only(left: 5, top: 10),
                child: FadeIn(
                    duration: Duration(milliseconds: 600),
                    delay: Duration(milliseconds: 150),
                    child: Image(
                      height: 40,
                      width: 40,
                      color: CustomColors.white,
                      fit: BoxFit.cover,
                      image: AssetImage('assets/images/ic_back.png'),
                    )),
              ),
            ),
          )
        ]),
      ),
    );
  }

  _header() {
    return Container(
      height: MediaQuery.of(context).size.height * 0.35,
      width: MediaQuery.of(context).size.height,
      decoration: BoxDecoration(color: CustomColors.grayBorder),
      child: Stack(
        children: [
          Center(
            child: Image(
              image: AssetImage('assets/images/img_logo_toctoc.png'),
              fit: BoxFit.contain,
              height: 100,
              width: 100,
            ),
          ),
          FadeIn(
            duration: Duration(milliseconds: 700),
            delay: Duration(milliseconds: 400),
            child: Container(
              child: FadeInImage.assetNetwork(
                  fit: BoxFit.fill,
                  placeholder: "",
                  image: providerBookings.areaSelect?.photoUrl ?? '',
                  height: MediaQuery.of(context).size.height * 0.35,
                  width: MediaQuery.of(context).size.height),
            ),
          )
        ],
      ),
    );
  }

  _bodyInfo() {
    return Container(
      padding: EdgeInsets.only(top: 25, bottom: 25),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(22), topRight: Radius.circular(22)),
          color: CustomColors.white),
      child: Expanded(
        child: Column(
          children: [
            /*Name service*/
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  FadeInImage.assetNetwork(
                      width: 30,
                      height: 30,
                      placeholder: "assets/images/ic_limpieza.png",
                      image: providerBookings.areaSelect?.icon ??
                          "assets/images/ic_limpieza.png"),
                  SizedBox(width: 12),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        providerBookings.areaSelect?.name ?? "",
                        textAlign: TextAlign.start,
                        maxLines: 2,
                        style: TextStyle(
                            fontFamily: Strings.font_semiBold,
                            fontSize: Dimens.fontSize23,
                            color: CustomColors.blue),
                      ),
                      Text(
                        Strings.additional_service,
                        textAlign: TextAlign.start,
                        maxLines: 2,
                        style: TextStyle(
                            fontFamily: Strings.font_semiBold,
                            fontSize: Dimens.fontSize13,
                            color: CustomColors.grayText),
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.all(8),
              child: Container(
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                decoration: BoxDecoration(
                    color: CustomColors.grayLightBackground,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: CustomColors.grayText)),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: Image(
                            height: 25,
                            width: 25,
                            color: CustomColors.blue,
                            fit: BoxFit.cover,
                            image: AssetImage('assets/images/ic_price.png'),
                          ),
                        ),
                        SizedBox(width: 5),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "valor",
                              style: TextStyle(
                                  fontFamily: Strings.font_bold,
                                  fontSize: Dimens.fontSize10,
                                  color: CustomColors.black),
                            ),
                            Text(
                              "\$ " +
                                  utils.formatMoney(
                                      providerBookings.areaSelect?.value ?? 0),
                              style: TextStyle(
                                  fontFamily: Strings.font_bold,
                                  fontSize: Dimens.fontSize19,
                                  color: CustomColors.black),
                            ),
                          ],
                        )
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: Image(
                            height: 25,
                            width: 25,
                            color: CustomColors.blue,
                            fit: BoxFit.cover,
                            image: AssetImage('assets/images/ic_time.png'),
                          ),
                        ),
                        SizedBox(width: 5),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "time",
                              style: TextStyle(
                                  fontFamily: Strings.font_bold,
                                  fontSize: Dimens.fontSize10,
                                  color: CustomColors.black),
                            ),
                            Text(
                              (providerBookings.areaSelect?.hours ?? 0)
                                      .toString() +
                                  " horas",
                              style: TextStyle(
                                  fontFamily: Strings.font_bold,
                                  fontSize: Dimens.fontSize19,
                                  color: CustomColors.black),
                            ),
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.all(8),
              child: Container(
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                decoration: BoxDecoration(
                  color: CustomColors.grayLightBackground,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  Strings.description,
                  style: TextStyle(
                      fontFamily: Strings.font_semiBold,
                      fontSize: Dimens.fontSize19,
                      color: CustomColors.black),
                ),
              ),
            ),
            Padding(
                padding: EdgeInsets.all(8),
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                  child: Text(
                    providerBookings.areaSelect?.description ?? "",
                    style: TextStyle(
                        fontFamily: Strings.font_medium,
                        fontSize: Dimens.fontSize16,
                        color: CustomColors.black),
                  ),
                )),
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
                      itemCount: providerBookings.areaSelect?.areaSections?[0]
                              .areaSectionDescription?.length ??
                          0,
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
                                    child: areaSectionDescription(
                                        context,
                                        providerBookings
                                            .areaSelect!
                                            .areaSections![0]
                                            .areaSectionDescription![index]))));
                      },
                    )),
                  )
                ],
              ),
            ),
            SizedBox(height: 10),
            Divider(
              color: CustomColors.grayText.withOpacity(0.14),
              height: 3,
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 25,
                ),
                Text(
                  "* " + providerBookings.areaSelect!.aditionalText!,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      fontFamily: Strings.font_medium,
                      fontSize: Dimens.fontSize16,
                      color: CustomColors.aquamarine),
                ),
              ],
            ),
            SizedBox(height: 15),
            btnCustom(context, () {
              functions.openBookingHomeCustomServiceSpecific(context);
            },
                Strings.add,
                CustomColors.blueDark,
                CustomColors.blueDark,
                CustomColors.white,
                Strings.font_semiBold,
                Dimens.fontSize19,
                TextAlign.center,
                80,
                false)
          ],
        ),
      ),
    );
  }
}

areaSectionDescription(
    BuildContext context, AreaSectionDescription areaSectionDescription) {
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
            areaSectionDescription.item?.text ?? "",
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
