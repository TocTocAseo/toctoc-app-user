import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_machines_VO.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Services/services_bookings.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/widgets_bookings.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class BookingHomeCustomServiceConfirmationPage extends StatefulWidget {
  @override
  _BookingHomeCustomServiceConfirmationPageState createState() =>
      _BookingHomeCustomServiceConfirmationPageState();
}

class _BookingHomeCustomServiceConfirmationPageState
    extends State<BookingHomeCustomServiceConfirmationPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderBookings provider;
  var _controllerComment = TextEditingController();
  var _commentFocus = FocusNode();
  var _controllerTip = TextEditingController();
  var _tipFocus = FocusNode();
  final servicesBookings = new ServicesBookings();
  @override
  void initState() {
    provider = Provider.of<ProviderBookings>(this.context, listen: false);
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
  Widget build(BuildContext context) {
    provider = Provider.of<ProviderBookings>(this.context);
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
            height: MediaQuery.of(context).size.width,
            width: MediaQuery.of(context).size.height,
            color: CustomColors.white,
          ),
          /*Body Form*/
          Container(
            margin: EdgeInsets.only(top: 130),
            child: SingleChildScrollView(
              child: Column(
                children: [_items()],
              ),
            ),
          ),
          appBarWithoutMenuSubtitleCustomFunction(
              context, Strings.custom_your_service, "Resumen", _backView),
        ],
      ),
    ));
  }

  /*Function back view*/
  Future<bool> _backView() async {
    await Future.delayed(Duration(milliseconds: 500));
    Navigator.pop(context);
    return true;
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
                            SizedBox(height: 30),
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
                                  border: Border.all(
                                      color: CustomColors.grayBorder)),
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
                    ])),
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
    return Container(
      color: CustomColors.white,
      child: Padding(
        padding: EdgeInsets.only(top: 30),
        child: Column(
          children: [
            Container(
              child: Column(
                children: [
                  _addMachine(),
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
                                  : AssetImage(
                                      'assets/images/ic_deactivate.png'),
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
                          child: textFieldBooking(
                              context, textFieldComment(context)))),
                  SizedBox(height: 20),
                  Container(
                    color: CustomColors.blueLightTwo,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            Strings.tip,
                            style: TextStyle(
                                fontFamily: Strings.font_book,
                                fontSize: Dimens.fontSize17,
                                color: CustomColors.fontDarkBlueText),
                          ),
                          /*Add tip value*/
                          Container(
                              height: 35,
                              width: MediaQuery.of(context).size.width * 0.4,
                              child: textFieldTips(context, provider.tip)),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  FadeInUp(
                      delay: Duration(milliseconds: 450),
                      duration: Duration(milliseconds: 550),
                      child: containerValuesSpecificService(
                          context,
                          (provider.gift?.giftProperties?.discountPercent ??
                                  0) *
                              100,
                          provider.valueService?.discount,
                          provider.valueService?.costBasic,
                          _priceTotal(provider),
                          () {
                            provider.comments = _controllerComment.text;
                        functions.openMyAddress(context);
                      }))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  _priceTotal(ProviderBookings provider) {
    if (provider.addMachine) {
      return ((double.parse(provider.valueService?.costTotal ?? "0")) +
          (provider.machines?[0].price ?? 0)).toString();
    } else {
      return provider.valueService?.costTotal ?? 0;
    }
  }

  /*Widget text field tip*/
  Widget textFieldTips(BuildContext context, int tip) {
    return TextFormField(
      controller: _controllerTip,
      onChanged: (tip) {
        provider.tip = int.parse(tip);
      },
      inputFormatters: <TextInputFormatter>[
        LengthLimitingTextInputFormatter(8),
      ],
      decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 5, vertical: 0),
          fillColor: CustomColors.white,
          border: InputBorder.none,
          filled: true,
          hintText: 'Escriba un valor',
          hintStyle: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blackText.withOpacity(0.17))),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize15,
          color: CustomColors.blackText),
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.number,
      focusNode: _tipFocus,
    );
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

  /*Init view*/
  _initView() async {
    await Future.delayed(Duration(milliseconds: 1500));
    provider.loadingView = false;
  }

  _addMachine() {
    if (provider.addMachine) {
      return AnimationLimiter(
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
                    child: itemMachineSummaryService(
                        context, provider.machines![index]),
                  ),
                ));
          },
        ),
      );
    } else {
      var hasData = false;
      if (provider.machines != null) {
        hasData = true;
      }
      return Column(
        children: [
          Text(Strings.addSteamMachine),
          SizedBox(height: 20),
          hasData
              ? Column(
                  children: [
                    Padding(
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
                                        child: itemMachine(
                                            context, provider.machines![index],
                                            () {
                                      provider.addMachine = true;
                                    }))));
                          },
                        ),
                      ),
                    ),
                  ],
                )
              : Container(),
        ],
      );
    }
  }
}
