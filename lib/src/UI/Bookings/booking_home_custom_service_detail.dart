import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_machines_VO.dart';
import 'package:toc_toc/src/Models/data_summary_service_VO.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/Services/services_bookings.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/widgets_bookings.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';
import 'package:transparent_image/transparent_image.dart';

class BookingHomeCustomServiceDetailPage extends StatefulWidget {
  BookingHomeCustomServiceDetail createState() =>
      BookingHomeCustomServiceDetail();
}

class BookingHomeCustomServiceDetail
    extends State<BookingHomeCustomServiceDetailPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderBookings provider;
  ProviderHome? providerHome;
  var _controllerComment = TextEditingController();
  var _commentFocus = FocusNode();
  final servicesBookings = new ServicesBookings();

  @override
  void initState() {
    provider = Provider.of<ProviderBookings>(this.context, listen: false);
    providerHome = Provider.of<ProviderHome>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) async {
      List<DataMachinesInfoVO>? mach =
          await servicesBookings.machineService(context);
      provider.machines = mach;
      provider.loadingView = true;
      _initView();
    });
    super.initState();
  }

  @override
  void dispose() {
    _controllerComment.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    provider = Provider.of<ProviderBookings>(this.context);
    providerHome = Provider.of<ProviderHome>(this.context);
    return WillPopScope(
      onWillPop: _backView,
      child: Scaffold(
        key: _scaffoldKey,
        body: Builder(
          builder: (context) {
            return _body(context);
          },
        ),
        backgroundColor: CustomColors.blue,
      ),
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
            /*App Bar*/
            appBarWithoutMenuSubtitleCustomFunction(
                context,
                Strings.custom_your_service,
                utils.formatDate(provider
                    .daysServiceDifferentHour[
                        provider.daysServiceDifferentHourCurrentIndex]
                    .date
                    .toString()),
                _backView),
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
                            Strings.your_area,
                            Strings.font_semiBold,
                            Dimens.fontSize23,
                            TextAlign.center,
                            Alignment.center,
                            CustomColors.blackText),
                        SizedBox(height: 10),
                        labelText(
                            context,
                            Strings.duration_you_service,
                            Strings.font_medium,
                            Dimens.fontSize17,
                            TextAlign.center,
                            Alignment.center,
                            CustomColors.blackText),
                        SizedBox(height: 10),
                        Container(
                          padding: EdgeInsets.only(
                              top: 12, bottom: 12, left: 15, right: 15),
                          decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)),
                              border:
                                  Border.all(color: CustomColors.grayBorder)),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image(
                                image: AssetImage(
                                    'assets/images/ic_check_select.png'),
                                fit: BoxFit.cover,
                                height: 20,
                                width: 20,
                              ),
                              SizedBox(width: 15),
                              labelText(
                                  context,
                                  provider.typesServiceSelect?.serviceType
                                          ?.name ??
                                      '',
                                  Strings.font_book,
                                  Dimens.fontSize19,
                                  TextAlign.center,
                                  Alignment.center,
                                  CustomColors.blackText),
                            ],
                          ),
                        ),
                        SizedBox(height: 10),
                        Divider(
                          color: CustomColors.grayBorder,
                          height: 1,
                        ),
                        SizedBox(height: 10),
                        labelText(
                            context,
                            Strings.description_service,
                            Strings.font_semiBold,
                            Dimens.fontSize17,
                            TextAlign.center,
                            Alignment.center,
                            CustomColors.blackText),
                        SizedBox(height: 10),
                        provider.loadingView
                            ? listLoading(this.context, 4,
                                itemLoadingAreasCustom(this.context))
                            : _listAreas(),
                        SizedBox(height: 10),
                      ],
                    ),
                  ),
                  Container(
                    height: 15,
                    width: MediaQuery.of(context).size.width,
                    decoration:
                        BoxDecoration(color: CustomColors.grayBackground),
                  ),
                  _footer()
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _listAreas() {
    return AnimationLimiter(
      child: ListView.builder(
        padding: EdgeInsets.all(0.0),
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: provider.summaryService!.services!.last.areas!.length,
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
                  child: itemAreaSummaryService(context,
                      provider.summaryService!.services!.last.areas![index]),
                ),
              ));
        },
      ),
    );
  }

  _footer() {
    var hasData;
    if (provider.machines != null) {
      hasData = true;
    }
    return Container(
      color: CustomColors.white,
      child: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, top: 30, bottom: 30),
        child: Column(
          children: [
            Container(
              child: Column(
                children: [
                  Text(Strings.addSteamMachine),
                  SizedBox(height: 20),
                  hasData
                      ? Column(
                          children: [
                            _listMachine(),
                            SizedBox(
                              height: 20,
                            )
                          ],
                        )
                      : Container(),
                ],
              ),
            ),
            SizedBox(height: 20),
            Container(
              child: Row(
                children: [
                  Image(
                    height: 20,
                    width: 20,
                    image: AssetImage('assets/images/ic_faq.png'),
                    fit: BoxFit.contain,
                  ),
                  SizedBox(width: 5),
                  Expanded(
                      child: labelText(
                          context,
                          Strings.comments_additional,
                          Strings.font_book,
                          Dimens.fontSize17,
                          TextAlign.start,
                          Alignment.centerLeft,
                          CustomColors.blackText)),
                  SizedBox(width: 5),
                  InkWell(
                    onTap: () async {
                      provider.addComment = !provider.addComment;
                    },
                    child: Container(
                      child: Image(
                        height: 20,
                        width: 40,
                        image: provider.addComment
                            ? AssetImage('assets/images/ic_activate.png')
                            : AssetImage('assets/images/ic_deactivate.png'),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Visibility(
                visible: provider.addComment ? true : false,
                child: textFieldBooking(context, textFieldComment(context))),
            SizedBox(height: provider.addComment ? 20 : 0),
            Container(
              margin: EdgeInsets.only(left: 30, right: 30),
              child: Row(
                children: [
                  Expanded(
                      child: btnCustom(
                          context,
                          _continueNextService,
                          Strings.next_service,
                          CustomColors.blue,
                          CustomColors.blue,
                          CustomColors.white,
                          Strings.font_semiBold,
                          Dimens.fontSize17,
                          TextAlign.center,
                          10,
                          false)),
                ],
              ),
            ),
            SizedBox(height: 25),
            labelTextOnTapUnderLine(
                context,
                Strings.config_routine_all_days,
                Strings.font_semiBold,
                Dimens.fontSize17,
                TextAlign.center,
                Alignment.center,
                CustomColors.blackText,
                _eventContinueCreateService),
          ],
        ),
      ),
    );
  }

  /* Machine Lists*/
  _listMachine() {
    return Padding(
      padding: const EdgeInsets.only(left: 0, right: 0, top: 0),
      child: AnimationLimiter(
        child: ListView.builder(
          padding: EdgeInsets.all(0.0),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: provider.machines?.length ?? 0,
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
                        child:
                            itemMachine(context, provider.machines![index]))));
          },
        ),
      ),
    );
  }

/*Item Machine*/
  itemMachine(BuildContext context, DataMachinesInfoVO? machine) {
    return Container(
      color: CustomColors.grayLightBackground.withOpacity(1),
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                    child: FadeInImage.memoryNetwork(
                      fit: BoxFit.fill,
                      placeholder: kTransparentImage,
                      image: machine?.photoUrl ??
                          "data:image/jpeg;base64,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",
                      height: 100,
                      width: 100,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(width: 10),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                Strings.price,
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize16,
                    color: CustomColors.blueDark,
                fontWeight: FontWeight.bold),
              ),
              Text(
                String.fromCharCodes(new Runes('\u0024'))+machine!.price.toString(),
                style: TextStyle(
                    fontFamily: Strings.font_bold,
                    fontSize: Dimens.fontSize20,
                    color: CustomColors.blue,
                    fontWeight: FontWeight.bold),
              ),
              Container(
                padding: EdgeInsets.only(top: 5,bottom: 5,left: 7,right: 2),
                decoration: BoxDecoration(
                    color: CustomColors.blue,
                    borderRadius: BorderRadius.all(Radius.circular(5))
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      Strings.view_more,
                      textAlign: TextAlign.start,
                      maxLines: 1,
                      style: TextStyle(
                          fontFamily: Strings.font_book,
                          fontSize: Dimens.fontSize14,
                          color: CustomColors.white
                      ),
                    ),
                    SizedBox(width: 5),
                    Image(image: AssetImage('assets/images/ic_arrow_next.png'),width: 20,height: 20,fit: BoxFit.cover,),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(width: 10),
          Column(
            children: [
              Container(
                child: Row(
                  children: [
                    Text(
                      Strings.add,
                      style: TextStyle(
                          fontFamily: Strings.font_light,
                          fontSize: Dimens.fontSize13,
                          color: CustomColors.grayText),
                    ),
                    Image(
                      image: AssetImage('assets/images/ic_add.png'),
                    )
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  /*Init view*/
  _initView() async {
    await Future.delayed(Duration(milliseconds: 1500));
    provider.loadingView = false;
  }

  /*Function back view*/
  Future<bool> _backView() async {
    if (provider.summaryServices.length != 0) {
      provider.summaryServices.removeLast();
    }
    await Future.delayed(Duration(milliseconds: 500));
    Navigator.pop(context);
    return true;
  }

  /*Widget text field comment*/
  Widget textFieldComment(BuildContext context) {
    return TextFormField(
      controller: _controllerComment,
      inputFormatters: <TextInputFormatter>[
        LengthLimitingTextInputFormatter(100),
      ],
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(10),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: '',
          hintStyle: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize17,
              color: CustomColors.blackText)),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize17,
          color: CustomColors.blackText),
      maxLines: null,
      maxLength: 100,
      textAlign: TextAlign.start,
      onChanged: (String value) {
        String result;
        result = value;
        if (result.length > 100) {
          result = result.substring(0, 100);
          _controllerComment.text = result;
          _controllerComment.selection =
              TextSelection.fromPosition(TextPosition(offset: result.length));
        }
      },
      textCapitalization: TextCapitalization.sentences,
      keyboardType: TextInputType.text,
      focusNode: _commentFocus,
    );
  }

  /*Continue next service*/
  _continueNextService() async {
    provider.summaryService = DataSummaryServiceVO(
        id: provider.summaryService!.id,
        services: provider.summaryService!.services,
        comment: _controllerComment.text);
    provider.addSummaryServices = provider.summaryService;
    await Future.delayed(Duration(milliseconds: 600));
    Navigator.of(context).pop({'update': true});
  }

  _eventContinueCreateService() {}
}
