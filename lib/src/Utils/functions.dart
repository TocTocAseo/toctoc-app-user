import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_page_transition/flutter_page_transition.dart';
import 'package:toc_toc/src/UI/Onboarding/code_verification_pwd.dart';
import 'package:toc_toc/src/UI/Onboarding/login.dart';
import 'package:toc_toc/src/UI/Onboarding/recovery_password.dart';
import 'package:toc_toc/src/UI/Onboarding/register_create_password.dart';
import 'package:toc_toc/src/UI/Onboarding/register_email.dart';
import 'package:toc_toc/src/UI/Onboarding/register_name.dart';
import 'package:toc_toc/src/UI/Onboarding/register_phone.dart';
import 'package:toc_toc/src/UI/Onboarding/register_verification_code.dart';
import 'package:toc_toc/src/UI/Onboarding/restore_password.dart';
import 'package:toc_toc/src/UI/Onboarding/select_access.dart';
import 'package:toc_toc/src/UI/Onboarding/tour.dart';
import 'package:toc_toc/src/UI/Onboarding/welcome.dart';
import 'package:toc_toc/src/UI/Widgets/loading.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class Functions {

  /*View loading*/
  openLoading(BuildContext context) {
    Navigator.of(context).push(PageRouteBuilder(
        opaque: false,
        pageBuilder: (BuildContext context, _, __) =>
            Loading()));
  }

  Flushbar flush;
  FlushbarStatus flushStatus= FlushbarStatus.DISMISSED;
  FlushbarStatus openSnackBarInfo(BuildContext context, String message, Color color, String icon){
    flush = Flushbar(
      margin: EdgeInsets.only(left: 20, right: 20, bottom: 0),
      backgroundColor: color,
      borderColor: CustomColors.transparent,
      borderWidth: 0.0,
      padding: EdgeInsets.only(left: 15, right: 15, top: 15, bottom: 15),
      onTap: (flush) => flush.dismiss(),
      icon: Image(
        height: 37, width: 37,
        image: AssetImage('assets/images/'+icon),
        fit: BoxFit.cover,
      ),
      messageText: Text(
        message,
        textAlign: TextAlign.start,
        style: TextStyle(
            color: CustomColors.white,
            fontSize: Dimens.fontSize16,
            fontFamily: Strings.font_book
        ),
      ),
      borderRadius: 10,
      dismissDirection: FlushbarDismissDirection.VERTICAL,
      barBlur: 1.0,
      boxShadows: [
        BoxShadow(
            color: CustomColors.shadowGray,
            blurRadius: 30.0,
            spreadRadius: 4.0,
            offset: Offset(3, 3)),
      ],
      duration: Duration(milliseconds: 3500),
      animationDuration: Duration(milliseconds: 700),
      forwardAnimationCurve: Curves.decelerate,
      reverseAnimationCurve: Curves.easeInOutCubic,
    )..onStatusChanged = (FlushbarStatus status) {
      switch (status) {
        case FlushbarStatus.SHOWING:
          {
            flushStatus = status;
            break;
          }
        case FlushbarStatus.IS_APPEARING:
          {
            flushStatus = status;
            break;
          }
        case FlushbarStatus.IS_HIDING:
          {
            flushStatus = status;
            break;
          }
        case FlushbarStatus.DISMISSED:
          {
            flushStatus = status;
            break;
          }
      }
    }
      ..show(context);
    return flushStatus;
  }

  /*snackBar(BuildContext context, String message) {
    Scaffold.of(context).showSnackBar(
        SnackBar(
            //margin: EdgeInsets.only(left: 20, right: 20),
          margin: EdgeInsets.only(bottom: 0,left: 15,right: 15),
            padding: EdgeInsets.only(left: 15, right: 15, top: 5, bottom: 5),
            duration: Duration(milliseconds: 1000),
            backgroundColor: CustomColors.red,
            behavior: SnackBarBehavior.floating,

            shape: RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10))),
            elevation: 0,
            content: Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: CustomColors.white,
                  fontSize: Dimens.fontSize16,
                  fontFamily: Strings.font_book
              ),
            )
        )
    );
  }*/

  /*View Tour*/
  openTour(BuildContext context) {
    Navigator.of(context).pushReplacement(PageTransition(type: PageTransitionType.fadeIn,
        curve: Curves.decelerate, duration: Duration(milliseconds: 500), child: TourPage()));
  }

  /*View Select Access*/
  openSelectAccess(BuildContext context) {
    Navigator.of(context).pushReplacement(PageTransition(type: PageTransitionType.fadeIn,
        curve: Curves.decelerate, duration: Duration(milliseconds: 500), child: SelectAccessPage()));
  }

  /*View Login*/
  openLogin(BuildContext context) {
    Navigator.of(context).push(PageTransition(type: PageTransitionType.slideInLeft,
        curve: Curves.decelerate, duration: Duration(milliseconds: 500), child: LoginPage()));
  }

  /*View Login Delete views*/
  openLoginReset(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => LoginPage()), (Route<dynamic> route) => false);
  }

  /*View Recovery Pwd*/
  openRecoveryPwd(BuildContext context) {
    Navigator.of(context).push(PageTransition(type: PageTransitionType.slideInLeft,
        curve: Curves.decelerate, duration: Duration(milliseconds: 500), child: RecoveryPasswordPage()));
  }

  /*View Verification Code Pwd*/
  openVerificationCodePwd(BuildContext context) {
    Navigator.of(context).push(PageTransition(type: PageTransitionType.slideInLeft,
        curve: Curves.decelerate, duration: Duration(milliseconds: 500), child: CodeVerificationPwdPage()));
  }

  /*View Restore Pwd*/
  openRestorePwd(BuildContext context) {
    Navigator.of(context).push(PageTransition(type: PageTransitionType.slideInLeft,
        curve: Curves.decelerate, duration: Duration(milliseconds: 500), child: RestorePasswordPage()));
  }

  /*View Register Name*/
  openRegisterName(BuildContext context) {
    Navigator.of(context).push(PageTransition(type: PageTransitionType.slideInLeft,
        curve: Curves.decelerate, duration: Duration(milliseconds: 500), child: RegisterNamePage()));
  }

  /*View Register Email*/
  openRegisterEmail(BuildContext context) {
    Navigator.of(context).push(PageTransition(type: PageTransitionType.slideInLeft,
        curve: Curves.decelerate, duration: Duration(milliseconds: 500), child: RegisterEmailPage()));
  }

  /*View Register Phone*/
  openRegisterPhone(BuildContext context) {
    Navigator.of(context).push(PageTransition(type: PageTransitionType.slideInLeft,
        curve: Curves.decelerate, duration: Duration(milliseconds: 500), child: RegisterPhonePage()));
  }

  /*View Verification Code Phone*/
  openVerificationCodePhone(BuildContext context) {
    Navigator.of(context).push(PageTransition(type: PageTransitionType.slideInLeft,
        curve: Curves.decelerate, duration: Duration(milliseconds: 500), child: RegisterVerificationCodePage()));
  }

  /*View Create Password User*/
  openCreatePasswordUser(BuildContext context) {
    Navigator.of(context).push(PageTransition(type: PageTransitionType.slideInLeft,
        curve: Curves.decelerate, duration: Duration(milliseconds: 500), child: RegisterCreatePasswordPage()));
  }

  /*View Welcome User*/
  openWelcomeUser(BuildContext context) {
    Navigator.of(context).push(PageTransition(type: PageTransitionType.fadeIn,
        curve: Curves.decelerate, duration: Duration(milliseconds: 500), child: WelcomePage()));
  }

}

final functions = Functions();