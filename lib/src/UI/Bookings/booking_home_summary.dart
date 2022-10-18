import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_gifts.dart';
import 'package:toc_toc/src/Models/data_service_date_different_hour.dart';
import 'package:toc_toc/src/Models/data_value_service_VO.dart';
import 'package:toc_toc/src/Models/first_time/first_time.dart';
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
import 'package:toc_toc/src/Utils/validators.dart';

class BookingHomeSummaryPage extends StatefulWidget {
  BookingHomeSummary createState() => BookingHomeSummary();
}

class BookingHomeSummary extends State<BookingHomeSummaryPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderBookings provider;
  late ProviderHome providerHome;
  late ProviderBookings providerBookings;
  final servicesBookings = new ServicesBookings();

  @override
  void initState() {
    provider = Provider.of<ProviderBookings>(this.context, listen: false);
    providerHome = Provider.of<ProviderHome>(this.context, listen: false);
    providerBookings = Provider.of<ProviderBookings>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) async {
      List<ItemsGift>? list = await servicesBookings.giftService(
          context,
          provider.selectedDays!.length.toString(),
          (providerHome.serviceSelect?.id ?? 0).toString()).then((value) async {
           FirstTime? discountFirstTime = await servicesBookings.fistBuild();

      if(discountFirstTime?.first == 0) {
          value?.removeWhere((element) => element.giftProperties!.giftType == "discount");
          provider.giftList = value;
        }else{
          provider.giftList = value;
        }

          ///  print("hhh");
      });




      provider.daysService = [];
      provider.selectedDays!.entries
          .map((e) => provider.addDayService = e.key)
          .toList();
      provider.daysService.sort((dayA, dayB) => dayA!.compareTo(dayB!));
      provider.whatsAppContact = '';
      provider.loadingView = true;
      provider.gift = null;
      provider.selectDiscount = null;
      providerBookings.addMachine = false;
      _initDays();
      _calculateCostService();
      _contactWhatsAppService();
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
            appBarWithoutMenuSubtitle(
                context,
                providerHome.serviceSelect?.name ?? "",
                provider.typesServiceSelect?.serviceType?.name ?? ""),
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
                  SizedBox(height: 20),
                /*  labelText(
                      context,
                      Strings.extra_benefits,
                      Strings.font_bold,
                      Dimens.fontSize17,
                      TextAlign.center,
                      Alignment.center,
                      CustomColors.black),*/
                  Visibility(
                     visible: (provider.giftList?.length?? 0) != 0,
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
                  _listBenefits(),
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
                      child: itemDayServiceSummaryBooking(
                          context,
                          utils.formatDate(
                              provider.daysService[index].toString()),
                          (provider.rangeServiceSelect!.open!) +
                              ' - ' +
                              (provider.rangeServiceSelect!.close!),
                          provider.daysServiceDifferentHour[index],
                          provider.daysService[index]!,
                          _removeDayService)),
                ));
          },
        ),
      ),
    );
  }

  _listBenefits() {
    return Padding(
      padding: const EdgeInsets.only(left: 0, right: 0, top: 0),
      child: AnimationLimiter(
        child: ListView.builder(
          padding: EdgeInsets.all(0.0),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: provider.giftList?.length ?? 0,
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
                      child: itemBenefits(
                          context, provider.giftList![index], _selectBenefit)),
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

  /*Calculate value of service*/
  _calculateCostService()async {

    FirstTime? discountFirstTime = await servicesBookings.fistBuild();
    double discount = 0.0;
    provider.percentFirstTime = 0;

    if(discountFirstTime?.first == 0){
      //provider.giftList?.removeWhere((element) => element.giftProperties!.giftType == "discount");
      provider.selectDiscount = 0;
      providerBookings.discountFirstTime = discountFirstTime?.discount?[0].discountPercent??0;
      discount = ((discountFirstTime?.discount?[0].discountPercent??0).toDouble())/100;
      provider.percentFirstTime = discountFirstTime?.discount?[0].discountPercent??0;


    }
    double costBasic;
    if(providerHome.serviceSelect!.name== "Servicios especificos"){
      costBasic = 0.0;
    }else{
      costBasic = double.parse(provider.typesServiceSelect!.price!) *
          provider.daysService.length;
    }

    discount = discount + (provider.selectDiscount ?? 0);
    providerBookings.discountActivity = discount;
    double costTotal = costBasic - ((discount) * costBasic);
    provider.valueService = DataValueServiceVO(
        discount: (discount * costBasic).toString(),
        costBasic: costBasic.toString(),
        costTotal: costTotal.toString());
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
    _calculateCostService();
  }

  /*Write contact whatsapp*/
  _contactWhatsApp() {
    utils.openWhatsAppMessage(provider.whatsAppContact!);
  }

  /*Select benefit*/
  _selectBenefit(ItemsGift? itemBenefit) async {
    for (var item in provider.giftList ?? []) {
      if (item.id == itemBenefit!.id) {
        item.select = true;
        if (itemBenefit.giftProperties!.giftType == "discount") {
          provider.selectDiscount = item.giftProperties!.discountPercent;
        } else {
          provider.selectDiscount = 0;
        }
        provider.gift = item;
      } else {
        item.select = false;
      }
    }
    _calculateCostService();
  }

  /*Continue creation service*/
  _continueCreateService() {
      if(providerHome.serviceSelect!.name== "Servicios especificos" || providerHome.serviceSelect!.type == "puntuales"){
        functions.openBookingHomeCustomServiceSpecific(context);
      }else{
        functions.openBookingHomeCustomService(context);
      }
     // functions.openBookingHomeSummaryConfirmation(context);
     /*else {
      functions.openSnackBarInfo(context, Strings.verification_benefit,
          CustomColors.red, 'ic_sad.png');
    }*/
  }

  _eventTimeOutRangeTime() {
    _contactWhatsAppService();
  }

  /*Contact WhatsApp Service*/
  _contactWhatsAppService() {
    validators.connectionStatus(context, _eventContactWhatsAppService);
  }

  _eventContactWhatsAppService() async {
    var request = await (servicesBookings.whatsAppService(
        context, _eventTimeOutRangeTime));
    if (request!.items != null) {
      await Future.delayed(Duration(milliseconds: 500));
      provider.loadingView = false;
      provider.whatsAppContact = request.items![0].phoneNumber;
    } else {
      await Future.delayed(Duration(milliseconds: 500));
      provider.loadingView = false;
      provider.whatsAppContact = '';
    }
  }
}
