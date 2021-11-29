import 'package:flutter/material.dart';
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

class RestorePasswordPage extends StatefulWidget {
  RestorePassword createState() => RestorePassword();
}
class RestorePassword extends State<RestorePasswordPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderOnboarding provider;
  final servicesOnboarding = new ServicesOnboarding();
  var _controllerPwd = TextEditingController();
  var _controllerPwdConfirm = TextEditingController();
  var _pwdFocus = FocusNode();
  var _pwdConfirmFocus = FocusNode();

  @override
  void initState() {
    provider = Provider.of<ProviderOnboarding>(this.context,listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.loadingBtn = false;
    });
    super.initState();
  }

  @override
  void dispose() {
    _controllerPwd.dispose();
    _controllerPwdConfirm.dispose();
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
              color: CustomColors.blue,
            ),
            /*Header*/
            SingleChildScrollView(child: bodyFormRecovery(context,_items(),provider.loadingBtn)),
          ],
        ),
      ),
    );
  }

  _items() {
    return Container(
      child: Column(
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
            labelText(context, Strings.recovery_pwd, Strings.font_semiBold, Dimens.fontSize23, TextAlign.center, Alignment.center, CustomColors.white),
            SizedBox(height: 15),
            labelText(context, Strings.write_new_pwd, Strings.font_medium, Dimens.fontSize14, TextAlign.center, Alignment.center, CustomColors.white),
            SizedBox(height: 35),
            Padding(padding:EdgeInsets.only(left: 10),child: labelText(context, Strings.password, Strings.font_book, Dimens.fontSize14, TextAlign.start, Alignment.centerLeft, CustomColors.white)),
            Padding(padding:EdgeInsets.only(left: 10,right: 10),child: textFieldPwd(context, CustomColors.white.withOpacity(.5), CustomColors.white, CustomColors.white, 'assets/images/ic_pwd_white.png', provider.viewPwd, textFieldPassword(context), _showPwd)),
            SizedBox(height: 5),
            Text("*Tu contraseña debe tener 8 carácteres, una mayúscula, una minúscula y un número", style: TextStyle(
                fontFamily:Strings.font_book,
                fontSize: Dimens.fontSize10,
                color: CustomColors.white
            ),),
            SizedBox(height: 20),
            Padding(padding:EdgeInsets.only(left: 10),child: labelText(context, Strings.confirm_password, Strings.font_book, Dimens.fontSize14, TextAlign.start, Alignment.centerLeft, CustomColors.white)),
            Padding(padding:EdgeInsets.only(left: 10,right: 10),child: textFieldPwd(context, CustomColors.white.withOpacity(.5), CustomColors.white, CustomColors.white, 'assets/images/ic_pwd_white.png', provider.viewPwdConfirm, textFieldPasswordConfirm(context), _showPwdConfirm)),
            SizedBox(height: 35),
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Row(
                children: [
                  Expanded(child: btnCustom(context, _createNewPwd, Strings.accept, CustomColors.blueDark, CustomColors.blueDark, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 20, provider.loadingBtn)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /*Widget text field password*/
  Widget textFieldPassword (BuildContext context) {
    return TextFormField(
      controller: _controllerPwd,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: Strings.password,
          hintStyle: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.white.withOpacity(.7)
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize15,
          color: CustomColors.white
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
      controller: _controllerPwdConfirm,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: Strings.password,
          hintStyle: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.white.withOpacity(.7)
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize15,
          color: CustomColors.white
      ),
      maxLines: 1,
      textAlign: TextAlign.start,
      obscureText: provider.viewPwdConfirm,
      keyboardType: TextInputType.text,
      focusNode: _pwdConfirmFocus,
    );
  }

  /*Show password confirm*/
  _showPwdConfirm() {
    provider.viewPwdConfirm=!provider.viewPwdConfirm;
  }

  /*Create new password*/
  _createNewPwd() {
    if(!provider.loadingBtn){
      validators.connectionStatus(context, _validatorCreateNewPwd);
    }
  }

  _validatorCreateNewPwd() {
    FocusScope.of(context).requestFocus(new FocusNode());
    validators.createNewPwd(context, _controllerPwd.text, _controllerPwdConfirm.text, _eventCreateNewPwd);
  }

  _eventCloseDialog() {provider.loadingBtn = false;}

  /*Event for create new pwd*/
  _eventCreateNewPwd() async {
    provider.loadingBtn = true;
    var request = await servicesOnboarding.updatePwd(context, provider.emailRecovery, _controllerPwd.text, _eventCloseDialog);
    if(request){
      provider.loadingBtn = false;
      _openLogin();
    }else{
      provider.loadingBtn = false;
    }
  }

  /*View Login*/
  _openLogin() async{
    await Future.delayed(Duration(milliseconds: 3000));
    functions.openLoginReset(context);
  }

}