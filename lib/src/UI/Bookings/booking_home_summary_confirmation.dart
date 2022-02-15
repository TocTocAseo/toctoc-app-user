import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_value_service_VO.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/widgets_bookings.dart';
import 'package:toc_toc/src/UI/MyAddress/Widgets/widgets_my_address.dart';
import 'package:toc_toc/src/UI/Widgets/snack_bar_internet.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';

class BookingHomeSummaryConfirmationPage extends StatefulWidget {
  _BookingHomeSummaryConfirmationPageState createState() =>
      _BookingHomeSummaryConfirmationPageState();
}

class _BookingHomeSummaryConfirmationPageState
    extends State<BookingHomeSummaryConfirmationPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderBookings provider;
  late ProviderHome providerHome;

  @override
  void initState() {
    provider = Provider.of<ProviderBookings>(this.context, listen: false);
    providerHome = Provider.of<ProviderHome>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) async {
      provider.daysService = [];
      provider.selectedDays!.entries
          .map((e) => provider.addDayService = e.key)
          .toList();
      provider.daysService.sort((dayA, dayB) => dayA!.compareTo(dayB!));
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
              provider.typesServiceSelect?.serviceType?.name ?? ""),
        ],
      ),
    ));
  }

  _items() {
    return FadeInDown(
        duration: Duration(milliseconds: 500),
        delay: Duration(milliseconds: 450),
        child: Container(
          color: CustomColors.white,
          child: Padding(
            padding: EdgeInsets.only(left: 20, right: 20, bottom: 0),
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
                      SizedBox(height: 20),
                      containerCustomService(context, provider.loadingView,
                          provider.whatsAppContact, _contactWhatsApp),
                     /* labelText(
                          context,
                          Strings.extra_benefits,
                          Strings.font_bold,
                          Dimens.fontSize17,
                          TextAlign.center,
                          Alignment.center,
                          CustomColors.black),*/
                      Visibility(
                        visible: provider.gift != null,
                        child: labelText(
                            context,
                            Strings.select_extra_benefits,
                            Strings.font_book,
                            Dimens.fontSize16,
                            TextAlign.center,
                            Alignment.center,
                            CustomColors.blackText),
                      ),
                      Divider(
                        color: CustomColors.grayBorder,
                        height: 25,
                      ),
                      SizedBox(height: 10),
                      /*Benefits selected*/
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Image(
                            height: 20,
                            width: 20,
                            fit: BoxFit.cover,
                            image:
                                AssetImage('assets/images/ic_star_select.png'),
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
                      SizedBox(height: 20),
                      FadeInUp(
                          delay: Duration(milliseconds: 450),
                          duration: Duration(milliseconds: 550),
                          child: containerValuesService(
                              context,
                              provider.valueService?.discount,
                              provider.valueService?.costBasic,
                              provider.valueService?.costTotal,
                              _continueCreateService))
                    ]),
              ),
            ),
          ),
        ));
  }

  /*show benefit*/
  _benefit() {
    switch (provider.gift?.giftProperties?.giftType ?? "") {
      case "machine":
        String text = provider.gift?.giftProperties?.machine?.name ?? "";
        return text;
      case "discount":
        String text = "Descuento de " +
            (((provider.gift?.giftProperties?.discountPercent ?? 0) * 100))
                .toStringAsFixed(0) +
            "%";
        return text;
      case "reinforcement":
        String text = "Refuerzo de " +
            (provider.gift?.giftProperties?.hours ?? 0).toString() +
            " horas ";
        return text;
      default:
        {
          return "";
        }
    }
  }

/*List days selected*/
  _listDaysService() {
    return Padding(
      padding: const EdgeInsets.only(left: 0, right: 0, top: 15),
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
                    child: itemDayServiceSummaryBookingConfirmation(
                        context,
                        utils
                            .formatDate(provider.daysService[index].toString()),
                        (provider.rangeServiceSelect!.open!) +
                            ' - ' +
                            (provider.rangeServiceSelect!.close!),
                        provider.daysServiceDifferentHour[index],
                        provider.daysService[index]!)),
              ),
            );
          },
        ),
      ),
    );
  }

  /*Write contact whatsapp*/
  _contactWhatsApp() {
    utils.openWhatsAppMessage(provider.whatsAppContact!);
  }
 _continueCreateService() {
    if(providerHome.serviceSelect!.name== "Servicios especificos"){
      functions.openBookingHomeCustomServiceSpecific(context);
    }else{
      functions.openBookingHomeCustomService(context);
    }
  }
}


