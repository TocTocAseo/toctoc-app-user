import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_onboarding.dart';
import 'package:toc_toc/src/Services/services_onboarding.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_default.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/validators.dart';

class RecoveryPasswordPage extends StatefulWidget {
  RecoveryPassword createState() => RecoveryPassword();
}
class RecoveryPassword extends State<RecoveryPasswordPage> {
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
          labelText(context, Strings.please_email, Strings.font_medium, Dimens.fontSize16, TextAlign.center, Alignment.center, CustomColors.white),
          SizedBox(height: 35),
          Padding(padding: const EdgeInsets.only(left: 10, right: 10),child: textField(context, CustomColors.blueOpaque.withOpacity(.5), CustomColors.blueOpaque, 'assets/images/ic_email_white.png', textFieldEmail(context))),
          SizedBox(height: 35),
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Row(
              children: [
                Expanded(child: btnCustom(context, _sendEmailRecovery, Strings.send, CustomColors.blueDark, CustomColors.blueDark, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 20, provider.loadingBtn)),
              ],
            ),
          ),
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
          hintText: Strings.email,
          hintStyle: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.white.withOpacity(.6)
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize15,
          color: CustomColors.white
      ),
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.emailAddress,
      focusNode: _emailFocus,
    );
  }

  /*Send email recovery*/
  _sendEmailRecovery() {
    if(!provider.loadingBtn){
      validators.connectionStatus(context, _validatorRecovery);
    }
  }

  _validatorRecovery() {
    FocusScope.of(context).requestFocus(new FocusNode());
    validators.recoveryPwd(context, _controllerEmail.text, _eventRecovery);
  }

  _eventCloseDialog() {provider.loadingBtn = false;}

  /*Event for recovery pwd*/
  _eventRecovery() async {
    provider.loadingBtn = true;
    var request = await servicesOnboarding.recoveryPwd(context, _controllerEmail.text, _eventCloseDialog, _openVerificationCodeRecovery);
    if(request){
      provider.loadingBtn = false;
    }else{
      provider.loadingBtn = false;
    }
  }

  /*View Verification Code Recovery Password*/
  _openVerificationCodeRecovery() async{
    provider.emailRecovery = _controllerEmail.text;
    Navigator.pop(context);
    await Future.delayed(Duration(milliseconds: 500));
    functions.openVerificationCodePwd(context);
  }

}