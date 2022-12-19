
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_service_date_different_hour.dart';
import 'package:toc_toc/src/Models/data_value_service_VO.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/Services/services_bookings.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/widgets_bookings.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';
import 'package:toc_toc/src/Utils/validators.dart';

class DetailGangPage extends StatefulWidget {
  @override
  _DetailGangPageState createState() => _DetailGangPageState();
}

class _DetailGangPageState extends State<DetailGangPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderHome providerHome;
  late ProviderBookings providerBookings;
  final servicesBookings = new ServicesBookings();
  @override
  void initState() {
    providerHome = Provider.of<ProviderHome>(this.context, listen: false);
    providerBookings =
        Provider.of<ProviderBookings>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      providerBookings.daysService = [];
      providerBookings.selectedDays!.entries
          .map((e) => providerBookings.addDayService = e.key)
          .toList();
      providerBookings.daysService.sort((dayA, dayB) => dayA!.compareTo(dayB!));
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
    providerHome = Provider.of<ProviderHome>(this.context);
    providerBookings = Provider.of<ProviderBookings>(this.context);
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
                  children: [_listDayService(),
                  _whatsappService(),
                  Visibility(
                    visible: providerHome.serviceSelect?.type != "gang",
                      child: _footer()),
                  Visibility(
                    visible: providerHome.serviceSelect?.type == "gang",
                      child: GestureDetector(
                        onTap: (){
                          _valueContinueCreateService();
                        },
                        child: Container(
                          width: double.infinity,
                          margin: EdgeInsets.symmetric(vertical: 30,horizontal: 40),
                          padding: EdgeInsets.symmetric(horizontal: 10,vertical: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.white),
                            color: CustomColors.blueBackground
                          ),
                          child: Text(
                            "Continuar",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.white,
                              fontFamily: Strings.font_medium
                            ),
                          ),
                        ),
                      )
                  )

                  ],
                ),
              ),
            ),
            /*App Bar*/
            appBarWithoutMenuSubtitle(
                context,
                providerHome.serviceSelect?.name ?? "",
                providerBookings.typesServiceSelect?.serviceType?.name ?? "")
          ],
        ),
      ),
    );
  }
  _footer(){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: FadeInUp(
          delay: Duration(milliseconds: 450),
          duration: Duration(milliseconds: 550),
          child: containerValuesService(
              context,
              providerBookings.valueService?.discount,
              providerBookings.valueService?.costBasic,
              providerBookings.valueService?.costTotal,
              _valueContinueCreateService)),
    );
  }
  _whatsappService(){
    return Container(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            containerCustomService(context, providerBookings.loadingView,
                providerBookings.whatsAppContact, _contactWhatsApp),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
  /*Write contact whatsapp*/
  _contactWhatsApp() {
    utils.openWhatsAppMessage(providerBookings.whatsAppContact!);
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
      providerBookings.loadingView = false;
      providerBookings.whatsAppContact = request.items![0].phoneNumber;
    } else {
      await Future.delayed(Duration(milliseconds: 500));
      providerBookings.loadingView = false;
      providerBookings.whatsAppContact = '';
    }
  }
  _eventTimeOutRangeTime() {
    _contactWhatsAppService();
  }
 _listDayService(){
   return Padding(
     padding: const EdgeInsets.only(left: 20, right: 20, top: 15),
     child: AnimationLimiter(
       child: ListView.builder(
         padding: EdgeInsets.all(0.0),
         physics: NeverScrollableScrollPhysics(),
         shrinkWrap: true,
         itemCount: providerBookings.selectedDays?.length ?? 0,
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
                             providerBookings.daysService[index].toString()),
                         (providerBookings.startHourGang.toString()+":00") ,
                         providerBookings.daysServiceDifferentHour[index],
                         providerBookings.daysService[index]!,
                         _removeDayService)),
               ));
         },
       ),
     ),
   );
 }
  /*Remove day service*/
  _removeDayService(DateTime day, DataServiceDateDifferentHour item) async {
    providerBookings.removeSelectedDays = day;
    providerBookings.removeDayService = day;
    providerBookings.removeDayServiceDifferentHour = item;
    if (providerBookings.daysService.isEmpty) {
      await Future.delayed(Duration(milliseconds: 300));
      Navigator.pop(context);
    }
    _calculateCostService();
  }
  /*Calculate value of service*/
  _calculateCostService() {
    double costBasic = double.parse(providerBookings.typesServiceSelect!.price!) *
        providerBookings.daysService.length;
    double discount = providerBookings.selectDiscount ?? 0 + providerBookings.percentFirstTime.toDouble();
    double costTotal = costBasic - ((discount) * costBasic);
    providerBookings.valueService = DataValueServiceVO(
        discount: (discount * costBasic).toString(),
        costBasic: costBasic.toString(),
        costTotal: costTotal.toString());
  }
  _initDays() {
    providerBookings.daysServiceDifferentHour = [];
    for (var item in providerBookings.daysService) {
      providerBookings.addDayServiceDifferentHour =
          DataServiceDateDifferentHour(date: item!, hour: '', select: false);
    }
  }
  _valueContinueCreateService(){
    validators.connectionStatus(context, _continueService);
  }
  _continueService(){
    providerBookings.type = "all";
    functions.openMyAddress(context, true);
  }
}

