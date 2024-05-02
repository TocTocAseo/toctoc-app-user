import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_areas_service_VO.dart';
import 'package:toc_toc/src/Models/data_summary_service_VO.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_create_order.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/Services/services_bookings.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/dialog_service_whatsapp.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/widgets_bookings.dart';
import 'package:toc_toc/src/UI/MyAddress/my_address.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_default.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';
import 'package:toc_toc/src/Utils/validators.dart';

class BookingHomeCustomServicePage extends StatefulWidget {
  BookingHomeCustomService createState() => BookingHomeCustomService();
}

class BookingHomeCustomService extends State<BookingHomeCustomServicePage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderBookings provider;
  late ProviderHome providerHome;
  late ProviderCreateOrder providerCreateOrder;
  var _controllerCount = TextEditingController();
  var _countFocus = FocusNode();
  final servicesBookings = new ServicesBookings();
  // the sum of selected areas
  int totalHoursAreas = 0;

  @override
  void initState() {
    provider = Provider.of<ProviderBookings>(this.context, listen: false);
    providerHome = Provider.of<ProviderHome>(this.context, listen: false);
    providerCreateOrder = Provider.of<ProviderCreateOrder>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.addOtherActivities = false;
      provider.loadingViewPrimaryArea = true;
      provider.loadingViewSecondaryArea = true;
      provider.viewEmptyPrimaryArea = false;
      provider.viewEmptySecondaryArea = false;
      provider.primaryAreaSelect = null;
      provider.secondaryAreaSelect = null;
      provider.summaryService = null;
      provider.summaryServices = [];
      providerCreateOrder.dates = [];
      provider.areasSelect.clear();
      _areasService();
    });
    super.initState();
  }

  @override
  void dispose() {
    _controllerCount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    provider = Provider.of<ProviderBookings>(this.context);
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
              margin: EdgeInsets.only(top: 130),
              child: SingleChildScrollView(
                child: Column(
                  children: [_items()],
                ),
              ),
            ),
            /*App Bar*/
            appBarWithoutMenuSubtitle(
                context,
                Strings.custom_your_service,
                "Día: " +
                    utils.formatDate(provider
                        .daysServiceDifferentHour[
                            provider.daysServiceDifferentHourCurrentIndex]
                        .date
                        .toString())),
          ],
        ),
      ),
    );
  }

  _items() {
    return FadeInDownBig(
      duration: Duration(milliseconds: 500),
      delay: Duration(milliseconds: 450),
      child: Container(
        color: CustomColors.white,
        child: Padding(
          padding: EdgeInsets.only(left: 0, right: 0, bottom: 0),
          child: FadeIn(
            duration: Duration(milliseconds: 500),
            delay: Duration(milliseconds: 900),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: AnimationConfiguration.toStaggeredList(
                duration: const Duration(milliseconds: 0),
                delay: Duration(milliseconds: 0),
                childAnimationBuilder: (widget) => SlideAnimation(
                  verticalOffset: 0.0,
                  child: FadeInAnimation(
                    child: widget,
                  ),
                ),
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 20, right: 20),
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        labelText(
                            context,
                            providerHome.serviceSelect?.name ?? '',
                            Strings.font_semiBold,
                            Dimens.fontSize23,
                            TextAlign.center,
                            Alignment.center,
                            CustomColors.blackText),
                        SizedBox(height: 5),

                       /* labelText(
                            context,
                            Strings.protocol_clean,
                            Strings.font_semiBold,
                            Dimens.fontSize23,
                            TextAlign.center,
                            Alignment.center,
                            CustomColors.blackText),*/
                        labelText(
                            context,
                            provider.typesServiceSelect?.serviceType?.name ??
                                '',
                            Strings.font_semiBold,
                            Dimens.fontSize23,
                            TextAlign.center,
                            Alignment.center,
                            CustomColors.blackText),

                        Visibility(
                          visible: providerHome.serviceTypeSelect?.description != "",
                          child: Column(
                            children: [
                              SizedBox(height: 10),
                              labelText(
                                  context,
                                  providerHome.serviceTypeSelect?.description ?? '',
                                  Strings.font_medium,
                                  Dimens.fontSize15,
                                  TextAlign.center,
                                  Alignment.center,
                                  CustomColors.blackText),
                            ],
                          ),
                        ),
                        SizedBox(height: 23),
                    Container(
                      padding:
                      EdgeInsets.only(top: 5, bottom: 5, left: 7, right: 2),
                      decoration: BoxDecoration(
                          border: Border.all(color: CustomColors.borderBlue),
                          color: CustomColors.blueLight,
                          borderRadius: BorderRadius.all(Radius.circular(5))),
                       child:  Row(
                         crossAxisAlignment: CrossAxisAlignment.start,
                         mainAxisAlignment: MainAxisAlignment.start,
                         children: [
                           labelText(
                               context,
                               "*",
                               Strings.font_medium,
                               Dimens.fontSize17,
                               TextAlign.center,
                               Alignment.center,
                               CustomColors.blue),
                           Container(
                             width: MediaQuery.of(context).size.width*0.8,
                             child: labelText(
                                 context,
                                Strings.textCustomService,
                                 Strings.font_medium,
                                 Dimens.fontSize16,
                                 TextAlign.center,
                                 Alignment.center,
                                 CustomColors.blackText),
                           ),
                         ],
                       ),),
                        SizedBox(height: 25),
                        provider.loadingViewPrimaryArea
                            ? gridViewLoading(this.context, 4, 0.9,
                                itemLoadingAreas(this.context))
                            : !provider.viewEmptyPrimaryArea
                                ? Column(
                                    children: [
                                      _listAreas(),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      // _sectionOtherActivities()
                                    ],
                                  )
                                : Container(),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                  // _sectionOtherActivities(),
                  Padding(
                    padding: EdgeInsets.only(left: 20, right: 20),
                    child: Column(
                      children: [
                        SizedBox(height: 15),
                        Visibility(
                          visible:provider.daysService.length> 1,
                          child: Column(
                            children: [
                              itemCheckSameDifferentRoutine(
                                  context,
                                  Strings.same_routine_clean,
                                  provider.checkSameRoutineService,
                                  _sameRoutine),
                              SizedBox(height: 5),
                              itemCheckSameDifferentRoutine(
                                  context,
                                  Strings.different_routine_clean,
                                  provider.checkDifferentRoutineService,
                                  _differentRoutine),
                            ],
                          ),
                        ),
                        Divider(
                          color: CustomColors.grayBorder,
                        ),
                        SizedBox(height: 15),
                        Visibility(
                          visible: provider.summaryServices.length == 0
                              ? true
                              : false,
                          child: Column(
                            children: [
                              labelTextIcon(
                                  context,
                                  Strings.how_meters_your_home,
                                  'assets/images/ic_meters.png',
                                  Strings.font_book,
                                  Dimens.fontSize16,
                                  TextAlign.start,
                                  Alignment.centerLeft,
                                  CustomColors.blackText),
                              SizedBox(height: 5),
                              textFieldBooking(
                                  context,
                                  textFieldCount(
                                      context, provider.countMeters)),
                            ],
                          ),
                        ),
                        SizedBox(height: 25),
                        Container(
                          margin: EdgeInsets.only(left: 25, right: 25),
                          child: Row(
                            children: [
                              Expanded(
                                  child: btnCustom(
                                      context,
                                      _continueCreateService,
                                      Strings.continue_tour,
                                      CustomColors.blueDark,
                                      CustomColors.blueDark,
                                      CustomColors.white,
                                      Strings.font_semiBold,
                                      Dimens.fontSize17,
                                      TextAlign.center,
                                      10,
                                      provider.loadingBtn)),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _sectionOtherActivities() {
    return Container(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.only(left: 30, right: 30, top: 15, bottom: 15),
            color: CustomColors.grayBorder,
            child: Row(
              children: [
                Expanded(
                    child: labelText(
                        context,
                        Strings.add_other_activities,
                        Strings.font_bold,
                        Dimens.fontSize16,
                        TextAlign.start,
                        Alignment.centerLeft,
                        CustomColors.black)),
                InkWell(
                  onTap: () async {
                    provider.addOtherActivities = !provider.addOtherActivities;
                    if (provider.addOtherActivities) {
                      provider.loadingViewSecondaryArea = true;
                      await Future.delayed(Duration(milliseconds: 900));
                      provider.loadingViewSecondaryArea = false;
                      _initCustomService();
                    }
                  },
                  child: Container(
                    child: Image(
                      height: 20,
                      width: 40,
                      image: provider.addOtherActivities
                          ? AssetImage('assets/images/ic_activate.png')
                          : AssetImage('assets/images/ic_deactivate.png'),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }

  _listAreas() {
    return Padding(
      padding: const EdgeInsets.only(left: 0, right: 0, top: 0),
      child: AnimationLimiter(
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.55),
          padding: EdgeInsets.all(0.0),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: provider.areas.length,
          itemBuilder: (BuildContext context, int index) {
            return AnimationConfiguration.staggeredList(
                position: index,
                duration: const Duration(milliseconds: 100),
                child: SlideAnimation(
                  verticalOffset: 10.0,
                  curve: Curves.decelerate,
                  child: FadeInAnimation(
                      child: itemArea(
                          context,
                          provider.areas[index].area!,
                          provider.areas[index].id,
                          provider.areasSelect.contains(provider.areas[index].area!),
                          _lessQuantity,
                          _moreQuantity,
                          _openDetailAreaPrimary,
                          _selectArea)),
                ));
          },
        ),
      ),
    );
  }

  /*Init view*/
  _initCustomService() async {
    await Future.delayed(Duration(milliseconds: 200));
    dialogDefault(context, '', Strings.change_protocol_priori, Strings.accept,
        _closeDialog);
  }

  /*Widget text field meters house*/
  Widget textFieldCount(BuildContext context, int countMeters) {
    return TextFormField(
      controller: _controllerCount,
      onChanged: (countMeters) {
        if (countMeters == "") {
          provider.countMeters = 0;
        }
        provider.countMeters = int.parse(countMeters);
      },
      inputFormatters: <TextInputFormatter>[
        LengthLimitingTextInputFormatter(8),
      ],
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(10),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: '',
          hintStyle: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize17,
              color: CustomColors.blackText)),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize17,
          color: CustomColors.blackText),
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.numberWithOptions(signed: true, decimal: true),//TextInputType.number,
      focusNode: _countFocus,
    );
  }

  /*create Primary and Secondary Areas*/
  createAreas() {
    provider.areas.forEach((element) {
      print(element);
      if (element.area!.aditionalArea == "no") {
        provider.primaryAreas.add(element);
        print(provider.primaryAreas);
      } else {
        provider.secondaryAreas.add(element);
        print(provider.secondaryAreas);
      }
    });
  }

  /*Change state same routine*/
  _sameRoutine() {
    if (provider.checkDifferentRoutineService) {
      provider.checkDifferentRoutineService = false;
    }
    provider.checkSameRoutineService = !provider.checkSameRoutineService;
  }

  /*Change state different routine*/
  _differentRoutine() {
    if (provider.checkSameRoutineService) {
      provider.checkSameRoutineService = false;
    }
    provider.checkDifferentRoutineService =
        !provider.checkDifferentRoutineService;
    if (provider.checkDifferentRoutineService) {
      dialogServiceWhatsapp(
          context,
          Strings.change_routine_whats,
          Strings.change_routine_whats_2 + (provider.whatsAppContact ?? ''),
          Strings.continue_tour,
          _serviceWhatsApp);
    }
  }

  /*Continue creation service*/
  _continueCreateService() {
    _summaryService();
  }

  _eventContinueCreateService() async {
    provider.loadingBtn = true;
    await Future.delayed(Duration(milliseconds: 1500));
    provider.loadingBtn = false;
    if (provider.checkDifferentRoutineService) {
      functions.openBookingHomeCustomServiceDetail(context, _updateView);
    } else {
      functions.openBookingHomeCustomServiceConfirmation(context);
    }
  }

  /*Close dialog*/
  _closeDialog() {
    Navigator.pop(context);
  }

  /*Dialog Service WhatsApp*/
  _serviceWhatsApp() {
    Navigator.pop(context);
    FocusScope.of(context).requestFocus(new FocusNode());
  }

  /*View Detail Area Primary*/
  _openDetailAreaPrimary(Area item) {
    provider.primaryAreaSelect = item;
    provider.secondaryAreaSelect = null;
    functions.openBookingDetailArea(context);
  }

  /*Select Area Primary*/
  _selectArea(Area area, int idItemArea) {
    print("Hours service ${provider.typesServiceSelect?.serviceType?.hours}");

    if(provider.areasSelect.contains(area)){
      //remueve el area por lo que se procede a restar del total de horas  y la cantidad se deja en 1
      totalHoursAreas -= area.quantityUpdate * area.hours!;
      area.quantityUpdate = 1;
      provider.validateSelectArea(area);
    }else{
      //Se valida la cantidad * horas del area y se suma para validar s se puede seleccionar o no el area
      totalHoursAreas += area.quantityUpdate * area.hours!;
      if(totalHoursAreas <= provider.typesServiceSelect!.serviceType!.hours!){
        //Se agrega el area por que si paso la validacion de ques menor a las horas del servicio
        provider.validateSelectArea(area);
      }else{
        //No se agrega el area y se muestra que exede el maximo de horas
        functions.openSnackBarInfo(
            context,
            "menos "+Strings.warning_limit_hours,
            CustomColors.red,
            'ic_sad.png');
      }
      totalHoursAreas = 0;
      provider.areasSelect.forEach((element) {
        totalHoursAreas += element.quantityUpdate * element.hours!;
      });
    }


    print("Total hours $totalHoursAreas");

    /*for (var item in provider.areas) {
        if (item.id == idItemArea) {
          if (!(item.area?.select ?? false)) {
            temp = sum +(item.area?.hours??0);
          } else {
            item.area!.quantityUpdate =1;
            temp = sum -((item.area!.quantityUpdate)*(item.area?.hours??0));
            print(temp);
          }
          if((provider.typesServiceSelect?.serviceType?.hours ?? 0) >= temp){
            item.area!.select = !item.area!.select!;
            provider.areaSelect = item.area;
            if (item.area?.select ?? false) {
              sum += provider.areaSelect?.hours ?? 0;
            } else {
              sum -= (provider.areaSelect?.hours ?? 0*item.area!.quantityUpdate);
              print(sum);
            }
        }else{
            item.area!.select = false;
            functions.openSnackBarInfo(context, Strings.warning_limit_hours,
                CustomColors.red, 'ic_sad.png');
          }
      }else{
      }
    }*/
  }


  /*Less quantity of area*/
  _lessQuantity(Area itemArea, int idItemArea) {

    if(provider.areasSelect.contains(itemArea)){
      if(itemArea.quantityUpdate >=2){
        itemArea.quantityUpdate = itemArea.quantityUpdate  - 1;
        totalHoursAreas -= itemArea.hours!;
      }
      print("Total hours $totalHoursAreas");
    }
    setState(() {

    });

    /*provider.areaSelect = itemArea;
    for (var item in provider.areas) {
      if (item.id == idItemArea) {
        if (item.area!.quantityUpdate > 1) {
          if (provider.areaSelect!.select == true) {
            item.area!.quantityUpdate = item.area!.quantityUpdate - 1;
            provider.areaSelect = item.area;
            var tem = sum + (provider.areaSelect?.hours ?? 0);
            if (tem >= 0) {
              sum -= (provider.areaSelect?.hours ?? 0);
              print(sum);
            } else {
              functions.openSnackBarInfo(
                  context,
                  "menos " + Strings.warning_limit_hours,
                  CustomColors.red,
                  'ic_sad.png');
            }
          }
        }
      }
    }*/
  }

  /*More quantity of area*/
  _moreQuantity(Area itemArea, int idItemArea) {
   // provider.areaSel ect = itemArea;

    if(provider.areasSelect.contains(itemArea)){
      //int totalIfAdded = totalHoursAreas + itemArea.hours!;
      if(totalHoursAreas < provider.typesServiceSelect!.serviceType!.hours!){
        itemArea.quantityUpdate = itemArea.quantityUpdate +1;
        totalHoursAreas += itemArea.hours!;
      }else{
        functions.openSnackBarInfo(
            context,
            "menos "+Strings.warning_limit_hours,
            CustomColors.red,
            'ic_sad.png');
      }
    }
    print("Total hours $totalHoursAreas");

    setState(() {

    });

   /* for (var item in provider.areas) {
      if (item.id == idItemArea) {
          if (provider.areaSelect!.select == true) {
            item.area!.quantityUpdate = item.area!.quantityUpdate + 1;
            provider.areaSelect = item.area;
            var tem = sum + (provider.areaSelect?.hours ?? 0);
            if (tem <= (provider.typesServiceSelect?.serviceType?.hours ?? 0)) {
              sum += (provider.areaSelect?.hours ?? 0);
              print(sum);
            } else {
              item.area!.quantityUpdate = item.area!.quantityUpdate - 1;
              functions.openSnackBarInfo(
                  context,
                  Strings.warning_limit_hours,
                  CustomColors.red,
                  'ic_sad.png');
            }
          }
      }
    }*/
  }

  /*Summary service*/
  _summaryService() {

   if(provider.daysService.length ==1){
      provider.checkDifferentRoutineService = true;
    }
    provider.summaryService = null;
    List<PropertyServiceArea> areasSelected = [];
    areasSelected = provider.areas.where((element) => provider.areasSelect.contains(element.area)).toList();

   /* for (var item in provider.areas) {
      if (item.area!.select!) {
        areasSelected.add(item);
      }
    }*/
    if (provider.areasSelect.length != 0) {
      provider.summaryService = null;
      List<DataSummaryServiceInfoVO> itemsService = [];
      itemsService.add(DataSummaryServiceInfoVO(
          idTypeService: provider.typesServiceSelect!.id,
          nameTypeService: provider.typesServiceSelect!.serviceType!.name,
          metersProperty: _controllerCount.text,
          date: utils.formatDate(provider
              .daysServiceDifferentHour[provider.summaryServices.length].date
              .toString()),
          areas: areasSelected));
      provider.summaryService = DataSummaryServiceVO(
          id: provider.summaryServices.length + 1, services: itemsService);
    }
    validators.continueCustomService(
        context,
        provider.summaryService,
        provider.checkDifferentRoutineService,
        provider.checkSameRoutineService,
        _eventContinueCreateService);
  }

  _eventTimeOutAreasService() {
    _areasService();
  }

  _updateView() async {
    provider.addOtherActivities = false;
    provider.loadingViewPrimaryArea = true;
    provider.viewEmptyPrimaryArea = false;
    provider.primaryAreaSelect = null;
    provider.areas = [];
    provider.primaryAreas = [];
    provider.secondaryAreas = [];
    if (provider.daysServiceDifferentHour.length - 1 ==
        provider.daysServiceDifferentHourCurrentIndex) {
      Navigator.push(
          context,
          MaterialPageRoute<void>(
              builder: (BuildContext context) => MyAddressPage(can: true,)));
    }
    if (provider.daysServiceDifferentHour.length - 1 >
        provider.daysServiceDifferentHourCurrentIndex) {
      provider.daysServiceDifferentHourCurrentIndex++;
      await Future.delayed(Duration(milliseconds: 100));
      _areasService();
    }
  }

  /*Areas service*/
  _areasService() {
    validators.connectionStatus(context, _eventAreasService);
  }

  _eventAreasService() async {
    provider.areas.clear();
    provider.primaryAreas.clear();
    provider.secondaryAreas.clear();
    print(provider.areas);
    var request = await (servicesBookings.areasService(
        context,
        provider.typesServiceSelect?.serviceType?.id.toString() ?? "1",
        providerHome.serviceSelect?.id.toString() ?? "1",
        _eventTimeOutAreasService));
    if (request!.items != null) {
      provider.serviceTypeId = request.items?[0].id ?? 0;
      /*Primary Areas*/
      if (request.items![0].propertyServiceArea != null) {
        await Future.delayed(Duration(milliseconds: 500));
        for (var item in request.items![0].propertyServiceArea!) {
          provider.addArea = item;
        }
        provider.loadingViewPrimaryArea = false;
        provider.viewEmptyPrimaryArea = false;
      } else {
        provider.loadingViewPrimaryArea = false;
        provider.viewEmptyPrimaryArea = true;
        provider.areas = [];
        provider.primaryAreas = [];
        provider.secondaryAreas = [];
      }
    }
  }
}
