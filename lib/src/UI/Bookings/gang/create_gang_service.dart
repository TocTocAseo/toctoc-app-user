import 'dart:io';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_dates_create_order.dart';
import 'package:toc_toc/src/Models/data_machines_VO.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_create_order.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/Providers/provider_my_address.dart';
import 'package:toc_toc/src/Services/services_address.dart';
import 'package:toc_toc/src/Services/services_bookings.dart';
import 'package:toc_toc/src/Services/services_create_order.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/widgets_bookings.dart';
import 'package:toc_toc/src/UI/Home/home.dart';
import 'package:toc_toc/src/UI/MyAddress/Widgets/widgets_my_address.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_default.dart';
import 'package:toc_toc/src/UI/Widgets/drop_down.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/image_picker_handler.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/validators.dart';


class CreatedGangServicePage extends StatefulWidget {
  @override
  _CreatedGangServicePageState createState() => _CreatedGangServicePageState();
}

class _CreatedGangServicePageState extends State<CreatedGangServicePage> with TickerProviderStateMixin, ImagePickerListener{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderHome providerHome;
  late ProviderBookings providerBookings;
  final servicesBookings = new ServicesBookings();
  var _controllerComment = TextEditingController();
  var _commentFocus = FocusNode();
  var limit = 10;
  var startHour = "7:00";
  var _controllerMeter = TextEditingController();
  var _meterFocus = FocusNode();
  var _controllerHours = TextEditingController();
  var _hoursFocus = FocusNode();

  final servicesAddress = new ServicesAddress();
  late ProviderCreateOrder providerCreateOrder;
  late ProviderMyAddress providerMyAddress;
  final servicesCreateOrder = ServicesCreateOrder();

  //Image
  AnimationController? _controllerImage;
  late ImagePickerHandler imagePicker;

  @override
  void initState() {
    _controllerImage = new AnimationController(vsync: this, duration: const Duration(milliseconds: 500),);
    imagePicker = new ImagePickerHandler(this, _controllerImage);
    imagePicker.init();
    WidgetsBinding.instance!.addPostFrameCallback((_) async{
      providerHome = Provider.of<ProviderHome>(this.context, listen: false);
      providerBookings = Provider.of<ProviderBookings>(this.context, listen: false);
      providerBookings.typesServiceSelect =null;
      providerBookings.typesService =[];
      List<DataMachinesInfoVO>? mach =
          await servicesBookings.machineService(context);
      providerBookings.machines = mach;
      providerBookings.imageGang = null;
      providerBookings.startHourGang = 0;
      providerBookings.countMeters =0;
      _typeServices();
    });
    super.initState();
  }

  @override
  void dispose() {
    _controllerImage!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    providerBookings = Provider.of<ProviderBookings>(this.context);
    providerHome = Provider.of<ProviderHome>(this.context);
    providerCreateOrder = Provider.of<ProviderCreateOrder>(context);
    providerMyAddress = Provider.of<ProviderMyAddress>(context);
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
      child: GestureDetector(
        onTap: (){
          FocusScopeNode currentFocus = FocusScope.of(context);
          if (!currentFocus.hasPrimaryFocus) {
            currentFocus.unfocus();
          }
        },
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
                margin: EdgeInsets.only(top: 70),
                child: SingleChildScrollView(
                  child: Column(
                    children: [_header(),
                    _form(),
                    _footer()],
                  ),
                ),
              ),
              /*App Bar*/
              appBarWithoutMenu(context, Strings.custom_your_service),
            ],
          ),
        ),
      ),
    );
  }

  _header() {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          color: CustomColors.grayLightBackground,
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(17),
              bottomRight: Radius.circular(17))),
      child: Column(
        children: [
          SizedBox(height: 10),
          labelText(
              context,
              providerHome.serviceSelect?.name ?? "",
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
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: labelText(
                context,
                Strings.des_specific_service,
                Strings.font_medium,
                Dimens.fontSize15,
                TextAlign.center,
                Alignment.center,
                CustomColors.blackText),
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
  _form(){
    return Container(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        child: Column(
          children: [
            labelText(
                context,
                Strings.message_gang,
                Strings.font_medium,
                Dimens.fontSize15,
                TextAlign.center,
                Alignment.center,
                CustomColors.blackText),
            SizedBox(
              height: 20
            ),
            labelText(
                context,
                "Tipo de inmueble",
                Strings.font_medium,
                Dimens.fontSize15,
                TextAlign.start,
                Alignment.bottomLeft,
                CustomColors.blackText),
            SizedBox(
                height: 10
            ),
            fieldSelectDropRangeTime(
                context, dropDownRangesTime()),
            SizedBox(
                height: 20
            ),
            labelText(
                context,
                Strings.selectHourGang,
                Strings.font_medium,
                Dimens.fontSize15,
                TextAlign.start,
                Alignment.bottomLeft,
                CustomColors.blackText),
            SizedBox(
                height: 10
            ),

            Container(  child: dropDownHours()
            /*textFieldBooking(
                context, textFieldHour(
                context, providerBookings.startHourGang))*/
            ),

            SizedBox(
                height: 20
            ),
            labelText(
                context,
                "Cantidad de metros cuadrados",
                Strings.font_medium,
                Dimens.fontSize15,
                TextAlign.start,
                Alignment.bottomLeft,
                CustomColors.blackText),
            SizedBox(
                height: 10
            ),
            Container(
                child: textFieldBooking(
                    context, textFieldCount(
                    context, providerBookings.countMeters))),
            SizedBox(
                height: 20
            ),
            labelText(
                context,
                "Adjuntar imágen",
                Strings.font_medium,
                Dimens.fontSize15,
                TextAlign.start,
                Alignment.bottomLeft,
                CustomColors.blackText),
              SizedBox(height: 10),
              Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    color: CustomColors.grayLightBackground,
                    borderRadius: BorderRadius.all(Radius.circular(17))),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      //Add image file
                      photoArea(context),
                      labelText(
                          context,
                          "Adjuntar imágen",
                          Strings.font_semiBold,
                          Dimens.fontSize15,
                          TextAlign.center,
                          Alignment.center,
                          CustomColors.blackText),labelText(
                          context,
                          "Recuerda subir la imágen en 1 MB",
                          Strings.font_book,
                          Dimens.fontSize12,
                          TextAlign.center,
                          Alignment.center,
                          CustomColors.blackText),
                    ],
                  ),
                )
              ),
              SizedBox(
                height: 20
            ),
            labelText(
                context,
                "Selecciona que máquina quieres para tu servicio:",
                Strings.font_medium,
                Dimens.fontSize15,
                TextAlign.start,
                Alignment.bottomLeft,
                CustomColors.blackText),
          ],
        ),
      ),

    );
  }
  photoArea(BuildContext context){
    return Container(
      child: ZoomIn(
        duration: Duration(milliseconds: 400),
        delay: Duration(milliseconds: 350),
        child: InkWell(
          onTap: (){_takePhoto();},
          child: Container(
            child: Stack(
              children: [
                providerBookings.imageGang != null ? ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  child: FadeInImage(
                    height: 100,
                    width: 100,
                    fit: BoxFit.cover,
                    placeholder: AssetImage('assets/images/ic_image.png'),
                    image:( providerBookings.imageGang != null ?
                    FileImage(providerBookings.imageGang!) : AssetImage("assets/images/ic_image.png")) as ImageProvider<Object>
                  ),
                ) : Image(
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                  image: AssetImage('assets/images/ic_image.png'),
                )
              ],
            ),
          ),
        )
      ),
    );
  }
  //Take photo of image
  _takePhoto(){
    imagePicker.showDialog(context);
  }
  _footer(){
    return Container(
      child: Column(
        children: [
          Visibility(
            visible: providerHome.serviceSelect?.hasMachine ?? true,
            child:_addMachine() ,
          ),

          SizedBox(height: 20),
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
                    providerBookings.addComment = !providerBookings.addComment;
                  },
                  child: Container(
                    child: Image(
                      height: 20,
                      width: 40,
                      image: providerBookings.addComment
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
              visible: providerBookings.addComment ? true : false,
              child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: textFieldBooking(
                      context, textFieldComment(context)))),
          Column(
            children: [
              SizedBox(height: 30),
              Container(
                margin: EdgeInsets.only(left: 30, right: 30),
                child: Row(
                  children: [
                    Expanded(
                        child: btnCustom(
                            context,
                            _validationContinueService,

                            Strings.continue_tour,
                            CustomColors.blueDark,
                            CustomColors.blueDark,
                            CustomColors.white,
                            Strings.font_medium,
                            Dimens.fontSize17,
                            TextAlign.center,
                            10,
                            false)),
                  ],
                ),
              ),
              SizedBox(height: 30),
            ],
          )
        ],
      ),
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

  //Add any machine
  _addMachine() {
    if (providerBookings.addMachine) {
      return AnimationLimiter(
        child: ListView.builder(
          padding: EdgeInsets.all(0.0),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: providerBookings.machines?.length ?? 0,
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
                        context, providerBookings.machines![index], (){providerBookings.addMachine = false;}),
                  ),
                ));
          },
        ),
      );
    } else {
      var hasData = false;
      if (providerBookings.machines != null) {
        hasData = true;
      }
      return Column(
        children: [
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
                    itemCount: providerBookings.machines?.length ?? 0,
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
                                      context, providerBookings.machines![index],
                                          () {
                                        providerBookings.addMachine = true;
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
  /*Widget text field meters house*/
  Widget textFieldCount(BuildContext context, int countMeters) {
    return TextFormField(
      controller: _controllerMeter,
      maxLength: 5,
      onChanged: (countMeters) {
        if (countMeters == "") {
          providerBookings.countMeters = 0;
        }
        providerBookings.countMeters = int.parse(countMeters);
      },
      inputFormatters: <TextInputFormatter>[
        LengthLimitingTextInputFormatter(8),
      ],
      decoration: InputDecoration(
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: 'Escribe valor',
          hintStyle: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize17,
              color: CustomColors.gray.withOpacity(0.5))),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize17,
          color: CustomColors.blackText),
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.numberWithOptions(signed: true, decimal: true),//TextInputType.number,
      focusNode: _meterFocus,
    );
  }


  /*Widget text field start hour service*/
  Widget textFieldHour(BuildContext context, int countMeters) {
    return TextFormField(
      controller: _controllerHours,
      onChanged: (countMeters) {
        if (countMeters == "") {
          providerBookings.startHourGang = 0;
        }
        providerBookings.startHourGang = int.parse(countMeters);
      },
      inputFormatters: <TextInputFormatter>[
        LengthLimitingTextInputFormatter(8),
      ],
      decoration: InputDecoration(
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: 'Sistema horario 24 horas. Ej: 11, 18',
          hintStyle: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize17,
              color: CustomColors.gray.withOpacity(0.8))),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize17,
          color: CustomColors.blackText),
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.numberWithOptions(signed: true, decimal: true),//TextInputType.number,
      focusNode: _hoursFocus,
    );
  }

  Widget textFieldBooking(BuildContext context, Widget textField) {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: CustomColors.grayBackground,
        borderRadius: BorderRadius.all(Radius.circular(5)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: textField),
            ],
          ),
        ],
      ),
    );
  }

  Widget fieldSelectDropRangeTime(BuildContext context, Widget field) {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.only(left: 15, right: 5),
      decoration: BoxDecoration(
        color: CustomColors.grayLightBackground.withOpacity(.3),
        border: Border.all(color: CustomColors.grayLightBackground, width: 1),
        borderRadius: BorderRadius.all(Radius.circular(6)),
      ),
      child: field,
    );
  }

  /*Widget dropDown ranges time*/
  Widget dropDownRangesTime() {
    return DropdownButton(
        value: providerBookings.typesServiceSelect,
        items: providerBookings.typesService.map((item) {
          return DropdownMenuItem(
            child: Text(
              item.serviceType?.name??"",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: Strings.font_book,
                  fontSize: Dimens.fontSize15,
                  color: CustomColors.blackText),
            ),
            value: item,
          );
        }).toList(),
        isExpanded: true,
        underline: Container(color: CustomColors.white),
        hint: Text(
          Strings.selection,
          textAlign: TextAlign.start,
          style: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blackText.withOpacity(0.3)),
        ),
        icon: Image(
          height: 35,
          width: 35,
          fit: BoxFit.cover,
          image: AssetImage('assets/images/ic_arrow_drop.png'),
        ),
        onChanged: (dynamic value) {
          providerBookings.typesServiceSelect = value;
          providerBookings.serviceTypeId = value.id;
          print(providerBookings.typesServiceSelect);
        });
  }
  /*List type services*/
  _typeServices() {
    validators.connectionStatus(context, _eventTypeServices);
  }
  _eventTimeOutTypeServices() {
    _typeServices();
  }
  _eventTypeServices() async {
    var request = await (servicesBookings.typeServices(
        this.context,
        limit,
        providerBookings.page,
        providerHome.serviceSelect!.id,
        _eventTimeOutTypeServices));
    if (request!.items != null) {
      await Future.delayed(Duration(milliseconds: 500));
      for (var item in request.items!) {
        providerBookings.addTypeService = item;
      }
      providerBookings.totalPage = request.totalPages;
      providerBookings.loadingView = false;
      providerBookings.viewEmpty = false;
    } else {
      if (providerBookings.typesService.length != 0) {
        providerBookings.viewEmpty = false;
        providerBookings.loadingView = false;
      } else {
        providerBookings.viewEmpty = true;
        providerBookings.loadingView = false;
        providerBookings.typesService = [];
      }
    }
  }

  List<DropdownMenuItem<String>> getOptionHour(){
    List<DropdownMenuItem<String>> list = [];
    hours.forEach((element) {
      list.add(DropdownMenuItem(child:
      Text(element), value: element,));
    });
    return list;
  }
  Widget dropDownHours (){
    return DropdownButton(
        items: getOptionHour(),
        value: startHour,
        isExpanded: true,
        hint: Text(
          startHour,
          textAlign: TextAlign.start,
          style: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blackText.withOpacity(0.3)),
        ),
        underline: Container(color: CustomColors.white),
        icon: Image(
          height: 35,
          width: 35,
          fit: BoxFit.cover,
          image: AssetImage('assets/images/ic_arrow_drop.png'),
        ),
        onChanged: (dynamic value) {
          setState(() {
            startHour = value;
          });
          var elementTemp = startHour.split(":");
          String finalValue = elementTemp[0];
           providerBookings.startHourGang = int.parse(finalValue);
        });
  }

  _validationContinueService(){
    validators.connectionStatus(context, _continueService);
  }
  _continueService(){

    validators.customServiceGang(context,
   providerBookings.typesServiceSelect ==null? false: true, providerBookings.startHourGang,
      providerBookings.countMeters, providerBookings.imageGang == null ?true: false,
      openDetailGang
    );
  }
  openDetailGang(){
    providerBookings.comments = _controllerComment.text;
    print(providerBookings.comments);
    functions.openDetailGang(context);
  }

  @override
  userImage(File? _image) {
    if(_image!=null){
      providerBookings.imageGang=_image;
    }
    return null;
  }


}
