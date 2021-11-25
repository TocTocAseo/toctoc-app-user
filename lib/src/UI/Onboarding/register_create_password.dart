import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_onboarding.dart';
import 'package:toc_toc/src/Services/services_onboarding.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/validators.dart';

class RegisterCreatePasswordPage extends StatefulWidget {
  RegisterCreatePassword createState() => RegisterCreatePassword();
}
class RegisterCreatePassword extends State<RegisterCreatePasswordPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderOnboarding provider;
  final servicesOnboarding = new ServicesOnboarding();
  var _controllerPassword = TextEditingController();
  var _controllerPasswordRepeat = TextEditingController();
  var _pwdFocus = FocusNode();
  var _pwdRepeatFocus = FocusNode();

  @override
  void initState() {
    provider = Provider.of<ProviderOnboarding>(this.context,listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.viewPwd = true;
      provider.viewPwdConfirm = true;
      provider.loadingBtn = false;
      provider.acceptTerms = false;
    });
    super.initState();
  }

  @override
  void dispose() {
    _controllerPassword.dispose();
    _controllerPasswordRepeat.dispose();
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
              child: Center(
                child: FadeIn(
                  duration: Duration(milliseconds: 400),
                  delay: Duration(milliseconds: 250),
                  child: Image(
                    fit: BoxFit.fill,
                    width: 140, height: 180,
                    image: AssetImage('assets/images/img_background_password.png'),
                  ),
                ),
              ),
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
            SizedBox(height: 60),
            textFieldPasswordOnboarding(context, textFieldPassword(context), provider.viewPwd, _showPwd),
            SizedBox(height: 5),
            Text("*Tu contraseña debe tener 8 carácteres, una mayúscula, una minúscula y un número", style: TextStyle(
                fontFamily:Strings.font_book,
                fontSize: Dimens.fontSize10,
                color: CustomColors.blue
            ),),
            SizedBox(height: 30),
            textFieldPasswordOnboarding(context, textFieldPasswordConfirm(context), provider.viewPwdConfirm, _showPwdConfirm),
            SizedBox(height: 15),
            acceptTerms(context, provider.acceptTerms, _acceptTerms),
            SizedBox(height: 40),
            Row(
              children: [
                Expanded(child: btnCustom(context, _createRegister, Strings.register_account, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 20, provider.loadingBtn)),
              ],
            )
          ],
        ),
      ),
    );
  }

  /*Widget text field password*/
  Widget textFieldPassword (BuildContext context) {
    return TextFormField(
      controller: _controllerPassword,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          labelText: Strings.password,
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
      maxLines: 1,
      textAlign: TextAlign.start,
      obscureText: provider.viewPwd,
      keyboardType: TextInputType.text,
      focusNode: _pwdFocus,
    );
  }

  /*Show password*/
  _showPwd() {
    provider.viewPwd=!provider.viewPwd;
  }

  /*Widget text field password confirm*/
  Widget textFieldPasswordConfirm (BuildContext context) {
    return TextFormField(
      controller: _controllerPasswordRepeat,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          labelText: Strings.confirm_password,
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
      maxLines: 1,
      textAlign: TextAlign.start,
      obscureText: provider.viewPwdConfirm,
      keyboardType: TextInputType.text,
      focusNode: _pwdRepeatFocus,
    );
  }

  /*Show password confirm*/
  _showPwdConfirm() {
    provider.viewPwdConfirm=!provider.viewPwdConfirm;
  }

  /*Accept terms*/
  _acceptTerms() {
    provider.acceptTerms=!provider.acceptTerms;
  }

  /*Create register*/
  _createRegister() {
    if(!provider.loadingBtn){
      validators.connectionStatus(context, _validatorCreateRegister);
    }
  }

  _validatorCreateRegister() {
    FocusScope.of(context).requestFocus(new FocusNode());
    validators.createNewPwdUser(context, _controllerPassword.text, _controllerPasswordRepeat.text, provider.acceptTerms, _eventCreateRegister);
  }

  _eventCloseDialog() {provider.loadingBtn = false;}

  /*Event for create register*/
  _eventCreateRegister() async {
    provider.loadingBtn = true;
    var request = await servicesOnboarding.register(context, provider.dataUserRegister.fullName!, provider.dataUserRegister.email!, provider.dataUserRegister.phone,
        _controllerPassword.text, provider.dataUserRegister.photo, Strings.type_app, _eventCloseDialog);
    if(request){
      var req = await servicesOnboarding.validatePhone(context, provider.dataUserRegister.phone!, _eventCloseDialog);
      if(req){
        provider.loadingBtn = false;
        _openValidateCodePhone();
      }else{
        provider.loadingBtn = false;
      }

    }else{
      provider.loadingBtn = false;
    }
  }

  /*View Validate Code Phone*/
  _openValidateCodePhone() async{
    provider.emailRecovery = provider.dataUserRegister.email;
    await Future.delayed(Duration(milliseconds: 150));
    functions.openVerificationCodePhone(context);
  }
}