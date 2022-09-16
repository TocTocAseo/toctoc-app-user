import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_dates_create_order.dart';
import 'package:toc_toc/src/Models/data_service_date_different_hour.dart';
import 'package:toc_toc/src/Models/data_validate_coupon.dart';
import 'package:toc_toc/src/Models/first_time/first_time.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_create_order.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/Providers/provider_my_address.dart';
import 'package:toc_toc/src/Providers/provider_professionals.dart';
import 'package:toc_toc/src/Services/services_bookings.dart';
import 'package:toc_toc/src/Services/services_create_order.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/widgets_bookings.dart';
import 'package:toc_toc/src/UI/Widgets/Dialog_cancel_order.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_first_time.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:transparent_image/transparent_image.dart';
import 'package:toc_toc/src/Utils/validators.dart';
import 'package:toc_toc/src/Utils/utils.dart';

class FinishOrderPage extends StatefulWidget {
  FinishOrderPageState createState() => FinishOrderPageState();
}

class FinishOrderPageState extends State<FinishOrderPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderProfessionals providerProfessionals;
  late ProviderBookings providerBookings;
  late ProviderMyAddress providerMyAddress;
  late ProviderHome providerHome;
  late ProviderCreateOrder providerCreateOrder;
  //Tip
  var _controllerTip = TextEditingController();
  var _tipFocus = FocusNode();
  //Coupon
  var _controllerCoupon = TextEditingController();
  var _couponFocus = FocusNode();
  final servicesCreateOrder = ServicesCreateOrder();
  final servicesBooking = ServicesBookings();
  // Discount First Time
  int discountFirst = 0;
  @override
  void initState() {
    providerProfessionals =
        Provider.of<ProviderProfessionals>(this.context, listen: false);
    providerBookings =
        Provider.of<ProviderBookings>(this.context, listen: false);
    providerMyAddress =
        Provider.of<ProviderMyAddress>(this.context, listen: false);
    providerHome = Provider.of<ProviderHome>(this.context, listen: false);
    providerCreateOrder =
        Provider.of<ProviderCreateOrder>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {});
    callServiceFirstTime();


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
    providerHome = Provider.of<ProviderHome>(this.context);
    providerCreateOrder = Provider.of<ProviderCreateOrder>(this.context);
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
        child: GestureDetector(
          onTap: (){
            FocusScopeNode currentFocus = FocusScope.of(context);
            if (!currentFocus.hasPrimaryFocus) {
              currentFocus.unfocus();
            }
          },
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
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding:
                              EdgeInsets.symmetric(horizontal: 20, vertical: 10),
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
                                              .daysServiceDifferentHour.length,
                                          scrollDirection: Axis.vertical,
                                          itemBuilder:
                                              (BuildContext context, int index) {
                                            return AnimationConfiguration
                                                .staggeredList(
                                              position: index,
                                              delay: Duration(milliseconds: 250),
                                              duration:
                                                  Duration(milliseconds: 700),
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
                              Visibility(
                                visible:
                                    providerHome.serviceSelect?.type == "gang"
                                        ? false
                                        : true,
                                child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text("Duración del servicio",
                                          style: TextStyle(
                                              fontFamily: Strings.font_semiBold,
                                              fontSize: Dimens.fontSize16,
                                              color: CustomColors.black)),
                                      Text(
                                          (providerBookings.typesServiceSelect
                                                          ?.serviceType?.hours ??
                                                      0)
                                                  .toString() +
                                              " horas",
                                          style: TextStyle(
                                              fontFamily: Strings.font_book,
                                              fontSize: Dimens.fontSize14,
                                              color: CustomColors.black)),
                                    ]),
                              ),
                            ],
                          ),
                        ),
                        Divider(
                          color: CustomColors.grayBorder,
                          height: 1,
                        ),
                        Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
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
                                        providerMyAddress
                                            .addressSelect!.streetNumber! +
                                        '-' +
                                        providerMyAddress
                                            .addressSelect!.interior!,
                                    style: TextStyle(
                                        fontFamily: Strings.font_book,
                                        fontSize: Dimens.fontSize14,
                                        color: CustomColors.black)),
                                Text(providerMyAddress.addressSelect!.typeHouse!,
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
                                      width:
                                          MediaQuery.of(context).size.width * 0.3,
                                      child: Text(
                                          providerMyAddress
                                              .addressSelect!.indication!,
                                          style: TextStyle(
                                              fontFamily: Strings.font_book,
                                              fontSize: Dimens.fontSize14,
                                              color: CustomColors.black)),
                                    )
                                  ],
                                ),
                              ],
                            )),
                        Divider(
                          color: CustomColors.grayBorder,
                          height: 1,
                        ),
                        selectedMachine(),
                        Divider(
                          color: CustomColors.grayBorder,
                          height: 1,
                        ),
                        Visibility(
                            visible: providerHome.serviceSelect?.type == "gang"
                                ? false
                                : true,
                            child: providerBookings.gift!= null ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 10),
                                    child: Text("¡Beneficios Extra!",
                                        style: TextStyle(
                                            fontFamily: Strings.font_bold,
                                            fontSize: Dimens.fontSize16,
                                            color: CustomColors.black)),
                                  ),
                                  Divider(
                                    color: CustomColors.grayBorder,
                                    height: 1,
                                  ),
                                  /*Benefits selected*/
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 10),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Image(
                                          height: 20,
                                          width: 20,
                                          fit: BoxFit.cover,
                                          image: AssetImage(
                                              'assets/images/ic_star_select.png'),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          _benefit(),
                                          textAlign: TextAlign.start,
                                          style: TextStyle(
                                              fontFamily: Strings.font_book,
                                              fontSize: Dimens.fontSize16,
                                              color: CustomColors.blackText),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Divider(
                                    color: CustomColors.grayBorder,
                                    height: 1,
                                  ),
                                ]):Container()),
                        SizedBox(height: 10),
                        /*Tip*/
                        Container(
                          color: CustomColors.blueLightTwo,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text(
                                  Strings.tip,
                                  style: TextStyle(
                                      fontFamily: Strings.font_book,
                                      fontSize: Dimens.fontSize17,
                                      color: CustomColors.fontDarkBlueText),
                                ),
                                /*Add tip value*/
                                Container(
                                    height: 35,
                                    width:
                                        MediaQuery.of(context).size.width * 0.4,
                                    child: textFieldTips(
                                        context, providerBookings.tip)),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Divider(
                          color: CustomColors.grayBorder,
                          height: 1,
                        ),
                        Padding(
                          padding:
                              EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                          child: Column(
                            children: [
                              Visibility(
                                visible: providerBookings.percentFirstTime == 0,
                                child: Column(children: [
                                  Row(
                                    children: [
                                      Image(
                                        height: 40,
                                        width: 40,
                                        fit: BoxFit.cover,
                                        image:
                                        AssetImage('assets/images/ic_coupon.png'),
                                      ),
                                      SizedBox(width: 10),
                                      /*Add coupon value*/
                                      Container(
                                          alignment: Alignment.center,
                                          height: 42,
                                          decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: CustomColors.gray
                                                      .withOpacity(0.5),
                                                  width: 1),
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(5))),
                                          width:
                                          MediaQuery.of(context).size.width * 0.7,
                                          child: textFieldCoupon(
                                              context, providerBookings.coupon)),
                                    ],
                                  ),
                                  SizedBox(height: 10),
                                  btnCustom(
                                      context,
                                      _validateCoupon,
                                      Strings.validate_coupon,
                                      CustomColors.blue,
                                      CustomColors.blue,
                                      CustomColors.white,
                                      Strings.font_semiBold,
                                      Dimens.fontSize17,
                                      TextAlign.center,
                                      21,
                                      false),
                                ],),
                              ),
                              SizedBox(height: 10),
                              Divider(
                                color: CustomColors.grayBorder,
                                height: 1,
                              ),
                              _footer()
                            ],
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
            /*App Bar*/
            appBarFinishOrder(context, "Finalizar mi compra")
          ],
      ),
    ),
        ));
  }

  /*Footer*/
  _footer() {
    return Container(
      color: CustomColors.white,
      child: Padding(
        padding: EdgeInsets.only(top: 10),
        child: Column(
          children: [
            Container(
              child: Column(
                children: [
                  SizedBox(height: 20),
                  FadeInUp(
                      delay: Duration(milliseconds: 450),
                      duration: Duration(milliseconds: 550),
                      child: containerValuesCreatedOrder(
                          context,
                          ((providerBookings
                                      .gift?.giftProperties?.discountPercent ??
                                  0) *
                              100)+providerBookings.percentFirstTime,
                          providerBookings.valueService?.discount,
                          providerBookings.valueService?.costBasic,
                          providerBookings.coupon ?? "",
                          providerCreateOrder
                                  .itemValidateCoupon?.discountValue ??
                              0,
                          _priceTotal(providerBookings),
                          providerBookings.addMachine ? (providerBookings.machines?[0].price ?? 0) : 0,
                          providerBookings.tip.toString(),
                          () {
                        _createOrder();
                      },
                        openCancelDialog
                      ))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //Show type of service gang, general or specific
  String typeService() {

    providerBookings.serviceTypeId =
        providerBookings.typesServiceSelect?.id ?? 0;

    switch (providerHome.serviceSelect?.type ?? "") {
      case "puntuales":
        return Strings.specific;
      case "general":
        return Strings.general;
      case "gang":
        return Strings.gang;
      default:
       return Strings.general;
    }
  }

  //Create Order with all data
  _createOrder() async {
    //Added machine id
    var machineId;
    var priceMachine;
    if (providerBookings.addMachine) {
      machineId = providerBookings.machines?[0].id;
      priceMachine = providerBookings.machines?[0].price;
    } else {
      machineId = 0;
      priceMachine = 0;
    }
    //Added list gifts
    List<GiftCreateOrder>? giftList = [];
    if(providerHome.serviceSelect?.type == "gang"){
      giftList = [];
    }else{
      if (providerBookings.gift?.select ?? false) {
        GiftCreateOrder data =
        GiftCreateOrder(gift: providerBookings.gift?.id ?? 0);
        giftList.add(data);
      }
    }
    //List of areas
    List<AreasCreateOrder> areas = [];
    if(providerHome.serviceSelect?.type != "gang"){
     if (providerBookings.summaryService!.services != null) {
        providerBookings.summaryService!.services!.last.areas!.forEach((value) {
          AreasCreateOrder data = AreasCreateOrder(
              area: value.area?.id.toString(),
              quantity: value.area?.quantityUpdate);
          areas.add(data);
        });
      } else {
        areas = [];
      }

    }

    //List of activities
    List<ActivitiesCreateOrder> activity = [];
    if(providerHome.serviceSelect?.type != "gang"){
      if (providerBookings.summaryService!.activityService != null) {
        providerBookings.summaryService!.activityService!.last.activity!
            .forEach((value) {
          ActivitiesCreateOrder data = ActivitiesCreateOrder(
            activity: (value?.id ?? 0).toString(),
          );
          activity.add(data);
        });
      } else {
        activity = [];
      }
    }

    //Create list of dates
    List<DataDatesCreateOrder> dates = [];
    if(providerHome.serviceSelect?.type == "gang"){
      providerBookings.daysServiceDifferentHour.forEach((value) {
        DataDatesCreateOrder dat = DataDatesCreateOrder(
            date: value.date,
            totalperday:
            int.parse(providerBookings.typesServiceSelect?.price ?? "0"),
            startHour: providerBookings.startHourGang,
            endHour: 0,
            activities: [],
            areas: []);
        dates.add(dat);
      });
    }else{
      if(providerBookings.checkDifferentRoutineService){
        dates = providerCreateOrder.dates!;
      }else{
        providerBookings.daysServiceDifferentHour.forEach((element) {
          var tempArryHour = element.hour?.split("-");
          var startHourtemp = tempArryHour![0].split(":");
          var startHour = startHourtemp[0];
          var endtHourTemp = tempArryHour[1].split(":");
          var endHour = endtHourTemp[0];

          DataDatesCreateOrder dat = DataDatesCreateOrder(
              date: element.date,
              totalperday:
              int.parse(providerBookings.typesServiceSelect?.price ?? "0"),
              startHour: int.parse(startHour),
              endHour: int.parse(endHour),
              activities: activity,
              areas: areas);
          dates.add(dat);
        });
      }

    }
   var realTotal = double.parse(providerBookings.valueService?.costTotal ?? "0").toInt() +(priceMachine
    )- (providerCreateOrder.itemValidateCoupon?.discountValue ?? 0);

    int? request = await servicesCreateOrder.serviceCreateOrder(
        context,
        providerProfessionals.professionalSelect!.id!,
        providerMyAddress.addressSelect!.id!,
        providerBookings.serviceTypeId,
        providerBookings.comments,
        machineId,
        dates,
        (providerCreateOrder.itemValidateCoupon?.id??0).toString(),
        realTotal.toInt(),
        providerBookings.tip,
        double.parse(providerBookings.valueService?.discount ?? "0").toInt(),
        providerCreateOrder.itemValidateCoupon?.discountValue ?? 0,
        providerBookings.countMeters,
        giftList,
        typeService());
    if (request != 0) {
      providerCreateOrder.createOrderId = request ?? 0;

      if(providerHome.serviceSelect?.type == "gang"){

       bool? addImage = await servicesCreateOrder.serviceAddImage(context, providerBookings.imageGang!, providerCreateOrder.createOrderId );
       if(addImage??false){
         functions.openPayment(context);
       }else{
         functions.openSnackBarInfo(
             context, Strings.error_create_order, CustomColors.red, 'ic_sad.png');
       }
      }else{

        functions.openPayment(context);
      }
    } else {
      functions.openSnackBarInfo(
          context, Strings.error_create_order, CustomColors.red, 'ic_sad.png');
    }
  }

  _priceTotal(ProviderBookings provider) {
    if (provider.addMachine) {
      return ((double.parse(provider.valueService?.costTotal ?? "0")) +
              (provider.machines?[0].price ?? 0)+ providerBookings.tip)
          .toString();
    } else {
      return ((double.parse(provider.valueService?.costTotal ?? "0"))+(providerBookings.tip)).toString();
    }
  }

  /*Validate coupon*/
  _validateCoupon() async {
    ItemsValidateCoupon? request = await servicesCreateOrder
        .serviceValidateCoupon(context, (providerBookings.coupon ?? ""));
    if (request != null) {
      providerCreateOrder.itemValidateCoupon = request;
      functions.openSnackBarInfo(context, Strings.success_validate_coupon,
          CustomColors.green, 'ic_happy.png');
    } else {
      functions.openSnackBarInfo(context, Strings.error_validate_coupon,
          CustomColors.red, 'ic_sad.png');
    }
  }

  /*Widget text field tip*/
  Widget textFieldCoupon(BuildContext context, String? coupon) {
    return TextFormField(
      controller: _controllerCoupon,
      onChanged: (coupon) {
        providerBookings.coupon = coupon;
      },
      inputFormatters: <TextInputFormatter>[
        LengthLimitingTextInputFormatter(8),
      ],
      decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
          fillColor: CustomColors.white,
          border: InputBorder.none,
          filled: true,
          hintText: 'Escribir código',
          hintStyle: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize18,
              color: CustomColors.blackText.withOpacity(0.17))),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize15,
          color: CustomColors.blackText),
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.text,
      focusNode: _couponFocus,
    );
  }

  /*show benefit*/
  _benefit() {
    switch (providerBookings.gift?.giftProperties?.giftType ?? "") {
      case "machine":
        String text =
            providerBookings.gift?.giftProperties?.machine?.name ?? "";
        return text;
      case "discount":
        String text = "Descuento de " +
            (((providerBookings.gift?.giftProperties?.discountPercent ?? 0) *
                    100))
                .toStringAsFixed(0) +
            "%";
        return text;
      case "reinforcement":
        String text = "Refuerzo de " +
            (providerBookings.gift?.giftProperties?.hours ?? 0).toString() +
            " horas ";
        return text;
      default:
        {
          return "";
        }
    }
  }

  /*Widget text field tip*/
  Widget textFieldTips(BuildContext context, int tip) {
    return TextFormField(
      textAlignVertical: TextAlignVertical.top,
      controller: _controllerTip,
      onChanged: (tip) {
        if(tip ==""){
          providerBookings.tip =0;
        }else{
          providerBookings.tip = int.parse(tip);
        }
      },
      inputFormatters: <TextInputFormatter>[
        LengthLimitingTextInputFormatter(8),
      ],
      decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 5, vertical: 0),
          fillColor: CustomColors.white,
          border: InputBorder.none,
          filled: true,
          hintText: 'Escriba un valor',
          hintStyle: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize17,
              color: CustomColors.blackText.withOpacity(0.17))),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize15,
          color: CustomColors.blackText),
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.number,
      focusNode: _tipFocus,
    );
  }

  //Select Machine text
  selectedMachine() {
    if (providerBookings.addMachine) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Container(
          child: Column(
            children: [
              SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                            image:
                                AssetImage('assets/images/img_logo_toctoc.png'),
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
                              image:
                                  providerBookings.machines![0].photoUrl ?? "",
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
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Máquina: ",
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
                        Text(
                         "\$"+ utils.formatMoney(providerBookings.machines![0].price!),
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              fontFamily: Strings.font_bold,
                              fontSize: Dimens.fontSize17,
                              color: CustomColors.blue),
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
    } else {
      return Container();
    }
  }
  callServiceFirstTime()async{
    FirstTime? discountFirstTime = await servicesBooking.fistBuild();
    if(providerBookings.percentFirstTime != 0){
      firstTime((discountFirstTime?.discount?[0].discountPercent??0).toString() );
    }
    typeService();
  }
  openCancelDialog(){
    dialogCancelOrder(context,() {Navigator.pop(context);}, (){ Navigator.pushReplacement(context, functions.openHome(context)); });
  }

firstTime(String discount ){
  dialogFirstTime(context, discount,
      Strings.accept, () {
    Navigator.pop(context);
      });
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
              decoration: BoxDecoration(
                  shape: BoxShape.circle, color: CustomColors.blue),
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
