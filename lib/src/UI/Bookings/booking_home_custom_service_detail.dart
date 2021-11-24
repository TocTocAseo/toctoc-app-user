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
import 'package:toc_toc/src/UI/Widgets/dialog_default.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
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
  var hasData;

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
    if (provider.machines != null) {
      hasData = true;
    }
    return Container(
      color: CustomColors.white,
      child: Padding(
        padding: EdgeInsets.only(top: 30, bottom: 30),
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
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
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
                child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child:
                        textFieldBooking(context, textFieldComment(context)))),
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
                        child: itemMachine(context, provider.machines![index]))));
          },
        ),
      ),
    );
  }

  Widget itemMachine(BuildContext context, DataMachinesInfoVO? machine) {
    return Container(
      color: CustomColors.grayLightBackground.withOpacity(1),
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          /*Image*/
          Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 5),
                child: Row(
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
                            'assets/images/img_logo_toctoc.png',
                        imageErrorBuilder: (BuildContext context,
                            Object exception, StackTrace? stackTrace) {
                          return Image(
                            width: (MediaQuery.of(context).size.width)*0.2,
                            image:
                                AssetImage('assets/images/img_logo_toctoc.png'),
                          );
                        },
                        height: 100,
                        width: 100,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(width: 10),
          /*Price and button detail*/
          Container(
            padding: EdgeInsets.symmetric(vertical: 5),
            child: Column(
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
                  String.fromCharCodes(new Runes('\u0024')) +
                      utils.formatMoney(machine!.price ?? 0).toString(),
                  style: TextStyle(
                      fontFamily: Strings.font_bold,
                      fontSize: Dimens.fontSize20,
                      color: CustomColors.blue,
                      fontWeight: FontWeight.bold),
                ),
                InkWell(
                  onTap: (){
                    functions.openBookingDetailSpecificMachine(context);
                  },
                  child: Container(
                    padding:
                        EdgeInsets.only(top: 5, bottom: 5, left: 7, right: 2),
                    decoration: BoxDecoration(
                        color: CustomColors.blue,
                        borderRadius: BorderRadius.all(Radius.circular(5))),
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
                              color: CustomColors.white),
                        ),
                        SizedBox(width: 5),
                        Image(
                          image: AssetImage('assets/images/ic_arrow_next.png'),
                          width: 20,
                          height: 20,
                          fit: BoxFit.cover,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 40),
          /*Add button*/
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
                    IconButton(
                      padding: EdgeInsets.all(0.0),
                      color: Colors.red,
                      icon: Image.asset('assets/images/ic_add.png'),
                      iconSize: 30,
                      onPressed: () {
                        dialogDefault(context, '', Strings.verification_machine,
                            Strings.accept, () {
                          Navigator.pop(context);
                        });
                      },
                    )
                  ],
                ),
              )
            ],
          ),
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
