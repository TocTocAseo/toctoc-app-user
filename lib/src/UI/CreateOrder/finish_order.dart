import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_service_date_different_hour.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_my_address.dart';
import 'package:toc_toc/src/Providers/provider_professionals.dart';
import 'package:toc_toc/src/Services/services_create_order.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/widgets_bookings.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:transparent_image/transparent_image.dart';
import 'package:toc_toc/src/Utils/validators.dart';

class FinishOrderPage extends StatefulWidget {
  FinishOrderPageState createState() => FinishOrderPageState();
}

class FinishOrderPageState extends State<FinishOrderPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderProfessionals providerProfessionals;
  late ProviderBookings providerBookings;
  late ProviderMyAddress providerMyAddress;
  final servicesCreateOrder = ServicesCreateOrder();

  @override
  void initState() {
    providerProfessionals =
        Provider.of<ProviderProfessionals>(this.context, listen: false);
    providerBookings =
        Provider.of<ProviderBookings>(this.context, listen: false);
    providerMyAddress =
        Provider.of<ProviderMyAddress>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {});
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    providerProfessionals = Provider.of<ProviderProfessionals>(this.context);
    providerBookings = Provider.of<ProviderBookings>(this.context);
    providerMyAddress = Provider.of<ProviderMyAddress>(this.context);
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
          /*Body*/
          Container(
            margin: EdgeInsets.only(top: 60),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /*Form professional*/
                  Padding(
                    padding: const EdgeInsets.all(25),
                    child: Container(
                      decoration: BoxDecoration(
                          color: CustomColors.backgroundBlue.withOpacity(0.80),
                          border:
                              Border.all(color: CustomColors.blue, width: 1),
                          borderRadius: BorderRadius.all(Radius.circular(5))),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 30, horizontal: 8),
                        child: Row(
                          children: [
                            /*Image*/
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Container(
                                child: ClipRRect(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(100)),
                                  child: FadeInImage.memoryNetwork(
                                    fit: BoxFit.fill,
                                    placeholder: kTransparentImage,
                                    image: providerProfessionals
                                            .professionalSelect?.photoUrl ??
                                        'assets/images/img_logo_toctoc.png',
                                    height: 70,
                                    width: 70,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            /*Information*/
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                      providerProfessionals
                                              .professionalSelect?.fullname ??
                                          "",
                                      style: TextStyle(
                                          fontFamily: Strings.font_semiBold,
                                          fontSize: Dimens.fontSize19,
                                          color: CustomColors.black)),
                                  SizedBox(height: 5),
                                  Text(
                                    "Profesional de limpieza",
                                    style: TextStyle(
                                        fontFamily: Strings.font_book,
                                        fontSize: Dimens.fontSize14,
                                        color: CustomColors.black),
                                  )
                                ]),
                            SizedBox(width: 30),
                            /*Redirect button*/
                            Column(
                              children: [
                                InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: Image(
                                    fit: BoxFit.cover,
                                    image: AssetImage(
                                        'assets/images/ic_go_blue.png'),
                                    height: 30,
                                    width: 30,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  //User Info
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Text(Strings.reference + '001',
                        style: TextStyle(
                            fontFamily: Strings.font_semiBold,
                            fontSize: Dimens.fontSize20,
                            color: CustomColors.blue)),
                  ),
                  SizedBox(height: 5),
                  Divider(
                    color: CustomColors.grayBorder,
                    height: 1,
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(Strings.date_hour_service,
                            style: TextStyle(
                                fontFamily: Strings.font_semiBold,
                                fontSize: Dimens.fontSize16,
                                color: CustomColors.black)),
                        Container(
                          margin: EdgeInsets.only(bottom: 5),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 0, right: 0, top: 5),
                                child: AnimationLimiter(
                                  child: ListView.builder(
                                    padding: EdgeInsets.all(0.0),
                                    shrinkWrap: true,
                                    itemCount: providerBookings
                                            .daysServiceDifferentHour.length ??
                                        0,
                                    scrollDirection: Axis.vertical,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return AnimationConfiguration
                                          .staggeredList(
                                        position: index,
                                        delay: Duration(milliseconds: 250),
                                        duration: Duration(milliseconds: 700),
                                        child: SlideAnimation(
                                          verticalOffset: 50.0,
                                          curve: Curves.decelerate,
                                          child: FadeInAnimation(
                                            child: listDays(
                                                context,
                                                providerBookings
                                                        .daysServiceDifferentHour[
                                                    index]),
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
                        Text("Duración del servicio",
                            style: TextStyle(
                                fontFamily: Strings.font_semiBold,
                                fontSize: Dimens.fontSize16,
                                color: CustomColors.black)),
                        Text(
                            providerBookings
                                    .typesServiceSelect?.serviceType?.name ??
                                '',
                            style: TextStyle(
                                fontFamily: Strings.font_book,
                                fontSize: Dimens.fontSize14,
                                color: CustomColors.black)),
                        SizedBox(height: 5),
                        Divider(
                          color: CustomColors.grayBorder,
                          height: 1,
                        ),
                        SizedBox(height: 10),
                        Text("Dirección del servicio",
                            style: TextStyle(
                                fontFamily: Strings.font_semiBold,
                                fontSize: Dimens.fontSize16,
                                color: CustomColors.black)),
                        SizedBox(height: 5),
                        Text(
                            providerMyAddress.addressSelect!.typeStreet! +
                                ' ' +
                                providerMyAddress.addressSelect!.street! +
                                ' # ' +
                                providerMyAddress.addressSelect!.streetNumber! +
                                '-' +
                                providerMyAddress.addressSelect!.interior!,
                            style: TextStyle(
                                fontFamily: Strings.font_book,
                                fontSize: Dimens.fontSize14,
                                color: CustomColors.black)),
                        Text(
                            providerMyAddress.addressSelect!.typeHouse!,
                            style: TextStyle(
                                fontFamily: Strings.font_book,
                                fontSize: Dimens.fontSize14,
                                color: CustomColors.black)),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Text("Indicaciones:",
                                style: TextStyle(
                                    fontFamily: Strings.font_bold,
                                    fontSize: Dimens.fontSize14,
                                    color: CustomColors.black)),
                            SizedBox(width: 5),
                            Container(
                              width: MediaQuery.of(context).size.width*0.3,
                              child: Text(
                                  providerMyAddress.addressSelect!.indication!,
                                  style: TextStyle(
                                      fontFamily: Strings.font_book,
                                      fontSize: Dimens.fontSize14,
                                      color: CustomColors.black)
                              ),
                            )
                          ],
                        ),
                        SizedBox(height: 5),
                        Divider(
                          color: CustomColors.grayBorder,
                          height: 1,
                        ),
                        SizedBox(height: 10),
                        selectedMachine(),
                        SizedBox(height: 5),
                        Divider(
                          color: CustomColors.grayBorder,
                          height: 1,
                        ),
                        SizedBox(height: 10),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          /*App Bar*/
          appBarWithoutMenu(context, "Finalizar mi compra")
        ],
      ),
    ));
  }
  selectedMachine(){
    if (providerBookings.addMachine) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Container(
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
                              image: providerBookings.machines![0].photoUrl ?? "",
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
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "Máquina",
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              fontFamily: Strings.font_semiBold,
                              fontSize: Dimens.fontSize17,
                              color: CustomColors.blackText),
                        ),
                        Text(
                          providerBookings.machines![0].name!,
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
              )
            ],
          ),
        ),
      );
    }else{return Container();}
  }
  listDays(BuildContext context, DataServiceDateDifferentHour day) {
    var date = validators.formatDate(day.date, 'dd \'de\' MMMM', 'es_CO');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 9,
              height: 9,
              decoration:
              BoxDecoration(shape: BoxShape.circle, color: CustomColors.blue),
            ),
            SizedBox(width: 10),
            Text(date + " " + (day.hour ?? ""),
                style: TextStyle(
                    fontFamily: Strings.font_book,
                    fontSize: Dimens.fontSize14,
                    color: CustomColors.black)),
          ],
        ),
        SizedBox(height: 5)
      ],
    );
  }
}
