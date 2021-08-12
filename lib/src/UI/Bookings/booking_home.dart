import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:toc_toc/src/Models/data_events_calendar.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/snack_bar_internet.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class BookingHomePage extends StatefulWidget {
  BookingHome createState() => BookingHome();
}
class BookingHome extends State<BookingHomePage>{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  ProviderBookings provider;
  Map<DateTime, List<Event>> selectedEvents;

  @override
  void initState() {
    provider = Provider.of<ProviderBookings>(this.context,listen: false);

    selectedEvents = {};
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.updateFormatCalendar=CalendarFormat.week;
      provider.loadingView = true;
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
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
                          image: provider.calendarController.calendarFormat==CalendarFormat.month?AssetImage('assets/images/ic_arrow_bubble_down.png'):AssetImage('assets/images/ic_arrow_bubble.png'),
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
              SizedBox(height: 25),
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
        startDay: DateTime.now().add(Duration(days: 1)),
        events: selectedEvents,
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

  /*Expanded calendar*/
  _calendarExpanded(){
    if(provider.calendarController.calendarFormat==CalendarFormat.month){
      provider.updateFormatCalendar=CalendarFormat.week;
    }else{
      provider.updateFormatCalendar=CalendarFormat.month;
    }
  }

  /*Select date*/
  void _onDaySelected(DateTime daySelect, List events, List events2) async{
    _events(daySelect);
  }

  /*Create list events*/
  _events(DateTime daySelect) {
    List<Event> eventss = [Event(title: 'Evento1')];
    if(!selectedEvents.containsKey(daySelect)) {
      selectedEvents.addAll({daySelect:eventss});
    }else{
      selectedEvents.remove(daySelect);
    }
  }
}