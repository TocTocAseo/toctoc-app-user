import 'package:animate_do/animate_do.dart';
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

class RegisterEmailPage extends StatefulWidget {
  RegisterEmail createState() => RegisterEmail();
}
class RegisterEmail extends State<RegisterEmailPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderOnboarding provider;
  final servicesOnboarding = new ServicesOnboarding();
  var _controllerEmail = TextEditingController();
  var _emailFocus = FocusNode();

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
    _controllerEmail.dispose();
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
                    fit: BoxFit.cover,
                    width: 200, height: 140,
                    image: AssetImage('assets/images/img_background_email.png'),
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
            SizedBox(height: 70),
            textFieldOnboarding(context, textFieldEmail(context)),
            SizedBox(height: 70),
            Row(
              children: [
                Expanded(child: btnCustom(context, _sendEmailRegister, Strings.continue_tour, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 20, provider.loadingBtn)),
              ],
            )
          ],
        ),
      ),
    );
  }

  /*Widget text field email*/
  Widget textFieldEmail (BuildContext context) {
    return TextFormField(
      controller: _controllerEmail,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(0),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          labelText: Strings.email,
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
      keyboardType: TextInputType.emailAddress,
      focusNode: _emailFocus,
    );
  }

  /*Send email register*/
  _sendEmailRegister() {
    if(!provider.loadingBtn){
      validators.connectionStatus(context, _validatorEmailRegister);
    }
  }

  _validatorEmailRegister() {
    FocusScope.of(context).requestFocus(new FocusNode());
    validators.registerEmailUser(context, _controllerEmail.text, _eventSaveEmail);
  }

  _eventCloseDialog() {provider.loadingBtn = false;}

  /*Event for save email user*/
  _eventSaveEmail() async {
    provider.loadingBtn = true;
    await Future.delayed(Duration(milliseconds: 500));
    provider.loadingBtn = false;
    _openRegisterPhone();
    /*var request = await servicesOnboarding.validateEmail(context, _controllerEmail.text, Strings.type_app, _eventCloseDialog);
    if(request){
      provider.loadingBtn = false;
      _openRegisterPhone();
    }else{
      provider.loadingBtn = false;
    }*/
  }

  /*View Register phone*/
  _openRegisterPhone() async{
    provider.dataUserRegister.email = _controllerEmail.text;
    await Future.delayed(Duration(milliseconds: 150));
    functions.openRegisterPhone(context);
  }

}