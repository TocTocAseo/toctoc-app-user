import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_new_address.dart';
import 'package:toc_toc/src/Models/data_property_VO.dart';
import 'package:toc_toc/src/Models/data_types_property_VO.dart';
import 'package:toc_toc/src/Models/data_types_via_VO.dart';
import 'package:toc_toc/src/Providers/provider_my_address.dart';
import 'package:toc_toc/src/Services/services_address.dart';
import 'package:toc_toc/src/UI/MyAddress/Widgets/widgets_my_address.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/validators.dart';
import 'package:location/location.dart';
import 'package:permission_handler/permission_handler.dart';

class AddAddressPage extends StatefulWidget {
  final bool can;
  AddAddressPage({Key? key, required this.can}) : super(key: key);
  AddAddress createState() => AddAddress();
}
class AddAddress extends State<AddAddressPage>{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderMyAddress provider;
  final servicesAddress = new ServicesAddress();
  var _controllerAddressNumberOne = TextEditingController();
  var _controllerAddressNumberTwo = TextEditingController();
  var _controllerAddressNumberThree = TextEditingController();
  var _controllerAddressName = TextEditingController();
  var _controllerAddressNeighborhood = TextEditingController();
  var _controllerBloc = TextEditingController();
  var _controllerAddressIndicators = TextEditingController();
  var _addressNumberOneFocus = FocusNode();
  var _addressNumberTwoFocus = FocusNode();
  var _addressNumberThreeFocus = FocusNode();
  var _addressNameFocus = FocusNode();
  var _addressNeighborhoodFocus = FocusNode();
  var _addressBlocFocus = FocusNode();
  var _addressIndicatorsFocus = FocusNode();

  @override
  void initState() {
    provider = Provider.of<ProviderMyAddress>(this.context,listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.loadingView = true;
      provider.viewEmpty = false;
      provider.loadingBtn = false;
      provider.address = '';
      provider.citySelect = null;
      provider.countries = [];
      provider.countrySelect = null;
      provider.states = [];
      provider.stateSelect = null;
      provider.cities = [];
      provider.typeViaSelect = null;
      provider.typesVia = [];
      provider.propertySelect = null;
      provider.property = [];
      provider.typePropertySelect = null;
      provider.typesProperty = [];
    });
    _countries();
    init();
    super.initState();
  }

  init()async{
    Future.delayed(const Duration(milliseconds: 2500),(){
      provider.loadingView = false;

      //provider.addTypeVia = DataTypesViaVO(typeViaId: 1, typeViaName: 'Carrera');
      provider.addTypeVia = DataTypesViaVO(typeViaId: 1, typeViaName: 'Carrera');
      provider.addTypeVia = DataTypesViaVO(typeViaId: 2, typeViaName: 'Calle');
      provider.addTypeVia = DataTypesViaVO(typeViaId: 3, typeViaName: 'Diagonal');

      provider.addProperty = DataPropertyVO(propertyId: 1, propertyName: 'Casa');
      provider.addProperty = DataPropertyVO(propertyId: 2, propertyName: 'Edificio');
      provider.addProperty = DataPropertyVO(propertyId: 3, propertyName: 'Apartamento');

      provider.addTypeProperty = DataTypesPropertyVO(typePropertyId: 1, typePropertyName: 'Bloque');
      provider.addTypeProperty = DataTypesPropertyVO(typePropertyId: 2, typePropertyName: 'Interior');
    });
  }

  @override
  void dispose() {
    _controllerAddressNumberOne.dispose();
    _controllerAddressNumberTwo.dispose();
    _controllerAddressNumberThree.dispose();
    _controllerAddressName.dispose();
    _controllerAddressNeighborhood.dispose();
    _controllerAddressIndicators.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
    provider = Provider.of<ProviderMyAddress>(this.context);
    return Scaffold(
      key: _scaffoldKey,
      drawer: Theme(
          data: Theme.of(context).copyWith(
            canvasColor: Colors.transparent,
          ),
          child: MenuDrawer()),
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
              margin: EdgeInsets.only(top: 70),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(left: 10,right: 10),
                  child: _listItems(),
                ),
              ),
            ),
            /*Footer option*/
            Align(alignment:Alignment.bottomCenter,child: _footer(),),
            /*App Bar*/
            appBarWithoutMenu(context,Strings.my_address),
          ],
        ),
      ),
    );
  }

  _listItems() {
    return Padding(
      padding: const EdgeInsets.only(left: 15,right: 15, top: 15, bottom: 60),
      child: AnimationLimiter(
        child: Column(
          children: AnimationConfiguration.toStaggeredList(
            duration: const Duration(milliseconds: 50),
            delay: Duration(milliseconds: 50),
            childAnimationBuilder: (widget) => SlideAnimation(
              verticalOffset: 30.0,
              child: FadeInAnimation(
                child: widget,
              ),
            ),
            children: [
              labelText(context, Strings.state, Strings.font_semiBold, Dimens.fontSize19, TextAlign.start, Alignment.centerLeft, CustomColors.blueDark),
              SizedBox(height: 5),
              fieldSelectDropAddress(context, dropDownSates()),

              SizedBox(height: 25),

              labelText(context, Strings.city, Strings.font_semiBold, Dimens.fontSize19, TextAlign.start, Alignment.centerLeft, CustomColors.blueDark),
              SizedBox(height: 5),
              fieldSelectDropAddress(context, dropDownCities()),

              SizedBox(height: 25),

              labelText(context, Strings.property, Strings.font_semiBold, Dimens.fontSize19, TextAlign.start, Alignment.centerLeft, CustomColors.blueDark),
              SizedBox(height: 5),
              fieldSelectDropAddress(context, dropDownProperty()),

              SizedBox(height: 25),

              labelText(context, Strings.address, Strings.font_semiBold, Dimens.fontSize19, TextAlign.start, Alignment.centerLeft, CustomColors.blueDark),
              SizedBox(height: 5),
              fieldSelectDropAddress(context, dropDownTypeVia()),
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(child: fieldTextAddress(context, textFieldAddressNumberOne())),
                  SizedBox(width: 10),
                  labelText(context, '#', Strings.font_book, Dimens.fontSize17, TextAlign.center, Alignment.center, CustomColors.blackText),
                  SizedBox(width: 10),
                  Expanded(child: fieldTextAddress(context, textFieldAddressNumberTwo())),
                  SizedBox(width: 5),
                  labelText(context, '-', Strings.font_book, Dimens.fontSize17, TextAlign.center, Alignment.center, CustomColors.blackText),
                  SizedBox(width: 5),
                  Expanded(child: fieldTextAddress(context, textFieldAddressNumberThree())),
                ],
              ),

              SizedBox(height: 25),

              labelText(context, Strings.block, Strings.font_semiBold, Dimens.fontSize19, TextAlign.start, Alignment.centerLeft, CustomColors.blueDark),
              SizedBox(height: 5),
              fieldTextAddress(context, textFieldBloc()),
              //fieldSelectDropAddress(context, dropDownTypesProperty()),

              SizedBox(height: 25),

              labelText(context, Strings.neighborhood, Strings.font_semiBold, Dimens.fontSize19, TextAlign.start, Alignment.centerLeft, CustomColors.blueDark),
              SizedBox(height: 5),
              fieldTextAddress(context, textFieldAddressNeighborhood()),

              SizedBox(height: 25),

              labelText(context, Strings.location, Strings.font_semiBold, Dimens.fontSize19, TextAlign.start, Alignment.centerLeft, CustomColors.blueDark),
              SizedBox(height: 5),
              fieldSelectDropAddress(context, dropDownDistrict()),

              SizedBox(height: 25),

              labelText(context, Strings.name_address, Strings.font_semiBold, Dimens.fontSize19, TextAlign.start, Alignment.centerLeft, CustomColors.blueDark),
              SizedBox(height: 5),
              fieldTextAddress(context, textFieldAddressName()),

              SizedBox(height: 25),

              labelText(context, Strings.indications, Strings.font_semiBold, Dimens.fontSize19, TextAlign.start, Alignment.centerLeft, CustomColors.blueDark),
              SizedBox(height: 5),
              fieldTextAddress(context, textFieldAddressIndicators()),


            //
             /* SizedBox(height: 25),


              SizedBox(height: 25),

              SizedBox(height: 25),


              SizedBox(height: 25),*/

              SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }

  _footer() {
    return Container(
      height: 70,
      padding: EdgeInsets.only(left: 50, right: 50, bottom: 20),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: CustomColors.gradientWhite
        ),
      ),
      child: Row(
        children: [
          Expanded(child: btnCustom(context, _continueAddAddress, Strings.continue_tour, CustomColors.blueDark, CustomColors.blueDark, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 20, provider.loadingBtn)),
        ],
      ),
    );
  }

  /*Widget dropDown states*/
  Widget dropDownSates() {
    return DropdownButton(
        value: provider.stateSelect,
        items: provider.states.map((item){
          return DropdownMenuItem(
            child: Text(
              item.name!,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: Strings.font_book,
                  fontSize: Dimens.fontSize15,
                  color: CustomColors.blackText
              ),
            ),
            value: item,
          );
        }).toList(),
        isExpanded: true,
        underline: Container(color: CustomColors.white),
        hint: Text(
          Strings.select,
          textAlign: TextAlign.start,
          style: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blackText.withOpacity(0.3)
          ),
        ),
        icon: provider.loadingView?Container(
          child: SpinKitThreeBounce(
            color: CustomColors.blue,
            size: 16,
          ),
        ):Image(
          height: 35,
          width: 35,
          fit: BoxFit.cover,
          image: AssetImage('assets/images/ic_arrow_drop.png'),
        ),
        onChanged: (dynamic value) {
          provider.stateSelect = value;
          provider.citySelect = null;
          provider.cities = [];
          _cities();
        });
  }

  /*Widget dropDown cities*/
  Widget dropDownCities() {
    return DropdownButton(
        value: provider.citySelect,
        items: provider.cities.map((item){
          return DropdownMenuItem(
            child: Text(
              item.name!,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: Strings.font_book,
                  fontSize: Dimens.fontSize15,
                  color: CustomColors.blackText
              ),
            ),
            value: item,
          );
        }).toList(),
        isExpanded: true,
        underline: Container(color: CustomColors.white),
        hint: Text(
          Strings.select,
          textAlign: TextAlign.start,
          style: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blackText.withOpacity(0.3)
          ),
        ),
        icon: provider.loadingView?Container(
          child: SpinKitThreeBounce(
            color: CustomColors.blue,
            size: 16,
          ),
        ):Image(
          height: 35,
          width: 35,
          fit: BoxFit.cover,
          image: AssetImage('assets/images/ic_arrow_drop.png'),
        ),
        onChanged: (dynamic value) {
          provider.citySelect = value;
          provider.districtSelect = null;
          provider.district = [];
          _district();
        });
  }

  /*Widget dropDown type via*/
  Widget dropDownTypeVia() {
    return DropdownButton(
        value: provider.typeViaSelect,
        items: provider.typesVia.map((item){
          return DropdownMenuItem(
            child: Text(
              item.typeViaName!,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: Strings.font_book,
                  fontSize: Dimens.fontSize15,
                  color: CustomColors.blackText
              ),
            ),
            value: item,
          );
        }).toList(),
        isExpanded: true,
        underline: Container(color: CustomColors.white),
        hint: Text(
          Strings.select,
          textAlign: TextAlign.start,
          style: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blackText.withOpacity(0.3)
          ),
        ),
        icon: provider.loadingView?Container(
          child: SpinKitThreeBounce(
            color: CustomColors.blue,
            size: 16,
          ),
        ):Image(
          height: 35,
          width: 35,
          fit: BoxFit.cover,
          image: AssetImage('assets/images/ic_arrow_drop.png'),
        ),
        onChanged: (dynamic value) {
          provider.typeViaSelect = value;
        });
  }

  /*Widget dropDown property*/
  Widget dropDownProperty() {
    return DropdownButton(
        value: provider.propertySelect,
        items: provider.property.map((item){
          return DropdownMenuItem(
            child: Text(
              item.propertyName!,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: Strings.font_book,
                  fontSize: Dimens.fontSize15,
                  color: CustomColors.blackText
              ),
            ),
            value: item,
          );
        }).toList(),
        isExpanded: true,
        underline: Container(color: CustomColors.white),
        hint: Text(
          Strings.select,
          textAlign: TextAlign.start,
          style: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blackText.withOpacity(0.3)
          ),
        ),
        icon: provider.loadingView?Container(
          child: SpinKitThreeBounce(
            color: CustomColors.blue,
            size: 16,
          ),
        ):Image(
          height: 35,
          width: 35,
          fit: BoxFit.cover,
          image: AssetImage('assets/images/ic_arrow_drop.png'),
        ),
        onChanged: (dynamic value) {
          provider.propertySelect = value;
        });
  }

  /*Widget dropDown types property*/
  Widget dropDownTypesProperty() {
    return DropdownButton(
        value: provider.typePropertySelect,
        items: provider.typesProperty.map((item){
          return DropdownMenuItem(
            child: Text(
              item.typePropertyName!,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: Strings.font_book,
                  fontSize: Dimens.fontSize15,
                  color: CustomColors.blackText
              ),
            ),
            value: item,
          );
        }).toList(),
        isExpanded: true,
        underline: Container(color: CustomColors.white),
        hint: Text(
          Strings.select,
          textAlign: TextAlign.start,
          style: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blackText.withOpacity(0.3)
          ),
        ),
        icon: provider.loadingView?Container(
          child: SpinKitThreeBounce(
            color: CustomColors.blue,
            size: 16,
          ),
        ):Image(
          height: 35,
          width: 35,
          fit: BoxFit.cover,
          image: AssetImage('assets/images/ic_arrow_drop.png'),
        ),
        onChanged: (dynamic value) {
          provider.typePropertySelect = value;
        });
  }

  /*Widget text field address number one*/
  Widget textFieldAddressNumberOne () {
    return TextFormField(
      controller: _controllerAddressNumberOne,
      inputFormatters: <TextInputFormatter>[
        LengthLimitingTextInputFormatter(4),
      ],
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: '',
          hintStyle: TextStyle(
              fontFamily: Strings.font_light,
              fontSize: Dimens.fontSize17,
              color: CustomColors.grayText
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize17,
          color: CustomColors.blackText
      ),
      maxLines: 1,
      textAlign: TextAlign.center,
      keyboardType: TextInputType.streetAddress,
      focusNode: _addressNumberOneFocus,
    );
  }

  /*Widget text field address number two*/
  Widget textFieldAddressNumberTwo () {
    return TextFormField(
      controller: _controllerAddressNumberTwo,
      inputFormatters: <TextInputFormatter>[
        LengthLimitingTextInputFormatter(4),
      ],
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: '',
          hintStyle: TextStyle(
              fontFamily: Strings.font_light,
              fontSize: Dimens.fontSize17,
              color: CustomColors.grayText
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize17,
          color: CustomColors.blackText
      ),
      maxLines: 1,
      textAlign: TextAlign.center,
      keyboardType: TextInputType.streetAddress,
      focusNode: _addressNumberTwoFocus,
    );
  }

  /*Widget text field address number three*/
  Widget textFieldAddressNumberThree () {
    return TextFormField(
      controller: _controllerAddressNumberThree,
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(3),
      ],
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: '',
          hintStyle: TextStyle(
              fontFamily: Strings.font_light,
              fontSize: Dimens.fontSize17,
              color: CustomColors.grayText
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize17,
          color: CustomColors.blackText
      ),
      maxLines: 1,
      textAlign: TextAlign.center,
      keyboardType: TextInputType.numberWithOptions(signed: true, decimal: true),//TextInputType.number,
      focusNode: _addressNumberThreeFocus,
    );
  }

  /*Widget text field address name*/
  Widget textFieldAddressName () {
    return TextFormField(
      controller: _controllerAddressName,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: 'Ejm: Papá, Mamá, Novi@, otros…',
          hintStyle: TextStyle(
              fontFamily: Strings.font_light,
              fontSize: Dimens.fontSize17,
              color: CustomColors.grayText.withOpacity(0.21)
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize17,
          color: CustomColors.blackText
      ),
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.text,
      textCapitalization: TextCapitalization.sentences,
      focusNode: _addressNameFocus,
    );
  }

  /*Widget dropDown district*/
  Widget dropDownDistrict() {
    return DropdownButton(
        value: provider.districtSelect,
        items: provider.district.map((item){
          return DropdownMenuItem(
            child: Text(
              item.name!,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: Strings.font_book,
                  fontSize: Dimens.fontSize15,
                  color: CustomColors.blackText
              ),
            ),
            value: item,
          );
        }).toList(),
        isExpanded: true,
        underline: Container(color: CustomColors.white),
        hint: Text(
          Strings.select,
          textAlign: TextAlign.start,
          style: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blackText.withOpacity(0.3)
          ),
        ),
        icon: provider.loadingView?Container(
          child: SpinKitThreeBounce(
            color: CustomColors.blue,
            size: 16,
          ),
        ):Image(
          height: 35,
          width: 35,
          fit: BoxFit.cover,
          image: AssetImage('assets/images/ic_arrow_drop.png'),
        ),
        onChanged: (dynamic value) {
          provider.districtSelect = value;
        });
  }


  Widget textFieldBloc () {
    return TextFormField(
      controller: _controllerBloc,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: 'Ejm. Bloque, interior',
          hintStyle: TextStyle(
              fontFamily: Strings.font_light,
              fontSize: Dimens.fontSize17,
              color: CustomColors.grayText.withOpacity(0.21)
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize17,
          color: CustomColors.blackText
      ),
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.text,
      textCapitalization: TextCapitalization.sentences,
      focusNode: _addressBlocFocus,
    );
  }

  /*Widget text field address Neighborhood*/
  Widget textFieldAddressNeighborhood () {
    return TextFormField(
      controller: _controllerAddressNeighborhood,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: 'Seleccionar barrio',
          hintStyle: TextStyle(
              fontFamily: Strings.font_light,
              fontSize: Dimens.fontSize17,
              color: CustomColors.grayText.withOpacity(0.21)
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize17,
          color: CustomColors.blackText
      ),
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.text,
      textCapitalization: TextCapitalization.sentences,
      focusNode: _addressNeighborhoodFocus,
    );
  }

  /*Widget text field address Indicators*/
  Widget textFieldAddressIndicators () {
    return TextFormField(
      controller: _controllerAddressIndicators,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: 'Ejemplo: Edificio Blanco al lado del super mercado Carulla',
          hintStyle: TextStyle(
              fontFamily: Strings.font_light,
              fontSize: Dimens.fontSize17,
              color: CustomColors.grayText.withOpacity(0.21)
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize17,
          color: CustomColors.blackText
      ),
      maxLines: null, maxLength: 100,
      textAlign: TextAlign.start,
      onChanged: (String value){
        String result;
        result = value;
        if (result.length > 100) {
          result = result.substring(0, 100);
          _controllerAddressIndicators.text = result;
          _controllerAddressIndicators.selection =
              TextSelection.fromPosition(TextPosition(offset: result.length));
        }
      },
      textCapitalization: TextCapitalization.sentences,
      keyboardType: TextInputType.text,
      focusNode: _addressIndicatorsFocus,
    );
  }

  _eventTimeOut() {
    _countries();
  }
  /*Countries*/
  _countries() {
    validators.connectionStatus(context, _eventCountries);
  }
  _eventCountries() async {
    var request = await (servicesAddress.countries(this.context, _eventTimeOut));
    if(request!.items?[0]!=null){
      await Future.delayed(Duration(milliseconds: 500));
      for(var item in request.items!){provider.addCountry = item;}
      provider.countrySelect = provider.countries[0];
      _states();
    }else{
      provider.countries = [];
    }
  }

  /*States*/
  _states() {
    validators.connectionStatus(context, _eventStates);
  }
  _eventStates() async {
    var request = await (servicesAddress.states(this.context, provider.countrySelect!.id.toString(), _eventTimeOut));
    if(request!.items![0]!=null){
      await Future.delayed(Duration(milliseconds: 500));
      for(var item in request.items!){provider.addState = item;}
    }else{
      provider.states = [];
    }
  }

  /*Cities*/
  _cities() {
    validators.connectionStatus(context, _eventCities);
  }

  _eventCities() async {
    var request = await (servicesAddress.cities(this.context, provider.stateSelect==null?'0':provider.stateSelect!.id.toString(), _eventTimeOut));
    if(request!.items![0]!=null){
      await Future.delayed(Duration(milliseconds: 500));
      for(var item in request.items!){provider.addCity = item;}
    }else{
      provider.cities = [];
    }
  }

  /*District*/
  _district() {
    validators.connectionStatus(context, _eventDistrict);
  }
  _eventDistrict() async {
    var request = await (servicesAddress.district(this.context, provider.citySelect==null?'0':provider.citySelect!.id.toString(), _eventTimeOut));
    if(request!.items![0]!=null){
      await Future.delayed(Duration(milliseconds: 500));
      for(var item in request.items!){provider.addDistrict = item;}
    }else{
      provider.district = [];
    }
  }

  /*View continue add address*/
  _continueAddAddress() {
    validators.registerAddress(context, provider.stateSelect, provider.citySelect, provider.typeViaSelect, _controllerAddressNumberOne.text, _controllerAddressNumberTwo.text, _controllerAddressNumberThree.text,
        provider.propertySelect, _controllerAddressName.text, provider.districtSelect, _controllerAddressNeighborhood.text, _controllerBloc.text, _eventCreateAddress);
  }

  /*Event create new address*/
  _eventCreateAddress() async{
    functions.openLoading(context);
    provider.loadingBtn = true;
    provider.address = provider.typeViaSelect!.typeViaName!+' '+_controllerAddressNumberOne.text+' # '+_controllerAddressNumberTwo.text+' - '+_controllerAddressNumberThree.text+','+provider.citySelect!.name!;
    provider.newAddress = DataNewAddress(
      idDistrict: provider.districtSelect!.id.toString(),
      idCity: provider.citySelect!.id.toString(),
      typeStreet: provider.typeViaSelect!.typeViaName,
      street: _controllerAddressNumberOne.text,
      streetNumber: _controllerAddressNumberTwo.text+_controllerAddressNumberThree.text,
      interior: "",
      typeHouse: provider.propertySelect!.propertyName,
      name: _controllerAddressName.text,
      neighborhood: _controllerAddressNeighborhood.text,
      numberInterior: _controllerBloc.text,//provider.typePropertySelect?.typePropertyName??"",
      indication: _controllerAddressIndicators.text
    );
    await Future.delayed(Duration(milliseconds: 1500));
    Navigator.pop(context);
    provider.loadingBtn = false;
    functions.openSetAddress(context, widget.can);
  }

}