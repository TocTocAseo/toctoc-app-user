
import 'dart:convert';
import 'dart:ui';

import 'package:animate_do/animate_do.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_login_facebook/flutter_login_facebook.dart';
import 'package:provider/provider.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:toc_toc/src/Providers/provider_onboarding.dart';
import 'package:toc_toc/src/Services/services_onboarding.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';
import 'package:toc_toc/src/Utils/validators.dart';

class SelectAccessPage extends StatefulWidget {
  SelectAccess createState() => SelectAccess();
}

class SelectAccess extends State<SelectAccessPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  ProviderOnboarding? provider;
  final servicesOnboarding = new ServicesOnboarding();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  var fbLogin = FacebookLogin();

  @override
  void initState() {
    provider = Provider.of<ProviderOnboarding>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {});
    super.initState();
  }

  @override
  void dispose() {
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
      backgroundColor: CustomColors.white,
    );
  }

  Widget _body(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: Stack(
        children: [
          /*Background*/
          Image(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.cover,
              image: AssetImage('assets/images/img_background_login.jpg')),
          /*Logo*/
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 60),
              child: BounceInDown(
                duration: Duration(milliseconds: 500),
                delay: Duration(milliseconds: 100),
                child: Image(
                    height: 40,
                    width: 160,
                    fit: BoxFit.fill,
                    image: AssetImage('assets/images/img_logo_toctoc.png')),
              ),
            ),
          ),
          /*Container Options*/
          FadeIn(
            duration: Duration(milliseconds: 500),
            delay: Duration(milliseconds: 100),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.only(
                  left: 25,
                  right: 25,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15)),
                  child: Container(
                    height: MediaQuery.of(context).size.height * .60,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15))),
                    child: Container(
                        decoration: BoxDecoration(
                          color: CustomColors.white.withOpacity(.4),
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(15),
                              topRight: Radius.circular(15)),
                        ),
                        child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                            child: SingleChildScrollView(
                                physics: BouncingScrollPhysics(),
                                child: _items()))),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _items() {
    return Container(
      padding: const EdgeInsets.only(top: 15, bottom: 15),
      child: AnimationLimiter(
        child: Column(
          children: AnimationConfiguration.toStaggeredList(
            duration: const Duration(milliseconds: 220),
            delay: Duration(milliseconds: 70),
            childAnimationBuilder: (widget) => SlideAnimation(
              verticalOffset: 50.0,
              child: FadeInAnimation(
                child: widget,
              ),
            ),
            children: [
              labelText(
                  context,
                  Strings.welcome,
                  Strings.font_bold,
                  Dimens.fontSize23,
                  TextAlign.center,
                  Alignment.center,
                  CustomColors.blueDark),
              labelText(
                  context,
                  Strings.want_enter,
                  Strings.font_medium,
                  Dimens.fontSize16,
                  TextAlign.center,
                  Alignment.center,
                  CustomColors.blueDark),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                      child: Padding(
                          padding: EdgeInsets.only(left: 25, right: 25),
                          child: btnCustom(
                              context,
                              _openLogin,
                              Strings.email,
                              CustomColors.blueDark,
                              CustomColors.blueDark,
                              CustomColors.white,
                              Strings.font_medium,
                              Dimens.fontSize17,
                              TextAlign.center,
                              30,
                              false))),
                ],
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                      child: Padding(
                    padding: EdgeInsets.only(left: 25, right: 25),
                    child: btnCustom(
                        context,
                        _openHome,
                        Strings.explore,
                        CustomColors.blue,
                        CustomColors.blue,
                        CustomColors.white,
                        Strings.font_medium,
                        Dimens.fontSize17,
                        TextAlign.center,
                        30,
                        false),
                  )),
                ],
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                      child: Padding(
                          padding: EdgeInsets.only(left: 25, right: 25),
                          child: btnCustom(
                              context,
                              _openRegister,
                              Strings.register,
                              CustomColors.white,
                              CustomColors.white,
                              CustomColors.blue,
                              Strings.font_medium,
                              Dimens.fontSize17,
                              TextAlign.center,
                              65,
                              false))),
                ],
              ),
              SizedBox(height: 25),
              dividerBlack(context),
              SizedBox(height: 25),
              /*Buttons login social media*/
              Container(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    btnCustomCircular(context, 'assets/images/ic_facebook.png',
                        CustomColors.white, 45,_openLoginFacebook),// ),
                    SizedBox(width: 30),
                    Visibility(
                        visible: utils.platformDevice(context) ==
                                Strings.platform_android
                            ? true
                            : false,
                        child: btnCustomCircular(
                            context,
                            'assets/images/ic_google.png',
                            CustomColors.white,
                            45, () {
                          _openLoginGoogle();
                        })),
                    Visibility(
                        visible: utils.platformDevice(context) ==
                                Strings.platform_android
                            ? false
                            : true,
                        child: btnCustomCircular(
                            context,
                            'assets/images/ic_apple.png',
                            CustomColors.white,
                            45,
                            _openLoginApple)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /*View login*/
  _openLogin() {
    functions.openLogin(context);
  }

  /*View home*/
  _openHome() {
    prefs.uidUser = "1";
    if (prefs.viewWelcomeHome == "0") {
      functions.openWelcomeHome(context);
    } else {
      functions.openHomeSinceWelcome(context);
    }
  }

  /*View register*/
  _openRegister() {
    functions.openRegisterName(context);
  }

  /*View login apple*/
  _openLoginApple() async {
    final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ]
    );
    sendAppleCode(credential.authorizationCode);

  }
  sendAppleCode(String code )async{
    var request = await servicesOnboarding.appleCode(context, code);
      if (request??false) {
        if (prefs.viewWelcomeHome == "0") {
          functions.openWelcomeHome(context);
        } else {
          functions.openHomeSinceWelcome(context);
        }
      } else {
        functions.openSnackBarInfo(context, Strings.validApple, CustomColors.red, 'ic_sad.png');
      }
  }

  /*View login facebook*/
  void _openLoginFacebook() async {

    final res = await fbLogin.logIn(permissions: [
      FacebookPermission.publicProfile,
      FacebookPermission.email,
    ]);
    signOutFb();

    try{
      switch (res.status) {
        case FacebookLoginStatus.success:
          final FacebookAccessToken accessToken = res.accessToken!;
          getUserInfoFB(context, accessToken.token);
          break;
        case FacebookLoginStatus.cancel:
          break;
        case FacebookLoginStatus.error:
          print('Error while log in: ${res.error}');
          break;
      }
    }catch(e){
      print('Error while log in Face: $e');
    }
  }

  void signOutFb() async{
    await fbLogin.logOut();
  }

  void getUserInfoFB(BuildContext context, String token) async{
    final response = await http.get(Uri.parse('https://graph.facebook.com/v2.12/me?fields=name,first_name,last_name,email&access_token=$token'));
    final profile = json.decode(response.body);
    if(profile['email'] != null && profile['name'] != null){
      var request = await servicesOnboarding.register(context,profile['name'],
          profile['email'], '0', '0', null, Strings.type_fb, _eventCloseDialog);
      if (request) {
        var request = await servicesOnboarding.login(context, profile['email'], '0',
            Strings.type_fb, (){Navigator.pop(context);}, (){Navigator.pop(context);});
        if (request) {
          if (prefs.viewWelcomeHome == "0") {
            functions.openWelcomeHome(context);
          } else {
            functions.openHomeSinceWelcome(context);
          }
        } else {
        }
      }
   // _eventCreateRegisterFacebook(profile);

    }else{
      functions.openSnackBarInfo(context, Strings.error_generic, CustomColors.red, 'ic_sad.png');
    }
  }



  static GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: [
      'email'
    ],
  );
/*  View login google*/
  Future _openLoginGoogle() async {
     _googleSignIn.signOut();
    final googleUser = await _googleSignIn.signIn();
    print (googleUser);
    final GoogleSignInAuthentication googleAuth =
    await googleUser!.authentication;
    final AuthCredential credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final user = (await _firebaseAuth.signInWithCredential(credential)).user;
    _eventCreateRegister(user);
    return user;

  }

  _eventCloseDialog() {

  }

  /*Event for validate email*/
  _eventValidateEmail(user) async {
    functions.openLoadingAnimated(context);
    _createRegister(user);
    var request = await servicesOnboarding.validateEmail(context, user.email, Strings.type_gm, _eventCloseDialog);
    if(request){
      _createRegister(user);
    }else{
      _login(user);
    }
  }

  _login(user)async {
    var request = await servicesOnboarding.login(context, user.email, '0',
        Strings.type_gm, _eventCloseDialog, _eventCloseDialog);
    if (request) {
      Navigator.pop(context);
      if (prefs.viewWelcomeHome == "0") {
        functions.openWelcomeHome(context);
      } else {
        functions.openHomeSinceWelcome(context);
      }
    } else {
      functions.openLogin(context);

    }

    //validators.connectionStatus(context, _validatorLogin);
  }

  _validatorLogin(user) {
    FocusScope.of(context).requestFocus(new FocusNode());
    validators.login(context, user.email, '0', _eventLogin);
  }

  /*Event for login user*/
  _eventLogin(user) async {
    var request = await servicesOnboarding.login(context, user.email, '0',
        Strings.type_gm, _eventCloseDialog, _eventCloseDialog);
    if (request) {
      Navigator.pop(context);
      if (prefs.viewWelcomeHome == "0") {
        functions.openWelcomeHome(context);
      } else {
        functions.openHomeSinceWelcome(context);
      }
    } else {
      Navigator.pop(context);
    }
  }

  /*Create register*/
  _createRegister(user) {
    validators.connectionStatus(context, () {
      _eventCreateRegister(user);
    });
  }

  /*Event for create register*/
  _eventCreateRegister(user) async {
    var request = await servicesOnboarding.validateEmail(context,
        user.email, Strings.type_gm, _eventCloseDialog);
    if (!request) {
      var req= await servicesOnboarding.register(context, user.displayName,
          user.email, '0', '0', null, Strings.type_gm, _eventCloseDialog);
      if(req){
        var request = await servicesOnboarding.login(context, user.email, '0',
            Strings.type_gm, (){Navigator.pop(context);}, (){Navigator.pop(context);});
        if (request) {
          if (prefs.viewWelcomeHome == "0") {
            functions.openWelcomeHome(context);
          } else {
            functions.openHomeSinceWelcome(context);
          }
        }
      }
    }else{
      var request = await servicesOnboarding.login(context, user.email, '0',
          Strings.type_gm, (){Navigator.pop(context);}, (){Navigator.pop(context);});
      if (request) {
        if (prefs.viewWelcomeHome == "0") {
          functions.openWelcomeHome(context);
        } else {
          functions.openHomeSinceWelcome(context);
        }
      }
    }
  }
}
