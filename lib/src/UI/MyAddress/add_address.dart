import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_cities_VO.dart';
import 'package:toc_toc/src/Models/data_property_VO.dart';
import 'package:toc_toc/src/Models/data_types_property_VO.dart';
import 'package:toc_toc/src/Models/data_types_via_VO.dart';
import 'package:toc_toc/src/Providers/provider_my_address.dart';
import 'package:toc_toc/src/UI/MyAddress/Widgets/widgets_my_address.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/back_handle.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/validators.dart';

class AddAddressPage extends StatefulWidget {
  AddAddress createState() => AddAddress();
}
class AddAddress extends State<AddAddressPage>{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  ProviderMyAddress provider;
  var _controllerAddressNumberOne = TextEditingController();
  var _controllerAddressNumberTwo = TextEditingController();
  var _controllerAddressNumberThree = TextEditingController();
  var _controllerAddressName = TextEditingController();
  var _controllerAddressLocated = TextEditingController();
  var _controllerAddressNeighborhood = TextEditingController();
  var _controllerAddressIndicators = TextEditingController();
  var _addressNumberOneFocus = FocusNode();
  var _addressNumberTwoFocus = FocusNode();
  var _addressNumberThreeFocus = FocusNode();
  var _addressNameFocus = FocusNode();
  var _addressLocatedFocus = FocusNode();
  var _addressNeighborhoodFocus = FocusNode();
  var _addressIndicatorsFocus = FocusNode();

  @override
  void initState() {
    provider = Provider.of<ProviderMyAddress>(this.context,listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.loadingView = true;
      provider.viewEmpty = false;
      provider.loadingBtn = false;
      provider.address = '';
      provider.citySelect = null;
      provider.cities = List<DataCitiesVO>();
      provider.typeViaSelect = null;
      provider.typesVia = List<DataTypesViaVO>();
      provider.propertySelect = null;
      provider.property = List<DataPropertyVO>();
      provider.typePropertySelect = null;
      provider.typesProperty = List<DataTypesPropertyVO>();
    });
    //Temp
    init();
    super.initState();
  }

  init()async{
    Future.delayed(const Duration(milliseconds: 2500),(){
      provider.loadingView = false;
      provider.cities.add(DataCitiesVO(cityId: 1,cityName: 'Bogotá'));
      provider.cities.add(DataCitiesVO(cityId: 2,cityName: 'Bucaramanga'));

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
    _controllerAddressLocated.dispose();
    _controllerAddressNeighborhood.dispose();
    _controllerAddressIndicators.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
    provider = Provider.of<ProviderMyAddress>(this.context);
    return WillPopScope(
      onWillPop: backHandle.callToast,
      child: Scaffold(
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
              labelText(context, Strings.city, Strings.font_semiBold, Dimens.fontSize19, TextAlign.start, Alignment.centerLeft, CustomColors.blueDark),
              SizedBox(height: 5),
              fieldSelectDropAddress(context, dropDownCities()),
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
              labelText(context, Strings.property, Strings.font_semiBold, Dimens.fontSize19, TextAlign.start, Alignment.centerLeft, CustomColors.blueDark),
              SizedBox(height: 5),
              fieldSelectDropAddress(context, dropDownProperty()),
              SizedBox(height: 25),
              labelText(context, Strings.name_address, Strings.font_semiBold, Dimens.fontSize19, TextAlign.start, Alignment.centerLeft, CustomColors.blueDark),
              SizedBox(height: 5),
              fieldTextAddress(context, textFieldAddressName()),
              SizedBox(height: 25),
              labelText(context, Strings.location, Strings.font_semiBold, Dimens.fontSize19, TextAlign.start, Alignment.centerLeft, CustomColors.blueDark),
              SizedBox(height: 5),
              fieldTextAddress(context, textFieldAddressLocated()),
              SizedBox(height: 25),
              labelText(context, Strings.neighborhood, Strings.font_semiBold, Dimens.fontSize19, TextAlign.start, Alignment.centerLeft, CustomColors.blueDark),
              SizedBox(height: 5),
              fieldTextAddress(context, textFieldAddressNeighborhood()),
              SizedBox(height: 25),
              labelText(context, Strings.block, Strings.font_semiBold, Dimens.fontSize19, TextAlign.start, Alignment.centerLeft, CustomColors.blueDark),
              SizedBox(height: 5),
              fieldSelectDropAddress(context, dropDownTypesProperty()),
              SizedBox(height: 25),
              labelText(context, Strings.indications, Strings.font_semiBold, Dimens.fontSize19, TextAlign.start, Alignment.centerLeft, CustomColors.blueDark),
              SizedBox(height: 5),
              fieldTextAddress(context, textFieldAddressIndicators()),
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

  /*Widget dropDown cities*/
  Widget dropDownCities() {
    return DropdownButton(
        value: provider.citySelect,
        items: provider.cities.map((item){
          return DropdownMenuItem(
            child: Text(
              item.cityName,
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
        onChanged: (value) {
          provider.citySelect = value;
        });
  }

  /*Widget dropDown type via*/
  Widget dropDownTypeVia() {
    return DropdownButton(
        value: provider.typeViaSelect,
        items: provider.typesVia.map((item){
          return DropdownMenuItem(
            child: Text(
              item.typeViaName,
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
        onChanged: (value) {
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
              item.propertyName,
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
        onChanged: (value) {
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
              item.typePropertyName,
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
        onChanged: (value) {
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
        WhitelistingTextInputFormatter.digitsOnly,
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
      keyboardType: TextInputType.number,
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
      textAlign: TextAlign.start,
      keyboardType: TextInputType.text,
      textCapitalization: TextCapitalization.sentences,
      focusNode: _addressNameFocus,
    );
  }

  /*Widget text field address located*/
  Widget textFieldAddressLocated () {
    return TextFormField(
      controller: _controllerAddressLocated,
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
      textAlign: TextAlign.start,
      keyboardType: TextInputType.text,
      textCapitalization: TextCapitalization.sentences,
      focusNode: _addressLocatedFocus,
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

  /*View continue add address*/
  _continueAddAddress() {
    validators.registerAddress(context, provider.citySelect, provider.typeViaSelect, _controllerAddressNumberOne.text, _controllerAddressNumberTwo.text, _controllerAddressNumberThree.text,
        provider.propertySelect, _controllerAddressName.text, _controllerAddressLocated.text, _controllerAddressNeighborhood.text, provider.typePropertySelect, _eventCreateAddress);
  }

  /*Event create new address*/
  _eventCreateAddress() async{
    functions.openLoading(context);
    provider.loadingBtn = true;
    provider.address = provider.typeViaSelect.typeViaName+' '+_controllerAddressNumberOne.text+' # '+_controllerAddressNumberTwo.text+' - '+_controllerAddressNumberThree.text+','+provider.citySelect.cityName;
    await Future.delayed(Duration(milliseconds: 1500));
    Navigator.pop(context);
    provider.loadingBtn = false;
    functions.openSetAddress(context);
  }

}