import 'dart:io';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_register_user_VO.dart';
import 'package:toc_toc/src/Providers/provider_onboarding.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/image_picker_handler.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/validators.dart';

class RegisterNamePage extends StatefulWidget {
  RegisterName createState() => RegisterName();
}
class RegisterName extends State<RegisterNamePage> with TickerProviderStateMixin, ImagePickerListener{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderOnboarding provider;
  var _controllerName = TextEditingController();
  var _nameFocus = FocusNode();

  AnimationController? _controllerImage;
  late ImagePickerHandler imagePicker;

  @override
  void initState() {
    _controllerImage = new AnimationController(vsync: this, duration: const Duration(milliseconds: 500),);
    imagePicker = new ImagePickerHandler(this, _controllerImage);
    imagePicker.initialize();
    provider = Provider.of<ProviderOnboarding>(this.context,listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.dataUserRegister = DataRegisterUserVO();
      provider.loadingBtn = false;
      provider.imageUser = null;
    });
    super.initState();
  }

  @override
  void dispose() {
    _controllerImage!.dispose();
    _controllerName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    provider = Provider.of<ProviderOnboarding>(this.context);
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
            Center(child: SingleChildScrollView(child: _items())),
            /*App bar*/
            Align(alignment:Alignment.topCenter,child: aapBarOnlyBack(context)),
          ],
        ),
      ),
    );
  }

  _items() {
    return Container(
      padding: EdgeInsets.only(left: 30, right: 30, top: 30, bottom: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: AnimationConfiguration.toStaggeredList(
          duration: const Duration(milliseconds: 220),
          delay: Duration(milliseconds: 70),
          childAnimationBuilder: (widget) => SlideAnimation(
            verticalOffset: 0.0,
            child: FadeInAnimation(
              child: widget,
            ),
          ),
          children: [
            headerRegister(context),
            SizedBox(height: 25),
            photoUser(context),
            SizedBox(height: 50),
            textFieldOnboarding(context, textFieldFullName(context)),
            SizedBox(height: 50),
            Row(
              children: [
                Expanded(child: btnCustom(context, _sendNameRegister, Strings.continue_tour, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 20, provider.loadingBtn)),
              ],
            )
          ],
        ),
      ),
    );
  }

  /*Widget photo user*/
  Widget photoUser (BuildContext context) {
    return Container(
      child: Column(
        children: [
          ZoomIn(
            duration: Duration(milliseconds: 400),
            delay: Duration(milliseconds: 350),
            child: InkWell(
              onTap: (){_takePhoto();},
              child: Container(
                height: 100, width: 100,
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(50)),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(100)),
                        child: FadeInImage(
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                            placeholder: AssetImage('assets/images/ic_photo_user.png'),
                            image: (provider.imageUser!=null?
                            FileImage(provider.imageUser!):AssetImage('assets/images/ic_photo_user.png')) as ImageProvider<Object>
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          labelTextOnTapUnderLine(context, Strings.upload_photo, Strings.font_book, Dimens.fontSize16, TextAlign.center, Alignment.bottomCenter, CustomColors.blue, _takePhoto)
        ],
      ),
    );
  }

  /*Widget text field name*/
  Widget textFieldFullName (BuildContext context) {
    return TextFormField(
      controller: _controllerName,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          labelText: Strings.name_lastname,
          labelStyle: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize17,
              color: CustomColors.blue
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize17,
          color: CustomColors.blackText
      ),
      textCapitalization: TextCapitalization.sentences,
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.text,
      focusNode: _nameFocus,
    );
  }

  /*Send name register*/
  _sendNameRegister() {
    if(!provider.loadingBtn){
      validators.connectionStatus(context, _validatorNameRegister);
    }
  }

  _validatorNameRegister() {
    FocusScope.of(context).requestFocus(new FocusNode());
    validators.registerNameUser(context, _controllerName.text, _eventSaveName);
  }

  /*Event for save name user*/
  _eventSaveName() async {
    functions.openLoading(context);
    provider.loadingBtn = true;
    await Future.delayed(Duration(milliseconds: 1500));
    Navigator.pop(context);
    provider.loadingBtn = false;
    _openRegisterEmail();
  }

  /*View Register email*/
  _openRegisterEmail() async{
    provider.nameUser = _controllerName.text;
    provider.dataUserRegister.fullName = _controllerName.text;
    await Future.delayed(Duration(milliseconds: 150));
    functions.openRegisterEmail(context);
  }

  /*View dialog select image*/
  _takePhoto() {
    imagePicker.showDialog(context);
  }

  /*Get image*/
  getImage(File? _image) {
    if(_image!=null){
      provider.imageUser=_image;
      provider.dataUserRegister.photo=_image;
    }
    return null;
  }
}