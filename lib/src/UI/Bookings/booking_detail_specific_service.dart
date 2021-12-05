import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/UI/Widgets/snack_bar_internet.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';

class BookingMachineDetailPage extends StatefulWidget {
  @override
  BookingMachineDetailPageState createState() =>
      BookingMachineDetailPageState();
}

class BookingMachineDetailPageState
    extends State<BookingMachineDetailPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderBookings provider;
  late ProviderHome providerHome;
  @override
  void initState() {
    provider = Provider.of<ProviderBookings>(this.context, listen: false);
    providerHome = Provider.of<ProviderHome>(this.context, listen: false);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    provider = Provider.of<ProviderBookings>(this.context);
    providerHome = Provider.of<ProviderHome>(this.context);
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
        child: Stack(
          children: [
            /*Background*/
            Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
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
                        color: CustomColors.blueDark,
                        fit: BoxFit.cover,
                        image: AssetImage('assets/images/ic_back.png'),
                      )),
                ),
              ),
            )
          ],
        ),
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
                  fit: BoxFit.cover,
                  placeholder: "",
                  image: provider.machines?[0].photoUrl ?? '',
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
      child: Column(
        children: [
          /*Name Service*/
          Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  Image(
                    image: AssetImage('assets/images/ic_limpieza.png'),
                  ),
                  SizedBox(width: 12),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        provider.machines?[0].name ?? '',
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
                  ),
                ],
              )),
          SizedBox(height: 10),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Container(
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 5),
              color: CustomColors.grayLightBackground,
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
            padding: EdgeInsets.all(8.0),
            child: Container(
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 5),
              child: Text(
                provider.machines?[0].description??"",
                style: TextStyle(
                    fontFamily: Strings.font_medium,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.black),
              ),
            ),
          ),
          Divider(),
          Container(
            alignment: Alignment.topCenter,
            child: Text(
              Strings.value_machine + utils.formatMoney(provider.machines?[0].price??0).toString(),
              style: TextStyle(
                  fontFamily: Strings.font_medium,
                  fontSize: Dimens.fontSize16,
                  color: CustomColors.aquamarine
              ),
            ),
          ),
          SizedBox(height: 15),
          btnCustom(
              context,
              (){
                provider.addMachine = true;
                if(providerHome.serviceSelect?.type == "gang"){
                  functions.openBookingHomeCustomGangService(context);
                }else{functions.openBookingHomeCustomServiceConfirmation(context);}
              },
              Strings.add,
              CustomColors.blueDark,
              CustomColors.blueDark,
              CustomColors.white,
              Strings.font_semiBold,
              Dimens.fontSize19,
              TextAlign.center,
              90,
              false)
        ],
      ),
    );
  }
}
