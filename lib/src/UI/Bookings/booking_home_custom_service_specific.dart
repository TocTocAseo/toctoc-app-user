import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_areas_service_VO.dart';
import 'package:toc_toc/src/Models/data_summary_service_VO.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/Services/services_bookings.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/widgets_bookings.dart';
import 'package:toc_toc/src/UI/MyAddress/my_address.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';
import 'package:toc_toc/src/Utils/validators.dart';

class BookingHomeCustomSpecificServiceServicePage extends StatefulWidget {
  BookingHomeCustomSpecificServiceService createState() => BookingHomeCustomSpecificServiceService();
}

class BookingHomeCustomSpecificServiceService extends State<BookingHomeCustomSpecificServiceServicePage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderBookings provider;
  late ProviderHome providerHome;
  var _controllerCount = TextEditingController();
  var _countFocus = FocusNode();
  final servicesBookings = new ServicesBookings();

  @override
  void initState() {
    provider = Provider.of<ProviderBookings>(this.context, listen: false);
    providerHome = Provider.of<ProviderHome>(this.context, listen: false);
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
              margin: EdgeInsets.only(top: 80),
              child: SingleChildScrollView(
                child: Column(
                  children: [_items()],
                ),
              ),
            ),
            /*App Bar*/
            appBarWithoutMenuWithoutCurve(
                context,
                Strings.custom_your_service),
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
                        labelText(
                            context,
                            Strings.protocol_clean,
                            Strings.font_semiBold,
                            Dimens.fontSize23,
                            TextAlign.center,
                            Alignment.center,
                            CustomColors.blackText),
                        labelText(
                            context,
                            provider.typesServiceSelect?.serviceType?.name ??
                                '',
                            Strings.font_semiBold,
                            Dimens.fontSize23,
                            TextAlign.center,
                            Alignment.center,
                            CustomColors.blackText),
                        SizedBox(height: 10),
                        labelText(
                            context,
                            Strings.des_specific_service,
                            Strings.font_medium,
                            Dimens.fontSize15,
                            TextAlign.center,
                            Alignment.center,
                            CustomColors.blackText),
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
                          ],
                        )
                            : Container(),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 20, right: 20),
                    child: Column(
                      children: [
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

  _listAreas() {
    return Padding(
      padding: const EdgeInsets.only(left: 0, right: 0, top: 0),
      child: AnimationLimiter(
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 40,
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
                      child: itemSpecificArea(
                          context,
                          provider.areas[index].area!,
                          provider.areas[index].id,_openDetailArea, _selectArea)),
                ));
          },
        ),
      ),
    );
  }

  /*View Detail Area Primary*/
  _openDetailArea(Area item) {
    provider.areaSelect = item;
    functions.openBookingDetailSpecificService(context);
  }
  /*Select Area*/
  _selectArea(Area item, int idItemArea) {
    for (var item in provider.areas) {
      if (item.id == idItemArea) {
        item.area!.select = !item.area!.select!;
        provider.areaSelect = item.area;
      }
    }
  }

  /*Widget text field meters house*/
  Widget textFieldCount(BuildContext context, int countMeters) {
    return TextFormField(
      controller: _controllerCount,
      onChanged: (countMeters) {
        if(countMeters ==""){
          provider.countMeters =0;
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
      keyboardType: TextInputType.number,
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
  /*Continue creation service*/
  _continueCreateService() {
    _summaryService();
  }

  _eventContinueCreateService() async {
    provider.loadingBtn = true;
    await Future.delayed(Duration(milliseconds: 1500));
    provider.loadingBtn = false;
    if(provider.checkDifferentRoutineService){
      functions.openBookingHomeCustomServiceDetail(context, _updateView);
    }else{
      functions.openBookingHomeCustomServiceConfirmation(context);
    }
  }

  /*Summary service*/
  _summaryService() {
    List<PropertyServiceArea> areasSelected = [];
    for (var item in provider.areas) {
      if (item.area!.select!) {
        areasSelected.add(item);
      }
    }
    if (areasSelected.length != 0) {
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
        provider.countMeters,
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
    provider.primaryAreas =[];
    provider.secondaryAreas =[];
    if (provider.daysServiceDifferentHour.length - 1 ==
        provider.daysServiceDifferentHourCurrentIndex) {
      Navigator.push(
          context,
          MaterialPageRoute<void>(
              builder: (BuildContext context) => MyAddressPage()));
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
    var request = await (servicesBookings.areasService(
        context,
        provider.typesServiceSelect?.serviceType?.id.toString() ?? "1",
        providerHome.serviceSelect?.id.toString() ?? "1",
        _eventTimeOutAreasService));
    if (request!.items != null) {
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
      }
    }

  }
}
