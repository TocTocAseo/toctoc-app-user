import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/widgets_bookings.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_default.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/snack_bar_internet.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/validators.dart';

class BookingHomePage extends StatefulWidget {
  BookingHome createState() => BookingHome();
}
class BookingHome extends State<BookingHomePage>{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  ProviderBookings provider;
  bool viewCalendarComplete = false;

  List<String> rangeTimes4Hours = ['07:00 am - 11:00 am','12:00 am - 03:00 pm','04:00 pm - 08:00 pm'];
  List<String> rangeTimes8Hours = ['07:00 am - 03:00 pm','09:00 am - 05:00 pm'];

  @override
  void initState() {
    provider = Provider.of<ProviderBookings>(this.context,listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.selectedDays = {};
      provider.loadingView = true;
      provider.selectSameHour = false;
      provider.hoursService = 0;
      provider.rangeTimes = rangeTimes4Hours;
      provider.rangeTimeSelect = null;
    });
    _initCreateService();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    provider = Provider.of<ProviderBookings>(this.context);
    return Scaffold(
      key: _scaffoldKey,
      drawer: Theme(
          data: Theme.of(context).copyWith(
            canvasColor: Colors.transparent,
          ),
          child: MenuDrawer()),
      body: Builder(
        builder: (context){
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
              margin: EdgeInsets.only(top: 70),
              child: SingleChildScrollView(child: Column(
                children: [
                  _itemsHeader(),
                  _itemsBody()
                ],
              ),),
            ),
            /*Bar internet*/
            Align(
              alignment: Alignment.bottomCenter,
              child: SnackBarInternet(),
            ),
            /*App Bar*/
            appBarWithoutMenuWithoutCurve(context,Strings.house),
          ],
        ),
      ),
    );
  }

  _itemsHeader(){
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
                  Divider(color: CustomColors.blueLight.withOpacity(0.4),height: 2,thickness: 1,),
                  SizedBox(height: 10),
                  labelText(context, Strings.select_days_service, Strings.font_bold, Dimens.fontSize16, TextAlign.start, Alignment.center, CustomColors.white),
                  SizedBox(height: 5),
                  _calendar()
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _itemsBody(){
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
                  height: 25, width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(color: CustomColors.blue,border: Border.all(color: CustomColors.blue,width: 0)),
                  child: Container(
                    height: 25, width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(color: CustomColors.white,border: Border.all(color: CustomColors.white,width: 0),borderRadius: BorderRadius.only(topLeft: Radius.circular(21),topRight: Radius.circular(21))),
                    child: InkWell(
                      onTap: (){_calendarExpanded();},
                      child: FadeIn(
                        duration: Duration(milliseconds: 500),
                        delay: Duration(milliseconds: 900),
                        child: Image(
                          height: 25, width: 50,
                          alignment: Alignment.topCenter,
                          image: viewCalendarComplete?AssetImage('assets/images/ic_arrow_bubble_down.png'):AssetImage('assets/images/ic_arrow_bubble.png'),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 5),
              labelText(context, Strings.duration_service, Strings.font_bold, Dimens.fontSize23, TextAlign.center, Alignment.center, CustomColors.blackText),
              SizedBox(height: 10),
              labelText(context, Strings.hours_service, Strings.font_bold, Dimens.fontSize16, TextAlign.center, Alignment.center, CustomColors.blackText),
              SizedBox(height: 30),
              Container(
                margin: EdgeInsets.only(left: 30,right: 30),
                child: Row(
                  children: [
                    Expanded(child: itemSelectorHour(context,Strings.four_hours,4,provider.hoursService==4?true:false,_selectHoursService)),
                    SizedBox(width: 25),
                    Expanded(child: itemSelectorHour(context,Strings.eight_hours,8,provider.hoursService==8?true:false,_selectHoursService)),
                  ],
                ),
              ),
              SizedBox(height: 25),
              Visibility(
                visible: provider.hoursService==0?false:true,
                child: FadeIn(
                  duration: Duration(milliseconds: 350),
                  delay: Duration(milliseconds: 100),
                  child: Padding(
                    padding: EdgeInsets.only(left: 30,right: 30),
                    child: Column(
                      children: [
                        checkServiceSameHour(provider.selectSameHour,_selectSameHourService),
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
                      padding: EdgeInsets.only(left: 30,right: 30),
                      child: Column(
                        children: [
                          labelText(context, Strings.hour_want_service, Strings.font_bold, Dimens.fontSize16, TextAlign.center, Alignment.center, CustomColors.blackText),
                          SizedBox(height: 15),
                          fieldSelectDropRangeTime(context, dropDownRangesTime()),
                          SizedBox(height: 30),
                        ],
                      ),
                    ),
                  )
              ),
              Container(
                margin: EdgeInsets.only(left: 30,right: 30),
                child: Row(
                  children: [
                    Expanded(child: btnCustom(context, _continueService, Strings.continue_tour, CustomColors.blueDark, CustomColors.blueDark, CustomColors.white, Strings.font_medium, Dimens.fontSize17, TextAlign.center, 10, false)),
                  ],
                ),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  /*Calendar select date service*/
  _calendar(){
    return Container(
      child: TableCalendar(
        locale: 'es_ES',
        calendarController: provider.calendarController,
        initialCalendarFormat: CalendarFormat.week,
        formatAnimation: FormatAnimation.slide,
        startDay: DateTime.now(),
        events: provider.selectedDays,
        //startDay: null,
        startingDayOfWeek: StartingDayOfWeek.monday,
        availableGestures: AvailableGestures.horizontalSwipe,
        daysOfWeekStyle: DaysOfWeekStyle(
          weekdayStyle: TextStyle(
            fontSize: Dimens.fontSize16,
            color: CustomColors.white,
            fontFamily: Strings.font_medium,
          ),
          weekendStyle: TextStyle(
            color: CustomColors.white,
            fontSize: Dimens.fontSize16,
            fontFamily: Strings.font_medium,
          ),
        ),
        calendarStyle: CalendarStyle(
          contentPadding: EdgeInsets.all(10),
          selectedColor: CustomColors.white.withOpacity(.5),
          selectedStyle: TextStyle(color: CustomColors.white,),
          weekendStyle: TextStyle(color: CustomColors.blueDark,fontFamily: Strings.font_book, fontSize: Dimens.fontSize16),
          todayColor: CustomColors.blue.withOpacity(.4),
          weekdayStyle: TextStyle(color: CustomColors.grayBorder,fontFamily: Strings.font_book, fontSize: Dimens.fontSize16),
          markersColor: CustomColors.grayBackground.withOpacity(.7),
          outsideDaysVisible: false,
          eventDayStyle: TextStyle(color: CustomColors.grayBorder,fontFamily: Strings.font_book, fontSize: Dimens.fontSize16),
        ),
        headerStyle: HeaderStyle(
            formatButtonVisible: false,
            formatButtonTextStyle: TextStyle().copyWith(color: Colors.white, fontSize: 15.0),
            formatButtonDecoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.0),
            ),
            centerHeaderTitle: true,
            titleTextStyle: TextStyle(
              fontSize: Dimens.fontSize17,
              fontFamily: Strings.font_bold,
              color: CustomColors.white,
            )
        ),
        onDaySelected: _onDaySelected,
      )
    );
  }

  /*Widget dropDown ranges time*/
  Widget dropDownRangesTime() {
    return DropdownButton(
        value: provider.rangeTimeSelect,
        items: provider.rangeTimes.map((item){
          return DropdownMenuItem(
            child: Text(
              item,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: Strings.font_book,
                  fontSize: Dimens.fontSize15,
                  color: CustomColors.blackText
              ),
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
              color: CustomColors.blackText.withOpacity(0.3)
          ),
        ),
        icon: Image(
          height: 35,
          width: 35,
          fit: BoxFit.cover,
          image: AssetImage('assets/images/ic_arrow_drop.png'),
        ),
        onChanged: (value) {
          provider.rangeTimeSelect = value;
        });
  }

  /*Expanded calendar*/
  _calendarExpanded(){
    if(provider.calendarController.calendarFormat==CalendarFormat.month){
      provider.updateFormatCalendar=CalendarFormat.week;
      viewCalendarComplete = false;
    }else{
      provider.updateFormatCalendar=CalendarFormat.month;
      viewCalendarComplete = true;
    }
  }

  /*Init view*/
  _initCreateService() async{
    await Future.delayed(Duration(milliseconds: 1250));
    dialogDefault(context, Strings.select_days_service, Strings.more_days_discount, Strings.accept, _functionDialogWelcome);
  }

  /*Select hours service*/
  _selectHoursService(int hours) {
    if(provider.selectedDays.isEmpty){
      functions.openSnackBarInfo(context, Strings.no_select_days_service, CustomColors.red, 'ic_sad.png');
    }else{
      provider.hoursService = hours;
      if(hours==4){
        provider.rangeTimeSelect = null;
        provider.rangeTimes = rangeTimes4Hours;
      }else if(hours==8){
        provider.rangeTimeSelect = null;
        provider.rangeTimes = rangeTimes8Hours;
      }
    }
  }

  /*Select same hour service*/
  _selectSameHourService() {
    provider.selectSameHour=!provider.selectSameHour;
    provider.rangeTimeSelect = null;
  }

  /*Function dialog select days*/
  _functionDialogWelcome() {Navigator.pop(context);}

  /*Select date*/
  void _onDaySelected(DateTime daySelect, List events, List events2) async{
    _events(daySelect);
  }

  /*Create list events*/
  _events(DateTime daySelect) {
    if(!provider.selectedDays.containsKey(daySelect)) {
      provider.addSelectedDays = daySelect;
    }else{
      provider.removeSelectedDays = daySelect;
      if(provider.selectedDays.isEmpty){
        provider.selectSameHour = false;
        provider.hoursService = 0;
        provider.rangeTimes = rangeTimes4Hours;
        provider.rangeTimeSelect = null;
      }
    }
  }

  /*Continue service*/
  _continueService() {
    validators.createServiceHouse(context, provider.selectedDays.isEmpty?false:true, provider.hoursService==0?false:true, _eventContinueService);
  }

  _eventContinueService() async {
    if(provider.selectSameHour){
      _openBookingSameHour();
    }else{
      _openBookingDifferentHour();
    }
  }

  /*Service in same hour*/
  _openBookingSameHour() {
    validators.createServiceHouseSameHour(context,  provider.rangeTimeSelect==null?false:true, _openViewBookingSameHour);
  }

  /*Open View BookingSameHour*/
  _openViewBookingSameHour() {
    functions.openBookingHomeSameHour(context);
  }

  /*Service in different hour*/
  _openBookingDifferentHour() {
  }

}