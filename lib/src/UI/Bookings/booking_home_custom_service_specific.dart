import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_activities_service.dart';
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

class BookingHomeCustomSpecificServicePage extends StatefulWidget {
  BookingHomeCustomSpecificService createState() =>
      BookingHomeCustomSpecificService();
}

class BookingHomeCustomSpecificService
    extends State<BookingHomeCustomSpecificServicePage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderBookings provider;
  late ProviderHome providerHome;
  var _controllerCount = TextEditingController();
  final servicesBookings = new ServicesBookings();
  // the sum of selected activity
  int sum = 0;

  @override
  void initState() {
    provider = Provider.of<ProviderBookings>(this.context, listen: false);
    providerHome = Provider.of<ProviderHome>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.loadingViewPrimaryArea = true;
      provider.viewEmptyPrimaryArea = false;
      provider.summaryService = null;
      provider.summaryServices = [];
      _activityService();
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
            appBarWithoutMenuWithoutCurve(context, Strings.custom_your_service),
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
                        SizedBox(height: 23),
                        Container(
                          padding: EdgeInsets.only(
                              top: 5, bottom: 5, left: 7, right: 2),
                          decoration: BoxDecoration(
                              border:
                                  Border.all(color: CustomColors.borderBlue),
                              color: CustomColors.blueLight,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5))),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              labelText(
                                  context,
                                  "*",
                                  Strings.font_medium,
                                  Dimens.fontSize17,
                                  TextAlign.center,
                                  Alignment.center,
                                  CustomColors.blue),
                              Container(
                                width: MediaQuery.of(context).size.width * 0.8,
                                child: labelText(
                                    context,
                                    Strings.selectImage,
                                    Strings.font_medium,
                                    Dimens.fontSize16,
                                    TextAlign.center,
                                    Alignment.center,
                                    CustomColors.blackText),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 25),
                        provider.loadingViewPrimaryArea
                            ? gridViewLoading(this.context, 4, 0.9,
                                itemLoadingAreas(this.context))
                            : !provider.viewEmptyPrimaryArea
                                ? Column(
                                    children: [
                                      _listActivities(),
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

  _listActivities() {
    return Padding(
      padding: const EdgeInsets.only(left: 0, right: 0, top: 0),
      child: AnimationLimiter(
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 40,
              childAspectRatio: 0.52),
          padding: EdgeInsets.all(0.0),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: provider.activities?.length ?? 0,
          itemBuilder: (BuildContext context, int index) {
            return AnimationConfiguration.staggeredList(
                position: index,
                duration: const Duration(milliseconds: 100),
                child: SlideAnimation(
                  verticalOffset: 10.0,
                  curve: Curves.decelerate,
                  child: FadeInAnimation(
                      child: itemSpecificActivity(
                          context,
                          provider.activities![index],
                          provider.activities![index].id,
                          _openDetailActivity,
                          _selectActivity)),
                ));
          },
        ),
      ),
    );
  }

  /*View Detail Area Primary*/
  _openDetailActivity(ItemsActivity item) {
    provider.activitySelect = item;
    functions.openBookingDetailSpecificService(context);
  }

  /*Select Area*/
  _selectActivity(ItemsActivity item, int idItemActivity) {
    int temp = 0;
    for (var item in provider.activities!) {
      if (item.id == idItemActivity) {
        if (!(item.activity?.select ?? false)) {
          temp = sum + (item.activity?.hours ?? 0);
        } else {
          temp = sum - (item.activity?.hours ?? 0);
          print(temp);
        }
        if ((provider.typesServiceSelect?.serviceType?.hours ?? 0) >= temp) {
          item.activity!.select = !item.activity!.select;
          provider.activitySelect = item;
          if (item.activity?.select ?? false) {
            sum += provider.activitySelect?.activity?.hours ?? 0;
          } else {
            sum -= (provider.activitySelect?.activity?.hours ?? 0);
            print(sum);
          }
        } else {
          item.activity!.select = false;
          functions.openSnackBarInfo(context, Strings.warning_limit_hours,
              CustomColors.red, 'ic_sad.png');
        }
      } else {}
    }
    /*   for (var item in provider.activities!) {
      if (item.id == idItemActivity) {
        if (!(item.activity!.select)) {
          temp = sum +(provider.activitySelect?.activity?.hours??0);
        } else {
          temp = sum -(provider.activitySelect?.activity?.hours??0);
        }
        if((provider.typesServiceSelect?.serviceType?.hours ?? 0) >= temp){
          item.activity!.select = !item.activity!.select;
          provider.activitySelect = item;
          if(item.activity!.select){
            sum += provider.activitySelect?.activity?.hours??0;
          }else{
            sum -= provider.activitySelect?.activity?.hours??0;
          }
        }else{
          item.activity!.select = false;
          functions.openSnackBarInfo(context, Strings.warning_limit_hours,
              CustomColors.red, 'ic_sad.png');

        }

      }
    }*/
  }

  /*Continue creation service*/
  _continueCreateService() {
    _summaryService();
  }

  _eventContinueCreateService() async {
    provider.loadingBtn = false;
    functions.openBookingHomeSummarySpecificServiceConfirmation(context);
  }

  /*Summary service*/
  _summaryService() {
    provider.summaryService = null;
    provider.totalActivity = 0;

    provider.clearData();

    List<Activity?> activitySelected = [];
    for (var item in provider.activities!) {
      if (item.activity!.select) {
        activitySelected.add(item.activity);
        provider.totalActivity += (item.activity?.price ?? 0);
      }
    }
    if (activitySelected.length != 0) {
      print(provider.valueService?.costBasic);
      //value of total and cost basic of activities
      provider.valueService?.costBasic = ((provider.totalActivity)*(provider.daysService.length)).toString();
      provider.valueService?.discount = ((provider.discountActivity)*double.parse(provider.valueService?.costBasic??"0.0")).toString();
      provider.valueService?.costTotal =
          (double.parse(provider.valueService?.costBasic ?? "0") -
                      double.parse(provider.valueService?.discount ?? "0.0"))
              .toString();
      provider.summaryService = null;
      List<DataSummaryServiceActivityVO> activityService = [];
      activityService.add(DataSummaryServiceActivityVO(
          idTypeService: provider.typesServiceSelect!.id,
          nameTypeService: provider.typesServiceSelect!.serviceType!.name,
          date: utils.formatDate(provider
              .daysServiceDifferentHour[provider.summaryServices.length].date
              .toString()),
          activity: activitySelected));
      provider.summaryService = DataSummaryServiceVO(
          id: provider.summaryServices.length + 1,
          activityService: activityService);
    }
    validators.continueCustomSpecificService(
        context, provider.summaryService, _eventContinueCreateService);
  }

  /*Areas service*/
  _activityService() {

    validators.connectionStatus(context, _eventActivityService);
  }

  _eventActivityService() async {
    provider.activities!.clear();
    var request = await (servicesBookings.activityService(
        context,
        providerHome.serviceSelect?.id ?? 1,
        provider.typesServiceSelect?.id ?? 1));
    if (request != null) {
      provider.activities = [];
      for (var item in request) {
        provider.activities!.add(item);
        provider.loadingViewPrimaryArea = false;
      }
    }
  }
}
