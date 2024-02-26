import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_range_time_service_VO.dart';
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

class BookingHomeSelectHourDayPage extends StatefulWidget {
  BookingHomeSelectHourDay createState() => BookingHomeSelectHourDay();
}
class BookingHomeSelectHourDay extends State<BookingHomeSelectHourDayPage>{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderBookings provider;
  late ProviderHome providerHome;
  final servicesBookings = new ServicesBookings();

  @override
  void initState() {
    provider = Provider.of<ProviderBookings>(this.context,listen: false);
    providerHome = Provider.of<ProviderHome>(this.context,listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.loadingView = true;
      provider.viewEmpty = false;
      provider.rangesServices =  [];
      provider.rangeServiceSelect = null;
    });
    _rangesTime();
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
              margin: EdgeInsets.only(top: 130),
              child: SingleChildScrollView(child: Column(
                children: [
                  _items()
                ],
              ),),
            ),
            /*Bar internet*/
            Align(
              alignment: Alignment.bottomCenter,
              child: SnackBarInternet(),
            ),
            /*App Bar*/
            appBarWithoutMenuSubtitleWithoutCurve(context,providerHome.serviceSelect?.name ?? Strings.house,(provider.typesServiceSelect?.serviceType?.name??"")),
          ],
        ),
      ),
    );
  }

  _items(){
    return FadeInDownBig(
      duration: Duration(milliseconds: 500),
      delay: Duration(milliseconds: 450),
      child: Container(
        color: CustomColors.white,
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
                _header(),
                Padding(
                  padding: EdgeInsets.only(left: 20, right: 20, bottom: 10),
                  child: Column(
                    children: [
                      SizedBox(height: 10),
                      labelText(context, Strings.duration_your_service, Strings.font_bold, Dimens.fontSize23, TextAlign.center, Alignment.center, CustomColors.blackText),
                      SizedBox(height: 10),
                      labelText(context, Strings.how_hours_service, Strings.font_bold, Dimens.fontSize16, TextAlign.center, Alignment.center, CustomColors.blackText),
                      SizedBox(height: 20),
                      provider.loadingView?listLoading(this.context, 10, itemLoadingRangeTime(this.context)):_listItems(),
                      SizedBox(height: 30),
                      Container(
                        margin: EdgeInsets.only(left: 25,right: 25),
                        child: Row(
                          children: [
                            Expanded(child: btnCustom(context, _addHour, Strings.accept, CustomColors.blueDark, CustomColors.blueDark, CustomColors.white, Strings.font_semiBold, Dimens.fontSize17, TextAlign.center, 10, false)),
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
    );
  }

  _header() {
    return FadeInDownBig(
      duration: Duration(milliseconds: 650),
      delay: Duration(milliseconds: 900),
      child: Container(
        width: MediaQuery.of(context).size.width,
        color: CustomColors.blue,
        child: Column(
          children: [
            FadeIn(
              duration: Duration(milliseconds: 650),
              delay: Duration(milliseconds: 1500),
              child: Container(
                margin: EdgeInsets.only(left: 35,right: 35),
                padding: EdgeInsets.only(top: 15,bottom: 15,left: 20,right: 20),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    color: CustomColors.blueBackgroundLight,
                    border: Border.all(color: CustomColors.white,width: 1)
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    labelText(context, Strings.date_your_service, Strings.font_bold, Dimens.fontSize19, TextAlign.center, Alignment.center, CustomColors.white),
                    SizedBox(height: 15),
                    labelText(context, utils.formatDate(provider.dayServiceDifferentHourSelect!.date.toString()), Strings.font_bold, Dimens.fontSize23, TextAlign.center, Alignment.center, CustomColors.white),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15),
            Container(
              height: 20,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  color: CustomColors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(21),topRight: Radius.circular(21))
              ),
            )
          ],
        ),
      ),
    );
  }

  _listItems() {
    return AnimationLimiter(
      child: ListView.builder(
        padding: EdgeInsets.all(0.0),
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: provider.rangesServices.length,
        scrollDirection: Axis.vertical,
        itemBuilder: (BuildContext context, int index){
          return AnimationConfiguration.staggeredList(
              position: index,
              delay: Duration(milliseconds: 250),
              duration: Duration(milliseconds: 700),
              child: SlideAnimation(
                verticalOffset: 50.0,
                curve: Curves.decelerate,
                child: FadeInAnimation(
                  child: itemRangeHour(context, provider.rangesServices[index], _addHourServiceDay)
                ),
              )
          );
        },
      ),
    );
  }


  /*Add hour to service day*/
  _addHourServiceDay(DataRangeTimeServiceInfoVO itemRange) {
    for(var item in provider.rangesServices){
      if(item.id==itemRange.id){
        item.select = true;
        provider.rangeServiceSelect = item;
      }else{
        item.select = false;
      }
    }
  }

  _addHour() async{
    if(provider.rangeServiceSelect!=null){
      for(var item in provider.daysServiceDifferentHour){
        if(item.date.toString()==provider.dayServiceDifferentHourSelect!.date.toString()){
          item.hour = (provider.rangeServiceSelect!.open!)+' - '+(provider.rangeServiceSelect!.close!);
          provider.updateHourDayServiceDifferentHour = item;
        }
      }
      await Future.delayed(Duration(milliseconds: 500));
      Navigator.pop(context);
    }else{
      functions.openSnackBarInfo(context, Strings.no_select_range_time, CustomColors.red, 'ic_sad.png');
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
    var request = await (servicesBookings.rangeTime(this.context, provider.typesServiceSelect!.id!.toString(), _eventTimeOutRangeTime));
    if(request!.hoursInitial![0].hours!=null){
      await Future.delayed(Duration(milliseconds: 500));
      for(var item in request.hoursInitial![0].hours!){provider.addRangeService = item;}
      provider.loadingView = false;
      provider.viewEmpty = false;
    }else{
      if(provider.rangesServices.length!=0){
        provider.viewEmpty = false;
        provider.loadingView = false;
      }else{
        provider.viewEmpty = true;
        provider.loadingView = false;
        provider.rangesServices=[];
      }
    }
  }

}