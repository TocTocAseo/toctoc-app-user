import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_service_date_different_hour.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/Services/services_bookings.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/widgets_bookings.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/snack_bar_internet.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';

class BookingHomeSameHourPage extends StatefulWidget {
  BookingHomeSameHour createState() => BookingHomeSameHour();
}

class BookingHomeSameHour extends State<BookingHomeSameHourPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderBookings provider;
  late ProviderHome  providerHome;
  final servicesBookings = new ServicesBookings();

  @override
  void initState() {
    Duration(milliseconds: 500);
    provider = Provider.of<ProviderBookings>(this.context, listen: false);
    providerHome = Provider.of<ProviderHome>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.daysService = [];
      provider.selectedDays!.entries
          .map((e) => provider.addDayService = e.key)
          .toList();
      provider.daysService.sort((dayA, dayB) => dayA!.compareTo(dayB!));
      _initDays();
    });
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
              margin: EdgeInsets.only(top: 130),
              child: SingleChildScrollView(
                child: Column(
                  children: [_items()],
                ),
              ),
            ),
            /*Bar internet*/
            Align(
              alignment: Alignment.bottomCenter,
              child: SnackBarInternet(),
            ),
            /*App Bar*/
            appBarWithoutMenuSubtitle(context, providerHome.serviceSelect?.name??"",
                provider.typesServiceSelect?.serviceType?.name ?? ''),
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
          padding: EdgeInsets.only(left: 10, right: 10, bottom: 10),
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
                  SizedBox(height: 10),
                  labelText(
                      context,
                      Strings.days_services,
                      Strings.font_bold,
                      Dimens.fontSize16,
                      TextAlign.center,
                      Alignment.center,
                      CustomColors.blackText),
                  SizedBox(height: 15),
                  _listDaysService(),
                  SizedBox(height: 30),
                  Container(
                    margin: EdgeInsets.only(left: 25, right: 25),
                    child: Row(
                      children: [
                        Expanded(
                            child: btnCustom(
                                context,
                                _openViewSummaryService,
                                Strings.continue_tour,
                                CustomColors.blueDark,
                                CustomColors.blueDark,
                                CustomColors.white,
                                Strings.font_semiBold,
                                Dimens.fontSize17,
                                TextAlign.center,
                                10,
                                false)),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _listDaysService() {
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 15, top: 15),
      child: AnimationLimiter(
        child: ListView.builder(
          padding: EdgeInsets.all(0.0),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: provider.selectedDays?.length ?? 0,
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
                      child: itemDayServiceSameHour(
                          context,
                          utils.formatDate(
                              provider.daysService[index]!.toString()),
                          (provider.rangeServiceSelect!.open!) +
                              ' - ' +
                              (provider.rangeServiceSelect!.close!),
                          provider.daysServiceDifferentHour[index],
                          provider.daysService[index],
                          _removeDayService)),
                ));
          },
        ),
      ),
    );
  }

  _initDays() {
    provider.daysServiceDifferentHour = [];
    for (var item in provider.daysService) {
      provider.addDayServiceDifferentHour = DataServiceDateDifferentHour(
          date: item!,
          hour: (provider.rangeServiceSelect!.open!) +
              ' - ' +
              (provider.rangeServiceSelect!.close!),
          select: false);
    }
  }

  /*Remove day service*/
  _removeDayService(DateTime day, DataServiceDateDifferentHour item) async {
    provider.removeSelectedDays = day;
    provider.removeDayService = day;
    provider.removeDayServiceDifferentHour = item;
    if (provider.daysService.isEmpty) {
      await Future.delayed(Duration(milliseconds: 300));
      Navigator.pop(context);
    }
  }

  /*View summary service*/
  _openViewSummaryService() {
    functions.openBookingHomeSummary(context);
  }
}
