import 'dart:convert';
import 'dart:ui';

import 'package:animate_do/animate_do.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_login_facebook/flutter_login_facebook.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:toc_toc/src/Models/data_user_VO.dart';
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


class LoginPage extends StatefulWidget {
  Login createState() => Login();
}
class Login extends State<LoginPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  BuildContext? scaffoldContext;
  var _controllerEmail = TextEditingController();
  var _controllerPassword = TextEditingController();
  var _emailFocus = FocusNode();
  var _passwordFocus = FocusNode();
  late ProviderOnboarding provider;
  final servicesOnboarding = new ServicesOnboarding();
  //Auth facebook y google
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  var fbLogin = FacebookLogin();

  @override
  void initState() {
    provider = Provider.of<ProviderOnboarding>(this.context,listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.viewPwd = true;
      provider.loadingBtn = false;
    });
    super.initState();
  }

  @override
  void dispose() {
    _controllerEmail.dispose();
    _controllerPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    provider = Provider.of<ProviderOnboarding>(this.context);
    return Scaffold(
      key: _scaffoldKey,
      body: Builder(
        builder: (context){
          scaffoldContext = context;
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
              image: AssetImage('assets/images/img_background_login.jpg')
          ),
          /*Container Options*/
          FadeIn(
            duration: Duration(milliseconds: 500),
            delay: Duration(milliseconds: 100),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.only(left: 25, right: 25,),
                child: ClipRRect(
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(15)),
                  child: Container(
                    height: MediaQuery.of(context).size.height*.60,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(15))
                    ),child: Container(
                    height: MediaQuery.of(context).size.height*.60,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(15))
                    ),
                    child: Container(decoration: BoxDecoration(
                      color: CustomColors.white.withOpacity(.4),borderRadius: BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(15)),
                    ),child: BackdropFilter(filter: ImageFilter.blur(sigmaX:1, sigmaY: 1),
                        child: SingleChildScrollView(physics:BouncingScrollPhysics(),child: _items()))),
                  ),
                  ),
                ),
              ),
            ),
          ),
          /*App bar*/
          Align(alignment:Alignment.topCenter,child: aapBarOnlyBackWithoutSafeArea(context)),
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
              labelText(context, Strings.welcome, Strings.font_bold, Dimens.fontSize23, TextAlign.center, Alignment.center, CustomColors.blueDark),
              labelText(context, Strings.please_email, Strings.font_medium, Dimens.fontSize14, TextAlign.center, Alignment.center, CustomColors.blueDark),
              SizedBox(height: 20),
              Padding(padding: const EdgeInsets.only(left: 20, right: 20),child: textField(context, CustomColors.white.withOpacity(.4), CustomColors.white, 'assets/images/ic_email.png', textFieldEmail(context))),
              SizedBox(height: 10),
              Padding(padding: const EdgeInsets.only(left: 20, right: 20),child: textFieldPwd(context, CustomColors.white.withOpacity(.4), CustomColors.white, CustomColors.blue, 'assets/images/ic_pwd.png', provider.viewPwd, textFieldPassword(context), _showPwd)),
              SizedBox(height: 10),
              Padding(padding: const EdgeInsets.only(left: 20, right: 20),child: labelTextOnTap(context, Strings.remember_pwd, Strings.font_medium, Dimens.fontSize15, TextAlign.end, Alignment.centerRight, CustomColors.blueDark, _openRememberPwd)),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Row(
                  children: [
                    Expanded(child: btnCustom(context, _login, Strings.continue_tour, CustomColors.blueDark, CustomColors.blueDark, CustomColors.white, Strings.font_medium, Dimens.fontSize16, TextAlign.center, 40, provider.loadingBtn)),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Row(
                  children: [
                    Expanded(child: btnCustom(context, _openRegister, Strings.register, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_medium, Dimens.fontSize16, TextAlign.center, 40, false)),
                  ],
                ),
              ),
              SizedBox(height: 20),
              SizedBox(height: 25),
              dividerWhite(context),
              SizedBox(height: 25),
              /*Buttons login social media*/
              Container(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    btnCustomCircular(context, 'assets/images/ic_facebook.png', CustomColors.white, 45, _openLoginFacebook),
                    SizedBox(width:30),
                    Visibility(visible:utils.platformDevice(context)==Strings.platform_android?true:false,child: btnCustomCircular(context, 'assets/images/ic_google.png', CustomColors.white, 45, (){
                      _openLoginGoogle();
                    })),
                    Visibility(visible:utils.platformDevice(context)==Strings.platform_android?false:true,child: btnCustomCircular(context, 'assets/images/ic_apple.png', CustomColors.white, 45, _openLoginApple
                    )),
                  ],
                ),
              ),
            ],
          ),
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
              color: CustomColors.blueDark
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize15,
          color: CustomColors.blueDark
      ),
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.emailAddress,
      focusNode: _emailFocus,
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
          hintText: Strings.password,
          hintStyle: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize15,
              color: CustomColors.blueDark
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize15,
          color: CustomColors.blueDark
      ),
      maxLines: 1,
      textAlign: TextAlign.start,
      obscureText: provider.viewPwd,
      keyboardType: TextInputType.text,
      focusNode: _passwordFocus,
    );
  }

  /*Show password*/
  _showPwd() {
    provider.viewPwd=!provider.viewPwd;
  }

  /*View remember pwd*/
  _openRememberPwd() {
    functions.openRecoveryPwd(context);
  }

  _eventCloseDialog() {provider.loadingBtn = false;}

  _login() {
    if(!provider.loadingBtn){
      validators.connectionStatus(context, _validatorLogin);
    }
  }

  _validatorLogin() {
    FocusScope.of(context).requestFocus(new FocusNode());
    validators.login(context, _controllerEmail.text, _controllerPassword.text, _eventLogin);
  }

  /*Event for login user*/
  _eventLogin() async {
    provider.loadingBtn = true;
    var req = await servicesOnboarding.validateEmail(context, _controllerEmail.text, Strings.type_app,_eventCloseDialog);
   if(req){
     var request = await servicesOnboarding.login(context, _controllerEmail.text, _controllerPassword.text, Strings.type_app, _eventCloseDialog,_openValidateCodePhone
     );
     if(request){
       provider.loadingBtn = false;
       if(prefs.viewWelcomeHome=="0"){
         functions.openWelcomeHome(context);
       }else{
         functions.openHomeSinceWelcome(context);
       }
     }else{
       provider.loadingBtn = false;
     }
   }else{
     functions.openSnackBarInfo(context, "El usuario  no ha sido encontrado", CustomColors.red, 'ic_sad.png');
     provider.loadingBtn = false;
   }
  }

  /*View register*/
  _openRegister() {
    functions.openRegisterName(context);
  }

  /*View Validate Code Phone*/
  _openValidateCodePhone(String phone, String nameUser) async{
    provider.emailRecovery = _controllerEmail.text;
    provider.phoneVerify = phone;
    provider.nameUser = nameUser;
    await Future.delayed(Duration(milliseconds: 150));
    functions.openVerificationCodePhone(context);
  }
  void _openLoginFacebook() async {
    final res = await fbLogin.logIn(permissions: [
      FacebookPermission.publicProfile,
      FacebookPermission.email,
    ]);
    signOutFb();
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
  }
  void signOutFb() async{
    await fbLogin.logOut();
  }

  void getUserInfoFB(BuildContext context, String token) async{
    final response = await http.get(Uri.parse('https://graph.facebook.com/v2.12/me?fields=name,first_name,last_name,email,picture,gender,birthday&access_token=$token'));
    final profile = json.decode(response.body);
    if(profile['email'] != null && profile['name'] != null){
      var request = await servicesOnboarding.validateEmail(context,profile['email'],
          Strings.type_fb, _eventCloseDialog);
      if (request) {
        var req = await servicesOnboarding.login(context, profile['email'], '0',
            Strings.type_fb, (){Navigator.pop(context);}, (){   Navigator.pop(context);});
            provider.loadingBtn = false;
        if (req) {
          if (prefs.viewWelcomeHome == "0") {
            functions.openWelcomeHome(context);
          } else {
            functions.openHomeSinceWelcome(context);
          }
          /*DataUserVO userInfo = DataUserVO.fromJson(json.decode(prefs.dataUser));
          if(userInfo.user?.phoneNumber == "0"){
            functions.openRegisterPhoneSocialMedia(context);
          }else{
          }*/
        } else {
          provider.loadingBtn = false;
        }
      }else{provider.loadingBtn = false;}
      // _eventCreateRegisterFacebook(profile);

    }else{
      functions.openSnackBarInfo(context, Strings.error_generic, CustomColors.red, 'ic_sad.png');
    }
  }
  static GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: [
      'email',
    ],
  );
  Future _openLoginGoogle() async {
    _googleSignIn.signOut();
    final GoogleSignInAccount? googleUser = await (_googleSignIn.signIn());
    final GoogleSignInAuthentication googleAuth =
    await googleUser!.authentication;
    final AuthCredential credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final user = (await _firebaseAuth.signInWithCredential(credential)).user;
    _eventCreateGoogleLogin(user);
    return user;
  }
  _eventCreateGoogleLogin(user)async {
    var request = await servicesOnboarding.validateEmail(context,
        user.email,Strings.type_gm, _eventCloseDialog);
    if (request) {
      var request = await servicesOnboarding.login(context, user.email, '0',
          Strings.type_gm, (){Navigator.pop(context);}, (){Navigator.pop(context);});
      if (request) {
        if (prefs.viewWelcomeHome == "0") {
          functions.openWelcomeHome(context);
        } else {
          functions.openHomeSinceWelcome(context);
        }
      } else {
        provider.loadingBtn = false;
      }
    }
  }

  _openLoginApple()async{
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
     if (request != null){
       //Pendiente saber que devuelve el servicio para llamar al login y authenticar
       print (request);
     }else{
       functions.openSnackBarInfo(context, Strings.validApple, CustomColors.red, 'ic_sad.png');
     }


  }
}