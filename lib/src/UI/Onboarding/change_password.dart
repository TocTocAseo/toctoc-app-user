import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as btnBounce;
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_onboarding.dart';
import 'package:toc_toc/src/Services/services_onboarding.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/validators.dart';

class ChangePasswordPage extends StatefulWidget{
  @override
  ChangePassword createState()=> ChangePassword();
}

class ChangePassword extends State<ChangePasswordPage>{
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderOnboarding provider;
  final servicesOnboarding = new ServicesOnboarding();
  var _controllerPasswordOld = TextEditingController();
  var _controllerPasswordNew = TextEditingController();
  var _controllerPasswordNewRepeat = TextEditingController();
  var _pwdOldFocus = FocusNode();
  var _pwdNewFocus = FocusNode();
  var _pwdNewRepeatFocus = FocusNode();

  @override
  void initState() {
    provider = Provider.of<ProviderOnboarding>(this.context,listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.viewPwdOld = true;
      provider.viewPwd = true;
      provider.viewPwdConfirm = true;
      provider.loadingBtn = false;
    });
    super.initState();
  }
  @override
  void dispose() {
    _controllerPasswordOld.dispose();
    _controllerPasswordNew.dispose();
    _controllerPasswordNewRepeat.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    provider = Provider.of<ProviderOnboarding>(this.context);
    return Scaffold(
      backgroundColor: CustomColors.black.withOpacity(0.6),
      body: Container(
        padding: EdgeInsets.only(left: 30,right: 15,top: 0,bottom: 0),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Center(
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /*Info*/
                Stack(
                  children: [
                    FadeIn(
                      duration: Duration(milliseconds: 500),
                      delay: Duration(milliseconds: 400),
                      child: Container(
                        margin: EdgeInsets.only(top: 15,right: 15),
                        padding: EdgeInsets.only(top: 25, bottom: 25, left: 20, right: 20),
                        decoration: BoxDecoration(
                          color: CustomColors.white,
                          borderRadius: BorderRadius.all(Radius.circular(15))
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            labelText(context, Strings.password_old, Strings.font_semiBold, Dimens.fontSize16, TextAlign.start, Alignment.centerLeft, CustomColors.black),
                            textFieldPwdWithoutIcon(context, CustomColors.white, CustomColors.grayBorder, CustomColors.blueDark, provider.viewPwdOld, textFieldPasswordOld(context), _showPwdOld),
                            SizedBox(height: 15),
                            labelText(context, Strings.password_new, Strings.font_semiBold, Dimens.fontSize16, TextAlign.start, Alignment.centerLeft, CustomColors.black),
                            textFieldPwdWithoutIcon(context, CustomColors.white, CustomColors.grayBorder, CustomColors.blueDark, provider.viewPwd, textFieldPasswordNew(context), _showPwdNew),
                            SizedBox(height: 15),
                            labelText(context, Strings.password_new_repeat, Strings.font_semiBold, Dimens.fontSize16, TextAlign.start, Alignment.centerLeft, CustomColors.black),
                            textFieldPwdWithoutIcon(context, CustomColors.white, CustomColors.grayBorder, CustomColors.blueDark, provider.viewPwdConfirm, textFieldPasswordNewRepeat(context), _showPwdNewConfirm),
                          ],
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: ZoomIn(
                        delay: Duration(milliseconds: 550),
                        duration: Duration(milliseconds: 500),
                        child: btnBounce.Bounce(
                          duration: Duration(milliseconds: 150),
                          onPressed: (){Navigator.pop(context);},
                          child: Image(
                            image: AssetImage('assets/images/ic_close_red.png'),
                            height: 35, width: 35, fit: BoxFit.fill,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(height: 20),
                /*Btn*/
                Row(
                  children: [
                    Expanded(child: FadeIn(duration:Duration(milliseconds: 500),delay:Duration(milliseconds: 400),child: Padding(
                      padding: const EdgeInsets.only(right: 15),
                      child: btnCustom(context, _changePassword, Strings.change_password, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 20, provider.loadingBtn),
                    ))),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  /*Show password old*/
  _showPwdOld() {
    provider.viewPwdOld=!provider.viewPwdOld;
  }

  /*Show password new*/
  _showPwdNew() {
    provider.viewPwd=!provider.viewPwd;
  }

  /*Show password new confirm*/
  _showPwdNewConfirm() {
    provider.viewPwdConfirm=!provider.viewPwdConfirm;
  }

  /*Widget text field password old*/
  Widget textFieldPasswordOld (BuildContext context) {
    return TextFormField(
      controller: _controllerPasswordOld,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: Strings.password,
          hintStyle: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blackText
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize15,
          color: CustomColors.blackText
      ),
      maxLines: 1,
      textAlign: TextAlign.start,
      obscureText: provider.viewPwdOld,
      keyboardType: TextInputType.text,
      focusNode: _pwdOldFocus,
    );
  }

  /*Widget text field password*/
  Widget textFieldPasswordNew (BuildContext context) {
    return TextFormField(
      controller: _controllerPasswordNew,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: Strings.password,
          hintStyle: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blackText
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize15,
          color: CustomColors.blackText
      ),
      maxLines: 1,
      textAlign: TextAlign.start,
      obscureText: provider.viewPwd,
      keyboardType: TextInputType.text,
      focusNode: _pwdNewFocus,
    );
  }

  /*Widget text field password repeat*/
  Widget textFieldPasswordNewRepeat (BuildContext context) {
    return TextFormField(
      controller: _controllerPasswordNewRepeat,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: Strings.password,
          hintStyle: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blackText
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize15,
          color: CustomColors.blackText
      ),
      maxLines: 1,
      textAlign: TextAlign.start,
      obscureText: provider.viewPwdConfirm,
      keyboardType: TextInputType.text,
      focusNode: _pwdNewRepeatFocus,
    );
  }

  /*Change password*/
  _changePassword() {
    if(!provider.loadingBtn){
      validators.connectionStatus(context, _validatorChangePassword);
    }
  }

  _validatorChangePassword() {
    validators.changePassword(context, _controllerPasswordOld.text, _controllerPasswordNew.text, _controllerPasswordNewRepeat.text, _eventChangePassword);
  }

  /*Event for change password*/
  _eventChangePassword() async {
    functions.openLoading(context);
    provider.loadingBtn = true;
    await Future.delayed(Duration(milliseconds: 1500));
    Navigator.pop(context);
    provider.loadingBtn = false;
    Navigator.pop(context);
  }
}