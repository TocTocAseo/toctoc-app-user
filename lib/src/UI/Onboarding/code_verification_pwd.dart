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

class CodeVerificationPwdPage extends StatefulWidget {
  CodeVerificationPwd createState() => CodeVerificationPwd();
}

class CodeVerificationPwd extends State<CodeVerificationPwdPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderOnboarding provider;
  final servicesOnboarding = new ServicesOnboarding();
  var _codeController = TextEditingController();
  var _codeFocus = FocusNode();

  @override
  void initState() {
    provider = Provider.of<ProviderOnboarding>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.loadingBtn = false;
    });
    super.initState();
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    provider = Provider.of<ProviderOnboarding>(this.context);
    return Scaffold(
      key: _scaffoldKey,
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
              color: CustomColors.blue,
            ),
            /*Header*/
            SingleChildScrollView(
                child:
                    bodyFormRecovery(context, _items(), provider.loadingBtn)),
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
            labelText(
                context,
                Strings.recovery_pwd,
                Strings.font_semiBold,
                Dimens.fontSize23,
                TextAlign.center,
                Alignment.center,
                CustomColors.white),
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: labelText(
                  context,
                  Strings.message_code_email,
                  Strings.font_medium,
                  Dimens.fontSize16,
                  TextAlign.center,
                  Alignment.center,
                  CustomColors.white),
            ),
            SizedBox(height: 35),
            Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: textFieldCode(context)),
            SizedBox(height: 35),
            labelTextOnTapUnderLine(
                context,
                Strings.resend_code,
                Strings.font_medium,
                Dimens.fontSize15,
                TextAlign.center,
                Alignment.bottomCenter,
                CustomColors.blackText,
                _eventSavePhone),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: Row(
                children: [
                  Expanded(
                      child: btnCustom(
                          context,
                          _sendCodeVerification,
                          Strings.verify,
                          CustomColors.blueDark,
                          CustomColors.blueDark,
                          CustomColors.white,
                          Strings.font_semiBold,
                          Dimens.fontSize19,
                          TextAlign.center,
                          20,
                          provider.loadingBtn)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /*Resend code*/
  _eventSavePhone() async {
    functions.openRecoveryPwd(context);
  }
  /*Widget text fields code*/
  Widget textFieldCode(BuildContext context) {
    return Container(
      child: PinPut(
        fieldsCount: 4,
        autofocus: true,
        inputFormatters: <TextInputFormatter>[],
        fieldsAlignment: MainAxisAlignment.center,
        onSubmit: (String pin) => print('object'),
        focusNode: _codeFocus,
        controller: _codeController,
        textStyle: TextStyle(
            fontSize: Dimens.fontSize35,
            fontFamily: Strings.font_book,
            color: CustomColors.white),
        eachFieldPadding: EdgeInsets.all(10),
        eachFieldMargin: EdgeInsets.all(7),
        eachFieldHeight: 60,
        eachFieldWidth: 60,
        submittedFieldDecoration: decorationTextFieldCode.copyWith(
          borderRadius: BorderRadius.circular(5.0),
        ),
        selectedFieldDecoration: decorationTextFieldCode,
        followingFieldDecoration: decorationTextFieldCode.copyWith(
          borderRadius: BorderRadius.circular(5.0),
          border: Border.all(
            color: CustomColors.blueOpaque,
          ),
        ),
      ),
    );
  }

  /*Send code verification*/
  _sendCodeVerification() {
    if (!provider.loadingBtn) {
      validators.connectionStatus(context, _validatorCodeVerification);
    }
  }

  _validatorCodeVerification() {
    FocusScope.of(context).requestFocus(new FocusNode());
    validators.verifyCode(
        context, _codeController.text, _eventVerificationCode);
  }

  _eventCloseDialog() {
    provider.loadingBtn = false;
  }

  /*Event for verify code*/
  _eventVerificationCode() async {
    provider.loadingBtn = true;
    var request = await servicesOnboarding.verifyCode(context,
        provider.emailRecovery, _codeController.text, _eventCloseDialog);
    if (request) {
      provider.loadingBtn = false;
      _openRestorePassword();
    } else {
      provider.loadingBtn = false;
    }
  }

  /*View Restore password*/
  _openRestorePassword() {
    functions.openRestorePwd(context);
  }
}
