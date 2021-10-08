import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:pinput/pin_put/pin_put.dart';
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

class RegisterVerificationCodePage extends StatefulWidget {
  RegisterVerificationCode createState() => RegisterVerificationCode();
}
class RegisterVerificationCode extends State<RegisterVerificationCodePage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderOnboarding provider;
  final servicesOnboarding = new ServicesOnboarding();
  var _controllerCode = TextEditingController();
  var _codeFocus = FocusNode();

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
    _controllerCode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    provider = Provider.of<ProviderOnboarding>(this.context);
    return WillPopScope(
      onWillPop: (){return;} as Future<bool> Function()?,
      child: Scaffold(
        key: _scaffoldKey,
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
              child: Center(
                child: FadeIn(
                  duration: Duration(milliseconds: 400),
                  delay: Duration(milliseconds: 250),
                  child: Image(
                    fit: BoxFit.fill,
                    width: 170, height: 170,
                    image: AssetImage('assets/images/img_background_code_phone.png'),
                  ),
                ),
              ),
            ),
            /*Body form*/
            Center(child: SingleChildScrollView(child: _items())),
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
            SizedBox(height: 20),
            labelText(context, Strings.insert_code_phone+provider.phoneVerify.toString().substring(0,3)+' xxx xxxx', Strings.font_book, Dimens.fontSize17, TextAlign.center, Alignment.center, CustomColors.blackText),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: labelText(context, Strings.code_confirm, Strings.font_book, Dimens.fontSize15, TextAlign.start, Alignment.centerLeft, CustomColors.blue),
            ),
            SizedBox(height: 10),
            textFieldCode(context),
            SizedBox(height: 30),
            labelTextOnTapUnderLine(context, Strings.resend_code, Strings.font_medium, Dimens.fontSize15, TextAlign.center, Alignment.bottomCenter, CustomColors.blackText, _resendCode),
            SizedBox(height: 30),
            Row(
              children: [
                Expanded(child: btnCustom(context, _sendVerificationCode, Strings.continue_tour, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 20, provider.loadingBtn)),
              ],
            )
          ],
        ),
      ),
    );
  }

  /*Widget text fields code*/
  Widget textFieldCode (BuildContext context) {
    return Container(
      child: PinPut(
        fieldsCount: 4,
        autofocus: true,
        inputFormatters: <TextInputFormatter>[
          WhitelistingTextInputFormatter.digitsOnly,
        ],
        fieldsAlignment: MainAxisAlignment.center,
        onSubmit: (String pin) => print('object'),
        focusNode: _codeFocus,
        controller: _controllerCode,
        textStyle: TextStyle(
            fontSize: Dimens.fontSize30,
            fontFamily: Strings.font_book,
            color: CustomColors.blackText
        ),
        eachFieldPadding: EdgeInsets.all(7),
        eachFieldMargin: EdgeInsets.all(5),
        eachFieldHeight: 55,
        eachFieldWidth: 55,
        submittedFieldDecoration: decorationTextFieldCodePhone.copyWith(
          borderRadius: BorderRadius.circular(10.0),
        ),
        selectedFieldDecoration: decorationTextFieldCodePhone,
        followingFieldDecoration: decorationTextFieldCodePhone.copyWith(
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(
            color: CustomColors.grayBorder,
          ),
        ),
      ),
    );
  }

  /*Resend code*/
  _resendCode() async{
    provider.loadingBtn = true;
    functions.openLoading(context);
    await Future.delayed(Duration(milliseconds: 1500));
    Navigator.pop(context);
    provider.loadingBtn = false;
    functions.openSnackBarInfo(context, 'Código enviado correctamente.', CustomColors.green, 'ic_happy.png');
  }

  /*Send verification code phone*/
  _sendVerificationCode() {
    if(!provider.loadingBtn){
      validators.connectionStatus(context, _validatorVerificationCodeRegister);
    }
  }

  _validatorVerificationCodeRegister() {
    FocusScope.of(context).requestFocus(new FocusNode());
    validators.verifyCode(context, _controllerCode.text, _eventSaveVerificationCode);
  }

  _eventCloseDialog() {provider.loadingBtn = false;}

  /*Event for save verification code*/
  _eventSaveVerificationCode() async {
    provider.loadingBtn = true;
    var request = await servicesOnboarding.verifyCode(context, provider.emailRecovery, _controllerCode.text, _eventCloseDialog);
    if(request){
      provider.loadingBtn = false;
      _openWelcomeUser();
    }else{
      provider.loadingBtn = false;
    }
  }

  /*View Welcome User*/
  _openWelcomeUser() async{
    await Future.delayed(Duration(milliseconds: 150));
    functions.openWelcomeUser(context);
  }

}