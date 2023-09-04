import 'dart:convert';
import 'dart:io';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_user_VO.dart';
import 'package:toc_toc/src/Providers/provider_onboarding.dart';
import 'package:toc_toc/src/Services/services_onboarding.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Onboarding/login.dart';
import 'package:toc_toc/src/UI/Widgets/Dialog_cancel_order.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_logout.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/image_picker_handler.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

import '../../Utils/singleton.dart';
import '../../Utils/utils.dart';
import '../../Utils/validators.dart';
import '../Widgets/dialog_know.dart';

class ProfilePage extends StatefulWidget {
  @override
  Profile createState() => Profile();
}

class Profile extends State<ProfilePage>
    with TickerProviderStateMixin, ImagePickerListener {
  var dataUser = DataUserVO();
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderOnboarding provider;
  var _controllerName = TextEditingController();
  var _controllerEmail = TextEditingController();
  var _controllerPhone = TextEditingController();
  var _nameFocus = FocusNode();
  var _emailFocus = FocusNode();
  var _phoneFocus = FocusNode();
  final servicesOnboarding = new ServicesOnboarding();
  AnimationController? _controllerImage;
  late ImagePickerHandler imagePicker;
  Singleton singleton = Singleton();

  @override
  void initState() {
    _controllerImage = new AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    imagePicker = new ImagePickerHandler(this, _controllerImage);
    imagePicker.init();

    var decodeJSON = jsonDecode(prefs.dataUser);
    dataUser = DataUserVO.fromJson(decodeJSON);
    provider = Provider.of<ProviderOnboarding>(this.context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {});
    _controllerName.text = dataUser.user!.fullname!;
    _controllerEmail.text = dataUser.user!.email!;
    String phone ="";
    if(dataUser.user!.phoneNumber!.length != 10){
    }else{
       phone = dataUser.user!.phoneNumber!.substring(dataUser.user!.phoneNumber!.length -10);
    }
    _controllerPhone.text = phone;
    super.initState();
  }

  @override
  void dispose() {
    _controllerImage!.dispose();
    _controllerName.dispose();
    _controllerEmail.dispose();
    _controllerPhone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
    provider = Provider.of<ProviderOnboarding>(this.context);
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
              color: CustomColors.grayLightBackground,
            ),
            /*Background blue*/
            Align(
              alignment: Alignment.topCenter,
              child: FadeInDownBig(
                delay: Duration(milliseconds: 420),
                duration: Duration(milliseconds: 600),
                child: Container(
                  height: 220,
                  width: MediaQuery.of(context).size.width,
                  color: CustomColors.blue,
                ),
              ),
            ),
            /*Body form*/
            Container(
              margin: EdgeInsets.only(top: 70),
              child: SingleChildScrollView(
                child: _items(),
              ),
            ),
            /*App Bar*/
            appBar(context, '', openMenuDrawer),
          ],
        ),
      ),
    );
  }

  _items() {
    return Padding(
      padding: EdgeInsets.only(left: 0, right: 0, bottom: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: AnimationConfiguration.toStaggeredList(
          duration: const Duration(milliseconds: 200),
          delay: Duration(milliseconds: 80),
          childAnimationBuilder: (widget) => SlideAnimation(
            verticalOffset: 0.0,
            child: FadeInAnimation(
              child: widget,
            ),
          ),
          children: [
            SizedBox(height: 10),
            _header(),
            SizedBox(height: 20),
            _bodyInfo()
          ],
        ),
      ),
    );
  }

  _header() {
    return Container(
      padding: EdgeInsets.only(left: 30, right: 30),
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /*Photo*/
          photoUser(context),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeInRight(
                  delay: Duration(milliseconds: 850),
                  duration: Duration(milliseconds: 450),
                  child: labelText(
                      context,
                      Strings.my_profile,
                      Strings.font_bold,
                      Dimens.fontSize19,
                      TextAlign.start,
                      Alignment.centerLeft,
                      CustomColors.white)),
              FadeInRight(
                  delay: Duration(milliseconds: 900),
                  duration: Duration(milliseconds: 450),
                  child: labelText(
                      context,
                      Strings.update_data,
                      Strings.font_book,
                      Dimens.fontSize17,
                      TextAlign.start,
                      Alignment.centerLeft,
                      CustomColors.white)),
            ],
          )
        ],
      ),
    );
  }

  Widget photoUser(BuildContext context) {
    return Container(
      child: Column(
        children: [
          ZoomIn(
            duration: Duration(milliseconds: 400),
            delay: Duration(milliseconds: 350),
            child: InkWell(
              onTap: () {
                _takePhoto();
              },
              child: Container(
                height: 100,
                width: 100,
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(100)),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(100)),
                        child: FadeInImage(
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                            placeholder: (provider.imageUser != null
                                    ? FileImage(provider.imageUser!)
                                    : AssetImage(
                                        'assets/images/ic_photo_user_white.png'))
                                as ImageProvider<Object>,
                            image: (provider.imageUser != null
                                    ? FileImage(provider.imageUser!)
                                    : AssetImage(
                                        'assets/images/ic_photo_user_white.png'))
                                as ImageProvider<Object>),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /*View dialog select image*/
  _takePhoto() {
    imagePicker.showDialog(context);
  }

  _bodyInfo() {
    return FadeInUpBig(
      delay: Duration(milliseconds: 900),
      duration: Duration(milliseconds: 550),
      child: Container(
        width: MediaQuery.of(context).size.width,
        margin: EdgeInsets.only(left: 20, right: 20),
        padding: EdgeInsets.only(left: 20, right: 20, top: 25, bottom: 25),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            color: CustomColors.white),
        child: FadeIn(
          delay: Duration(milliseconds: 1300),
          duration: Duration(milliseconds: 600),
          child: AnimationLimiter(
              child: Column(
            children: AnimationConfiguration.toStaggeredList(
              duration: const Duration(milliseconds: 0),
              childAnimationBuilder: (widget) => SlideAnimation(
                verticalOffset: 0.0,
                child: FadeInAnimation(
                  child: widget,
                ),
              ),
              children: [
                /*FullName*/
                labelText(
                    context,
                    Strings.name_lastname,
                    Strings.font_semiBold,
                    Dimens.fontSize16,
                    TextAlign.start,
                    Alignment.centerLeft,
                    CustomColors.black),
                SizedBox(height: 5),
                textFieldWithoutIcon(context, CustomColors.white,
                    CustomColors.grayBorder, textFieldFullName(context)),
                SizedBox(height: 10),
                /*Email*/
                labelText(
                    context,
                    Strings.email,
                    Strings.font_semiBold,
                    Dimens.fontSize16,
                    TextAlign.start,
                    Alignment.centerLeft,
                    CustomColors.black),
                SizedBox(height: 5),
                textFieldWithoutIcon(context, CustomColors.white,
                    CustomColors.grayBorder, textFieldEmail(context)),
                SizedBox(height: 10),
                /*Phone*/
                labelText(
                    context,
                    Strings.number_phone,
                    Strings.font_semiBold,
                    Dimens.fontSize16,
                    TextAlign.start,
                    Alignment.centerLeft,
                    CustomColors.black),
                SizedBox(height: 5),
                textFieldWithoutIcon(context, CustomColors.white,
                    CustomColors.grayBorder, textFieldPhone(context)),
                SizedBox(height: 40),
                Row(
                  children: [
                    Expanded(
                        child: btnCustom(
                            context,
                            _changePassword,
                            Strings.change_password,
                            CustomColors.blue,
                            CustomColors.blue,
                            CustomColors.white,
                            Strings.font_book,
                            Dimens.fontSize19,
                            TextAlign.center,
                            20,
                            false)),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                        child: btnCustom(
                            context,
                            _saveUser,
                            Strings.save,
                            CustomColors.blueDark,
                            CustomColors.blueDark,
                            CustomColors.white,
                            Strings.font_book,
                            Dimens.fontSize19,
                            TextAlign.center,
                            20,
                            false)),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                        child: btnCustom(
                            context,
                            _deleteAccountDialog,
                            Strings.deleteAccount,
                            CustomColors.blueDark,
                            CustomColors.blueDark,
                            CustomColors.white,
                            Strings.font_book,
                            Dimens.fontSize19,
                            TextAlign.center,
                            20,
                            false)),
                  ],
                ),
              ],
            ),
          )),
        ),
      ),
    );
  }

  /*Widget text field name*/
  Widget textFieldFullName(BuildContext context) {
    return TextFormField(
      controller: _controllerName,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: Strings.name_lastname,
          hintStyle: TextStyle(
              fontFamily: Strings.font_light,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blackText)),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize15,
          color: CustomColors.blackText),
      textCapitalization: TextCapitalization.sentences,
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.text,
      focusNode: _nameFocus,
    );
  }

  /*Widget text field email*/
  Widget textFieldEmail(BuildContext context) {
    return TextFormField(
      controller: _controllerEmail,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          enabled: false,
          hintText: Strings.email,
          hintStyle: TextStyle(
              fontFamily: Strings.font_light,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blackText)),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize15,
          color: CustomColors.blackText),
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.emailAddress,
      focusNode: _emailFocus,
    );
  }

  /*Widget text field phone*/
  Widget textFieldPhone(BuildContext context) {
    return TextFormField(
      controller: _controllerPhone,
      inputFormatters: <TextInputFormatter>[
        LengthLimitingTextInputFormatter(12),
      ],
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: Strings.number_phone,
          hintStyle: TextStyle(
              fontFamily: Strings.font_light,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blackText)),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize15,
          color: CustomColors.blackText),
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.numberWithOptions(signed: true, decimal: true),//TextInputType.number,
      focusNode: _phoneFocus,
    );
  }

  /*View menu drawer*/
  openMenuDrawer() {
    _scaffoldKey.currentState!.openDrawer();
  }


  _serviceDeleteAccount()async {

    /*Update photo*/
    Navigator.pop(context);
    Future callDeleteAccount = servicesOnboarding.serviceDeleteAccount(context);
    await callDeleteAccount.then((call){
      prefs.uidUser="0";
      prefs.dataUser = "0";
      singleton.idItemMenu=1;
      Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => LoginPage()),
              (Route<dynamic> route) => false);
    },onError: (error){
      functions.openSnackBarInfo(context, Strings.errorOcurred,
          CustomColors.red, 'ic_sad.png');
    });


  }


  _deleteAccount() {
    validators.connectionStatus(context, _serviceDeleteAccount);
  }




  /*Save info user*/
  _saveUser()async {
    provider.imageUser = provider.dataUserRegister.photo;
    dataUser.user?.fullname = _controllerName.text;
    dataUser.user?.email = _controllerEmail.text;
    dataUser.user?.phoneNumber = _controllerPhone.text;
    if(provider.imageUser !=null){
      /*Update photo*/
        bool? updatePhoto = await servicesOnboarding.serviceUpdatePhoto(context, provider.dataUserRegister.photo!);
        if(updatePhoto??false){
          /*Update Data profile*/
          if(_controllerPhone.text.length ==10){
            bool? updateProfile = await servicesOnboarding.serviceUpdateProfile(context, dataUser.user?.fullname??"", dataUser.user?.phoneNumber??"");
            if(updateProfile??false){
              var decodeJSON = jsonDecode(prefs.dataUser);
              var dataU = DataUserVO.fromJson(decodeJSON);
              provider.imageUser = provider.dataUserRegister.photo;
              dataU.user?.fullname = _controllerName.text;
              dataU.user?.email = _controllerEmail.text;
              dataU.user?.phoneNumber = _controllerPhone.text;
              prefs.dataUser = jsonEncode(dataU);
              setState(() {
              });
              singleton.idItemMenu=1;
              functions.openHome(context);
            }else{
              functions.openSnackBarInfo(context, Strings.error_update_Profile,
                  CustomColors.red, 'ic_sad.png');
            }
          }else{
            functions.openSnackBarInfo(context, Strings.validNumber,
                CustomColors.red, 'ic_sad.png');
          }
        }else{
          functions.openSnackBarInfo(context, Strings.validPhoto,
              CustomColors.red, 'ic_sad.png');
        }

    }else{
      /*Update Data profile*/
      if(_controllerPhone.text.length ==10){
        bool? updateProfile = await servicesOnboarding.serviceUpdateProfile(context, dataUser.user?.fullname??"", dataUser.user?.phoneNumber??"");
        if(updateProfile??false){
          var decodeJSON = jsonDecode(prefs.dataUser);
          var dataU = DataUserVO.fromJson(decodeJSON);
          provider.imageUser = provider.dataUserRegister.photo;
          dataU.user?.fullname = _controllerName.text;
          dataU.user?.email = _controllerEmail.text;
          dataU.user?.phoneNumber = _controllerPhone.text;
          prefs.dataUser = jsonEncode(dataU);
          setState(() {
          });
          singleton.idItemMenu=1;
          functions.openHome(context);
        }else{
          functions.openSnackBarInfo(context, Strings.error_update_Profile,
              CustomColors.red, 'ic_sad.png');
        }
      }else{
        functions.openSnackBarInfo(context, Strings.validNumber,
            CustomColors.red, 'ic_sad.png');
      }
    }

  }


  _deleteAccountDialog(){


    dialogDeleteAccount(context, Strings.sureDeleteAccount, Strings.continue_tour,
        _deleteAccount);
  }

  /*Change password*/
  _changePassword() {
    functions.openChangePassword(context);
  }

  @override
  userImage(File? _image) {
    if (_image != null) {
      provider.imageUser = _image;
      provider.dataUserRegister.photo = _image;
    }
    return null;
  }
}
