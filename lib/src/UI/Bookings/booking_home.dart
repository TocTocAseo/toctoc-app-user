import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:toc_toc/src/Models/data_dates.dart';
import 'package:toc_toc/src/Models/data_duration_services_VO.dart';
import 'package:toc_toc/src/Models/data_holidays.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/Services/services_bookings.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/widgets_bookings.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_default.dart';
import 'package:toc_toc/src/UI/Widgets/snack_bar_internet.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/events.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/validators.dart';

class BookingHomePage extends StatefulWidget {
  BookingHome createState() => BookingHome();

}

class BookingHome extends State<BookingHomePage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderBookings provider;
  late ProviderHome providerHome;
  final servicesBookings = new ServicesBookings();
  DateTime selectedDayTemp = DateTime.now().add(Duration(days: 2));
  ScrollController controllerScroll = new ScrollController();
  bool viewCalendarComplete = false;
  bool closeView = false;
  var limit = 10;
  //Calendar
  CalendarFormat _calendarFormat = CalendarFormat.month;


  @override
  void initState() {
    provider = Provider.of<ProviderBookings>(this.context, listen: false);
    providerHome = Provider.of<ProviderHome>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) async{
      _callHolidays();
      provider.discountFirstTime = 0;

      provider.daysService = [];
      provider.loadingView = true;
      provider.selectSameHour = false;
      provider.rangesServices = [];
      provider.rangeServiceSelect = null;
      provider.typesServiceSelect = null;
      provider.typesService = [];
      provider.checkSameRoutineService = true;
      provider.checkDifferentRoutineService = false;
      provider.daysServiceDifferentHour =[];
      provider.daysServiceDifferentHourCurrentIndex =0;
    });
    _initCreateService();
    _typeServices();
    super.initState();
  }


  _callHolidays() {
    validators.connectionStatus(context, getHolidays);
  }


  void getHolidays() async {
    List<HolidaysItems>? holyDays =  await servicesBookings.holidays2().then((value) {
      provider.holidayList = value;
    }, onError: (error) {

    });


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
      bottom: false,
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
              margin: EdgeInsets.only(top: 70),
              child: SingleChildScrollView(
                controller: controllerScroll,
                child: Column(
                  children: [
                    _itemsHeader(),
                    _itemsBody(context)],
                ),
              ),
            ),
            /*Bar internet*/
            Align(
              alignment: Alignment.bottomCenter,
              child: SnackBarInternet(),
            ),
            /*App Bar*/
            appBarWithoutMenuWithoutCurveP(
                context, providerHome.serviceSelect?.name ?? ''),
          ],
        ),
      ),
    );
  }

  _itemsHeader() {
    return FadeInDownBig(
      duration: Duration(milliseconds: 500),
      delay: Duration(milliseconds: 450),
      child: Container(
        color: CustomColors.blue,
        child: Padding(
          padding: EdgeInsets.only(left: 20, right: 20, bottom: 10),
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
                  Divider(
                    color: CustomColors.blueLight.withOpacity(0.4),
                    height: 2,
                    thickness: 1,
                  ),
                  SizedBox(height: 10),
                  labelText(
                      context,
                      Strings.select_days_service,
                      Strings.font_bold,
                      Dimens.fontSize16,
                      TextAlign.start,
                      Alignment.center,
                      CustomColors.white),
                  SizedBox(height: 5),
                  _calendar(context),
                  SizedBox(height: 10),
                  Container(
                    height: 30,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7.5),
                        border: Border.all(
                          color: CustomColors.white,
                        )
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 20),
                        Container(
                          width: 9,
                          height: 9,
                          decoration:
                          BoxDecoration(shape: BoxShape.circle, color: CustomColors.black),
                        ),
                        SizedBox(width: 10),
                        Text("Días sin servicio",
                            style: TextStyle (
                                fontFamily: Strings.font_book,
                                fontSize: Dimens.fontSize17,
                                color: CustomColors.white
                            ))
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _itemsBody(context) {
    return Container(
      color: CustomColors.white,
      child: FadeInUpBig(
        duration: Duration(milliseconds: 500),
        delay: Duration(milliseconds: 450),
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
              FadeIn(
                duration: Duration(milliseconds: 500),
                delay: Duration(milliseconds: 900),
                child: Container(
                  height: 25,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      color: CustomColors.blue,
                      border: Border.all(color: CustomColors.blue, width: 0)),
                  child: Container(
                    height: 25,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        color: CustomColors.white,
                        border: Border.all(color: CustomColors.white, width: 0),
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(21),
                            topRight: Radius.circular(21))),
                    child: InkWell(
                      child: FadeIn(
                        duration: Duration(milliseconds: 500),
                        delay: Duration(milliseconds: 900),
                        child: Image(
                          height: 25,
                          width: 50,
                          alignment: Alignment.topCenter,
                          image: viewCalendarComplete
                              ? AssetImage(
                                  'assets/images/ic_arrow_bubble_down.png')
                              : AssetImage('assets/images/ic_arrow_bubble.png'),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 5),
              labelText(
                  context,
                  Strings.duration_service,
                  Strings.font_bold,
                  Dimens.fontSize23,
                  TextAlign.center,
                  Alignment.center,
                  CustomColors.blackText),
              SizedBox(height: 10),
              labelText(
                  context,
                  Strings.hours_service,
                  Strings.font_bold,
                  Dimens.fontSize16,
                  TextAlign.center,
                  Alignment.center,
                  CustomColors.blackText),
              SizedBox(height: 30),
              /*Types service*/
              provider.loadingView
                  ? gridViewLoading(this.context, 2, 2.5,
                      itemLoadingTypeServices(this.context))
                  : Container(
                      margin: EdgeInsets.only(left: 30, right: 30),
                      child: AnimationLimiter(
                        child: GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                  childAspectRatio: 1.7),
                          padding: EdgeInsets.all(0.0),
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: provider.typesService.length,
                          itemBuilder: (BuildContext context, int index) {
                            return AnimationConfiguration.staggeredList(
                                position: index,
                                duration: const Duration(milliseconds: 100),
                                child: SlideAnimation(
                                  verticalOffset: 10.0,
                                  curve: Curves.decelerate,
                                  child: FadeInAnimation(
                                      child: itemSelectorHour(
                                          context,
                                          provider.typesService[index],
                                          _selectTypeService)),
                                ));
                          },
                        ),
                      ),
                    ),
              SizedBox(height: 25),
              Column(
                children: [
                  Visibility(
                    visible: (provider.typesServiceSelect != null) && ((provider.selectedDays?.length??0 )>1) ? true : false,
                    child: FadeIn(
                      duration: Duration(milliseconds: 350),
                      delay: Duration(milliseconds: 100),
                      child: Padding(
                        padding: EdgeInsets.only(left: 30, right: 30),
                        child: Column(
                          children: [
                            checkServiceSameHour(provider.selectSameHour,
                                _selectSameHourService),
                            SizedBox(height: 30),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Visibility(
                      visible: provider.selectSameHour,
                      child: FadeIn(
                        duration: Duration(milliseconds: 350),
                        delay: Duration(milliseconds: 100),
                        child: Padding(
                          padding: EdgeInsets.only(left: 30, right: 30),
                          child: Column(
                            children: [
                              labelText(
                                  context,
                                  Strings.hour_want_service,
                                  Strings.font_bold,
                                  Dimens.fontSize16,
                                  TextAlign.center,
                                  Alignment.center,
                                  CustomColors.blackText),
                              SizedBox(height: 15),
                              fieldSelectDropRangeTime(
                                  context, dropDownRangesTime()),
                              SizedBox(height: 30),
                            ],
                          ),
                        ),
                      )),
                  Container(
                    margin: EdgeInsets.only(left: 30, right: 30),
                    child: Row(
                      children: [
                        Expanded(
                            child: btnCustom(
                                context,
                                _continueService,
                                Strings.continue_tour,
                                CustomColors.blueDark,
                                CustomColors.blueDark,
                                CustomColors.white,
                                Strings.font_medium,
                                Dimens.fontSize17,
                                TextAlign.center,
                                10,
                                false)),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  List<Event> _getEventsForDay(DateTime day, List<HolidaysItems>? holyList) {
    for(var holy in holyList??[] ){
      if(DateFormat("yyyy-MM-dd").format(day) == holy.holiday){
        return [Event(holy.holiday)] ;
      }
    }
    return [];
  }

  /*Calendar select date service*/
   _calendar(context) {
     print("FirstDay ${DateTime.now().add(Duration(days: 2)).toString()}");
     print("LastDay ${DateTime.now().add(Duration(days: 90))}");
    return Container(
      child: Container(
        child: StatefulBuilder(
          builder: (context, setAnotherState) {
            return TableCalendar(
              eventLoader: (day) {
                return _getEventsForDay(day, provider.holidayList);
              },
              //firstDay: DateTime(2021,11,10),
              firstDay: DateTime.now().add(Duration(days: 2)),
              lastDay: DateTime.now().add(Duration(days: 90)),
              focusedDay:selectedDayTemp,// DateTime.now().add(Duration(days: 2)),
              rangeStartDay: DateTime.now().add(Duration(days: 2)),
              locale: 'es_ES',
              formatAnimationCurve: Curves.easeInOut,
              selectedDayPredicate: (DateTime day) {
                if (day.isAfter(DateTime.now())){
                  return provider.selectedDaysContainsKey(day);
                } else { return false;}
              },

              onDaySelected: (daySelected, dayFocus){
                 bool holy = false;
                 if(provider.holidayList?.isNotEmpty ?? false){
                   int index = provider.holidayList!.indexWhere((element) => element.holiday == DateFormat('yyyy-MM-dd').format(daySelected));
                    if(index != -1){
                      holy = true;
                    }
                 }
                /*provider.holidayList?.forEach((element) {
                  if(element.holiday == DateFormat('yyyy-MM-dd').format(daySelected)){
                   holy = true;
                    return;
                  }
                });*/
                if(!holy){
                  selectedDayTemp = daySelected;
                  _onDaySelected(DataDates(date:daySelected),daySelected);
                  print(provider.selectedDays);
                }
              },
              calendarFormat: _calendarFormat,
              startingDayOfWeek: StartingDayOfWeek.sunday,
              availableGestures: AvailableGestures.horizontalSwipe,
              onFormatChanged: (format) {
                setState(() {
                  _calendarFormat = format;
                });
              },
              headerStyle: HeaderStyle(
                  formatButtonVisible: false,
                  formatButtonTextStyle:
                      TextStyle().copyWith(color: Colors.white, fontSize: 13.0),
                  formatButtonDecoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  titleCentered: true,
                  titleTextStyle: TextStyle(
                    fontSize: Dimens.fontSize16,
                    fontFamily: Strings.font_bold,
                    color: CustomColors.white,
                  )),
              calendarStyle: CalendarStyle(
                defaultTextStyle: TextStyle(color: CustomColors.white),
                weekendTextStyle: TextStyle(color: CustomColors.lightpurple),
                selectedDecoration: BoxDecoration(
                    color: CustomColors.darkBlueSelected.withOpacity(.7),
                    shape: BoxShape.circle),
                outsideDaysVisible: false,
              ),
              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: TextStyle(
                  fontSize: Dimens.fontSize14,
                  color: CustomColors.white,
                  fontFamily: Strings.font_medium,
                ),
                weekendStyle: TextStyle(
                  color: CustomColors.white,
                  fontSize: Dimens.fontSize14,
                  fontFamily: Strings.font_medium,
                ),
              ),
            );
          }
        ),
      ),
    );
  }

  /*Widget dropDown ranges time*/
  Widget dropDownRangesTime() {
    return DropdownButton(
        value: provider.rangeServiceSelect,
        items: provider.rangesServices.map((item) {
          return DropdownMenuItem(
            child: Text(
              item.open! + ' - ' + item.close!,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: Strings.font_book,
                  fontSize: Dimens.fontSize15,
                  color: CustomColors.blackText),
            ),
            value: item,
          );
        }).toList(),
        isExpanded: true,
        underline: Container(color: CustomColors.white),
        hint: Text(
          Strings.select_range,
          textAlign: TextAlign.start,
          style: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blackText.withOpacity(0.3)),
        ),
        icon: Image(
          height: 35,
          width: 35,
          fit: BoxFit.cover,
          image: AssetImage('assets/images/ic_arrow_drop.png'),
        ),
        onChanged: (dynamic value) {
          provider.rangeServiceSelect = value;
        });
  }

  /*Init view*/
  _initCreateService() async {
    await Future.delayed(Duration(milliseconds: 200));
    dialogDefault(context, Strings.select_days_service,
        Strings.more_days_discount, Strings.accept, _functionDialogWelcome);
  }

  /*Select hours service*/
  _selectTypeService(DataDurationServicesInfoVO itemType) {
    providerHome.serviceTypeSelect = itemType;
    if (provider.selectedDays!.isEmpty) {
      functions.openSnackBarInfo(context, Strings.no_select_days_service,
          CustomColors.red, 'ic_sad.png');
    } else {
      for (var item in provider.typesService) {
        if (item.id == itemType.id) {
          item.select = true;
          provider.rangesServices = [];
          provider.typesServiceSelect = item;
          provider.rangeServiceSelect = null;
          _rangesTime();
        } else {
          item.select = false;
        }
      }
    }
  }

  /*Select same hour service*/
  _selectSameHourService() async {
    await Future.delayed(Duration(milliseconds: 500));
    if (provider.selectSameHour) {
      provider.selectSameHour = false;
      provider.type = "diff";
      //type false
    } else {
      provider.selectSameHour = true;
      provider.type = "all";
    }
    //provider.selectSameHour = !provider.selectSameHour;
    provider.rangeServiceSelect = null;
  }

  /*Function dialog select days*/
  _functionDialogWelcome() {
    Navigator.pop(context);
  }

  /*Select date*/
  void _onDaySelected(DataDates daySelect, DateTime dayFocus) async {
    _events(daySelect.date);
  }

  /*Create list events*/
  _events(DateTime daySelect) {
    try {
      if (!provider.selectedDays!.containsKey(daySelect)) {
        provider.addSelectedDays = daySelect;
      } else {
        provider.removeSelectedDays = daySelect;
        if (provider.selectedDays!.isEmpty) {
          provider.selectSameHour = false;
          provider.rangeServiceSelect = null;
          return false;
        }
        return false;
      }
    } catch (e) {
      rethrow;
    }
  }

  /*Continue service*/
  _continueService() {
    validators.createServiceHouse(
        context,
        provider.selectedDays!.isEmpty ? false : true,
        provider.typesServiceSelect == null ? false : true,
        _eventContinueService);
  }


  _eventContinueService() async {
    if (provider.selectSameHour) {
      _openBookingSameHour();
    } else {
      _openBookingDifferentHour();
    }
  }

  /*Service in same hour*/
  _openBookingSameHour() {
    validators.createServiceHouseSameHour(
        context,
        provider.rangeServiceSelect == null ? false : true,
        _openViewBookingSameHour);
  }

  /*Open View BookingSameHour*/
  _openViewBookingSameHour() {
    functions.openBookingHomeSameHour(context);
  }

  /*Service in different hour*/
  _openBookingDifferentHour() {
    functions.openBookingHomeDifferentHour(context);
  }

  _eventTimeOutTypeServices() {
    _typeServices();
  }

  /*List type services*/
  _typeServices() {
    validators.connectionStatus(context, _eventTypeServices);
  }
  _eventFirstTime(){

  }

  _eventTypeServices() async {
    var request = await (servicesBookings.typeServices(
        this.context,
        limit,
        provider.page,
        providerHome.serviceSelect!.id,
        _eventTimeOutTypeServices));
    if (request!.items != null) {
      await Future.delayed(Duration(milliseconds: 500));
      for (var item in request.items!) {
        provider.addTypeService = item;
      }
      provider.totalPage = request.totalPages;
      provider.loadingView = false;
      provider.viewEmpty = false;
    } else {
      if (provider.typesService.length != 0) {
        provider.viewEmpty = false;
        provider.loadingView = false;
      } else {
        provider.viewEmpty = true;
        provider.loadingView = false;
        provider.typesService = [];
      }
    }
  }

  _eventTimeOutRangeTime() {
    _rangesTime();
  }

  /*List ranges of time*/
  _rangesTime() {
    validators.connectionStatus(context, _eventRangesTime);
  }

  _eventRangesTime() async {
    var request = await (servicesBookings.rangeTime(this.context,
        provider.typesServiceSelect!.id.toString(), _eventTimeOutRangeTime));
    if (request!.hoursInitial![0].hours != null) {
      await Future.delayed(Duration(milliseconds: 500));
      for (var item in request.hoursInitial![0].hours!) {
        provider.addRangeService = item;
      }
    } else {
      provider.rangesServices = [];
    }
  }
}
