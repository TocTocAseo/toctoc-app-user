import 'dart:convert';
import 'dart:math';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:toc_toc/src/Models/data_dates.dart';
import 'package:toc_toc/src/Models/data_professionals_VO.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/Providers/provider_my_address.dart';
import 'package:toc_toc/src/Providers/provider_onboarding.dart';
import 'package:toc_toc/src/Providers/provider_professionals.dart';
import 'package:toc_toc/src/Services/services_profesional.dart';
import 'package:toc_toc/src/UI/Professionals/Widgets/widgets_professionals.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/validators.dart';

class ProfessionalsPage extends StatefulWidget {
  Professionals createState() => Professionals();
}

class Professionals extends State<ProfessionalsPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderProfessionals provider;
  late ProviderBookings providerDate;
  late ProviderMyAddress providerAddress;
  late ProviderHome providerHome;
  late ProviderOnboarding providerOnboarding;
  final preferencesUser = PreferencesUser();
  final servicesProfessionals = new ServicesProfessional();
  var _controllerSearch = TextEditingController();
  var _searchFocus = FocusNode();
  List<DataServiceProfessionalInfoVO?> professionals = [];
  RefreshController refreshController =
      RefreshController(initialRefresh: false);
  //temp
  String type = 'all';
  @override
  void initState() {
    providerOnboarding =
        Provider.of<ProviderOnboarding>(this.context, listen: false);
    providerAddress =
        Provider.of<ProviderMyAddress>(this.context, listen: false);
    provider = Provider.of<ProviderProfessionals>(this.context, listen: false);
    providerHome = Provider.of<ProviderHome>(this.context, listen: false);
    providerDate = Provider.of<ProviderBookings>(context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.loadingView = true;
      provider.viewEmpty = true;
      provider.loadingBtn = false;
      provider.professionals = [];
      _services();
    });
    super.initState();
  }

  _services() {
    validators.connectionStatus(context, _eventService);
  }

  int _getDayId(DateTime date){
    var weekday = DateFormat("EEEE").format(date);
    var dayId = 0;

    switch(weekday.toLowerCase()){
      case 'monday':
        dayId = 1;
        break;
      case 'tuesday':
        dayId = 2;
        break;
      case 'wednesday':
        dayId = 3;
        break;
      case 'thursday':
        dayId = 4;
        break;
      case 'friday':
        dayId = 5;
        break;
      case 'saturday':
        dayId = 6;
        break;
      case 'sunday':
        dayId = 7;
        break;
    }
    print("DayId ${dayId}");
    return dayId;
  }

  _eventService() async {
    print(providerDate.type);
    List<DataDates> listDates = [];

    if(providerHome.serviceSelect?.type == "gang"){
      providerDate.daysServiceDifferentHour.forEach((value) {

        DataDates data = DataDates(
            date: value.date,
            day: _getDayId(value.date).toString(),
            startHour: providerDate.startHourGang.toString(),
            endtHour: "0");
        listDates.add(data);
      });
    }else{
      providerDate.daysServiceDifferentHour.forEach((value) {
        print("el dia id es ${DateFormat("EEEE").format(value.date)}");
        var tempArryHour = value.hour?.split("-");
        var startHourtemp = tempArryHour![0].split(":");
        var startHour = startHourtemp[0];
        var endtHourTemp = tempArryHour[1].split(":");
        var endtHour = endtHourTemp[0];

        DataDates data = DataDates(
            date: value.date,
            day: _getDayId(value.date).toString(),
            startHour: startHour,
            endtHour: endtHour);
        listDates.add(data);
      });
    }
    List<DataServiceProfessionalInfoVO>? request =
        await servicesProfessionals.services(
            context,
            providerAddress.addressSelect?.city?.id ?? 0,
            //providerAddress.citySelect?.id ?? 0,
            providerDate.type,
            listDates,
            _controllerSearch.text);
    if (request != null) {
      provider.professionals = request;
      provider.viewEmpty = false;
      provider.loadingView = false;
    } else {
      functions.openSnackBarInfo(
          context, Strings.message_time_out, CustomColors.red, 'ic_sad.png');
    }
  }

  @override
  void dispose() {
    refreshController.dispose();
    _controllerSearch.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
    provider = Provider.of<ProviderProfessionals>(this.context);
    return Scaffold(
      key: _scaffoldKey,
      drawer: Theme(
          data: Theme.of(context).copyWith(
            canvasColor: Colors.transparent,
          ),
          child: MenuDrawer()),
      body: Builder(
        builder: (context) {
          return _body(context);
        },
      ),
      resizeToAvoidBottomInset: false,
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
            provider.viewEmpty
                ? Center(
                    child: containerEmpty(
                        context,
                        'assets/images/ic_empty_notifications.png',
                        Strings.professionals_empty,
                        Strings.professionals_empty_msg))
                : Container(
                    margin: EdgeInsets.only(top: 140),
                    child: SmartRefresher(
                      enablePullDown: true,
                      enablePullUp: false,
                      footer: ClassicFooter(
                        loadingText: 'Cargando...',
                        textStyle: TextStyle(
                            fontFamily: Strings.font_book,
                            fontSize: Dimens.fontSize17,
                            color: CustomColors.blue),
                      ),
                      header: MaterialClassicHeader(
                        color: CustomColors.white,
                        backgroundColor: CustomColors.blue,
                      ),
                      physics: BouncingScrollPhysics(),
                      controller: refreshController,
                      onRefresh: _onRefresh,
                      onLoading: _onLoading,
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10, right: 10),
                          child: provider.loadingView
                              ? listLoading(
                                  this.context,
                                  provider.professionals.length,
                                  itemLoadingProfessionals(this.context))
                              : _listItems(),
                        ),
                      ),
                    ),
                  ),
            /*Footer option*/
            Align(
              alignment: Alignment.bottomCenter,
              child: provider.viewEmpty ? Container() : _footer(),
            ),
            /*App Bar*/
            appBarWithoutMenuAndSearchBox(
                context, Strings.select_professionals, _search()),
          ],
        ),
      ),
    );
  }

  _listItems() {
    return AnimationLimiter(
      child: ListView.builder(
        padding: EdgeInsets.only(
            top: 20,
            bottom: provider.professionalSelect == null ? 65 : 125,
            left: 10,
            right: 10),
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: provider.professionals.length,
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
                  child: itemProfessional(
                      context,
                      (provider.professionals[index]?.id??"")==(provider.professionalSelect?.id??""),
                      provider.professionals[index],
                      _openDetailProfessional,
                      _selectProfessional),
                ),
              ));
        },
      ),
    );
  }

  _footer() {
    return FadeInUp(
      delay: Duration(milliseconds: 300),
      duration: Duration(milliseconds: 500),
      child: Container(
        height: provider.professionalSelect == null ? 75 : 120,
        padding: EdgeInsets.only(left: 40, right: 40, bottom: 15),
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: CustomColors.gradientWhite),
        ),
        child: Column(
          children: [
            /*Btn next*/
            Visibility(
              visible: provider.professionalSelect == null ? false : true,
              child: Row(
                children: [
                  Expanded(
                      child: btnCustom(
                          context,
                          _continueService,
                          Strings.next,
                          CustomColors.blueDark,
                          CustomColors.blueDark,
                          CustomColors.white,
                          Strings.font_semiBold,
                          Dimens.fontSize19,
                          TextAlign.center,
                          20,
                          false)),
                ],
              ),
            ),
            SizedBox(height: 10),
            /*Btn select automatic*/
            Row(
              children: [
                Expanded(
                    child: btnCustom(
                        context,
                        _selectAutomaticProfessional,
                        //_eventService,
                        Strings.select_automatic,
                        CustomColors.blue,
                        CustomColors.blue,
                        CustomColors.white,
                        Strings.font_semiBold,
                        Dimens.fontSize16,
                        TextAlign.center,
                        20,
                        provider.loadingBtn)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  _search() {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.only(left: 10, right: 10, top: 0, bottom: 0),
      decoration: BoxDecoration(
        color: CustomColors.white,
        borderRadius: BorderRadius.all(Radius.circular(5)),
      ),
      child: Row(
        children: [
          Expanded(child: textFieldSearch()),
          SizedBox(width: 5),
          InkWell(
              onTap: () {
                if (_controllerSearch.text.length >= 0) {
                  _services();
                }
              },
              child: Image(
                image: AssetImage('assets/images/ic_search.png'),
                width: 25,
                height: 25,
                fit: BoxFit.cover,
              ))
        ],
      ),
    );
  }

  /*Widget text field search*/
  Widget textFieldSearch() {
    return TextFormField(
      controller: _controllerSearch,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: Strings.search,
          hintStyle: TextStyle(
              fontFamily: Strings.font_light,
              fontSize: Dimens.fontSize17,
              color: CustomColors.grayText)),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize17,
          color: CustomColors.blackText),
      onEditingComplete: () {
        _searchProfessional();
        FocusScope.of(context).requestFocus(new FocusNode());
      },
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.search,
      textCapitalization: TextCapitalization.sentences,
      focusNode: _searchFocus,
    );
  }

  /*Update view*/
  _updateView() async {
    await Future.delayed(Duration(milliseconds: 350));
    _controllerSearch.text = '';
    provider.professionalSelect = null;
    provider.viewEmpty = false;
    provider.loadingView = true;
    provider.professionals = [];
    _services();
  }

  /*View detail professional*/
  _openDetailProfessional(DataServiceProfessionalInfoVO? itemProfessional) {
    //functions.openBookingHome(context);
    provider.professionalSelect = itemProfessional;
    functions.openDetailProfessional(context);
  }

  /*Refresh list*/
  void _onRefresh() async {
    await Future.delayed(Duration(milliseconds: 1000));
    _controllerSearch.text = '';
    provider.professionalSelect = null;
    provider.viewEmpty = false;
    provider.loadingView = true;
    provider.professionals = [];
    _services();
    refreshController.refreshCompleted();
  }

  /*Refresh list loading*/
  void _onLoading() async {
    await Future.delayed(Duration(milliseconds: 1000));
    if (mounted)
      //if(provider.services.length == (provider.page+1)*limit){
      //provider.page = provider.page + 1;
      //_services();
      refreshController.loadComplete();
    //}
  }

  /*Select professional*/
  _selectProfessional(DataServiceProfessionalInfoVO? itemProfessional) {
    provider.professionalSelect = itemProfessional;
  }

  /*Next passed*/
  _continueService() {
    validators.selectProfessional(
        context, provider.professionalSelect, _eventContinueService);
  }

  /*Next passed*/
  _eventContinueService() {
    functions.openProfessionalSelected(context, _updateView);
  }

  /*Select automatic professional*/
  _selectAutomaticProfessional() {
    Random random = new Random();
    int randomNumber = random.nextInt(provider.professionals.length);
    provider.professionalSelect = provider.professionals[randomNumber];
  }

  /*Search professional*/
  _searchProfessional() {
    if (_controllerSearch.text.length > 0) {
      List<DataServiceProfessionalInfoVO?> professionalsTemp = [];
      for (var item in professionals) {
        if (validators.filterNameProfessional(
            "item.name!", _controllerSearch.text)) {
          professionalsTemp.add(item);
        }
      }
      provider.professionals = professionalsTemp;
      print(provider.professionals);
    }
  }
}
