import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';
import 'package:page_transition/page_transition.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/dialog_delete.dart';
import 'package:toc_toc/src/UI/Bookings/booking_detail_area.dart';
import 'package:toc_toc/src/UI/Bookings/booking_detail_service.dart';
import 'package:toc_toc/src/UI/Bookings/booking_detail_specific_service.dart';
import 'package:toc_toc/src/UI/Bookings/booking_home.dart';
import 'package:toc_toc/src/UI/Bookings/booking_home_custom_service.dart';
import 'package:toc_toc/src/UI/Bookings/booking_home_custom_service_confirmation.dart';
import 'package:toc_toc/src/UI/Bookings/booking_home_custom_service_detail.dart';
import 'package:toc_toc/src/UI/Bookings/booking_home_custom_service_specific.dart';
import 'package:toc_toc/src/UI/Bookings/booking_home_custom_specific_service_confirmation.dart';
import 'package:toc_toc/src/UI/Bookings/booking_home_different_hour.dart';
import 'package:toc_toc/src/UI/Bookings/booking_home_same_hour.dart';
import 'package:toc_toc/src/UI/Bookings/booking_home_select_hour_day.dart';
import 'package:toc_toc/src/UI/Bookings/booking_home_summary.dart';
import 'package:toc_toc/src/UI/Bookings/booking_home_summary_confirmation.dart';
import 'package:toc_toc/src/UI/Bookings/gang/booking_gang_home.dart';
import 'package:toc_toc/src/UI/Bookings/gang/create_gang_service.dart';
import 'package:toc_toc/src/UI/Bookings/gang/detail_gang.dart';
import 'package:toc_toc/src/UI/CreateOrder/finish_order.dart';
import 'package:toc_toc/src/UI/CreateOrder/payment.dart';
import 'package:toc_toc/src/UI/HelpCenter/help_center.dart';
import 'package:toc_toc/src/UI/HelpCenter/help_center_detail.dart';
import 'package:toc_toc/src/UI/Home/home.dart';
import 'package:toc_toc/src/UI/Home/welcome_home.dart';
import 'package:toc_toc/src/UI/Know/know_want.dart';
import 'package:toc_toc/src/UI/MyAddress/Widgets/dialog_different_city.dart';
import 'package:toc_toc/src/UI/MyAddress/add_address.dart';
import 'package:toc_toc/src/UI/MyAddress/my_address.dart';
import 'package:toc_toc/src/UI/MyAddress/set_address.dart';
import 'package:toc_toc/src/UI/Notifications/notifications.dart';
import 'package:toc_toc/src/UI/Onboarding/change_password.dart';
import 'package:toc_toc/src/UI/Onboarding/code_verification_pwd.dart';
import 'package:toc_toc/src/UI/Onboarding/login.dart';
import 'package:toc_toc/src/UI/Onboarding/profile.dart';
import 'package:toc_toc/src/UI/Onboarding/recovery_password.dart';
import 'package:toc_toc/src/UI/Onboarding/register_create_password.dart';
import 'package:toc_toc/src/UI/Onboarding/register_email.dart';
import 'package:toc_toc/src/UI/Onboarding/register_name.dart';
import 'package:toc_toc/src/UI/Onboarding/register_phone.dart';
import 'package:toc_toc/src/UI/Onboarding/register_phone_social_media.dart';
import 'package:toc_toc/src/UI/Onboarding/register_verification_code.dart';
import 'package:toc_toc/src/UI/Onboarding/restore_password.dart';
import 'package:toc_toc/src/UI/Onboarding/select_access.dart';
import 'package:toc_toc/src/UI/Onboarding/terms_conditions.dart';
import 'package:toc_toc/src/UI/Onboarding/tour.dart';
import 'package:toc_toc/src/UI/Onboarding/welcome.dart';
import 'package:toc_toc/src/UI/Order/callBack_payment.dart';
import 'package:toc_toc/src/UI/Order/detail_subOrder.dart';
import 'package:toc_toc/src/UI/Order/historial_orders.dart';
import 'package:toc_toc/src/UI/Order/search_order.dart';
import 'package:toc_toc/src/UI/Order/state_order.dart';
import 'package:toc_toc/src/UI/Order/sub_order.dart';
import 'package:toc_toc/src/UI/Order/widgets/myOrder.dart';
import 'package:toc_toc/src/UI/Professionals/professional_detail.dart';
import 'package:toc_toc/src/UI/Professionals/professional_selected.dart';
import 'package:toc_toc/src/UI/Professionals/professionals.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_logout.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_time_out.dart';
import 'package:toc_toc/src/UI/Widgets/loading.dart';
import 'package:toc_toc/src/UI/Widgets/loading_animated.dart';
import 'package:toc_toc/src/UI/rate/rate_service.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/singleton.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class Functions {
  Singleton singleton = Singleton();

  /*View dialog timeout*/
  timeOut(BuildContext context, bool bandRefresh, Function function) {
    Future.delayed(const Duration(milliseconds: 600), () {
      if (!bandRefresh) {
        Navigator.pop(context);
      }
      dialogTimeOut(context, Strings.forgiveness, Strings.message_time_out,
          Strings.accept, function);
    });
  }

  /*View loading*/
  openLoading(BuildContext context) {
    Navigator.of(context).push(PageRouteBuilder(
        opaque: false,
        pageBuilder: (BuildContext context, _, __) => Loading()));
  }

  /*View loading Animated*/
  openLoadingAnimated(BuildContext context) {
    Navigator.of(context).push(PageRouteBuilder(
        opaque: false,
        pageBuilder: (BuildContext context, _, __) => LoadingAnimated()));
  }

  Flushbar? flush;
  FlushbarStatus flushStatus = FlushbarStatus.DISMISSED;
  FlushbarStatus? openSnackBarInfo(
      BuildContext context, String message, Color color, String icon) {
    flush = Flushbar(
      margin: EdgeInsets.only(left: 20, right: 20, bottom: 0),
      backgroundColor: color,
      borderWidth: 0.0,
      padding: EdgeInsets.only(left: 15, right: 15, top: 15, bottom: 15),
      onTap: (flush) => flush.dismiss(),
      icon: Image(
        height: 35,
        width: 35,
        image: AssetImage('assets/images/' + icon),
        fit: BoxFit.cover,
      ),
      messageText: Text(
        message,
        textAlign: TextAlign.start,
        style: TextStyle(
            color: CustomColors.white,
            fontSize: Dimens.fontSize16,
            fontFamily: Strings.font_book),
      ),
      borderRadius: BorderRadius.circular(10),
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
    )
      /*..onStatusChanged = (FlushbarStatus status) {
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
      }*/
      ..show(context);
    return flushStatus;
  }

  FlushbarStatus? openSnackBarInfoYellow(
      BuildContext context, String message, Color color, String icon) {
    flush = Flushbar(
      margin: EdgeInsets.only(left: 20, right: 20, bottom: 0),
      backgroundColor: color,
      borderWidth: 0.0,
      padding: EdgeInsets.only(left: 15, right: 15, top: 15, bottom: 15),
      onTap: (flush) => flush.dismiss(),
      icon: Image(
        height: 35,
        width: 35,
        image: AssetImage('assets/images/' + icon),
        fit: BoxFit.cover,
      ),
      messageText: Text(
        message,
        textAlign: TextAlign.start,
        style: TextStyle(
            color: CustomColors.blackText,
            fontSize: Dimens.fontSize16,
            fontFamily: Strings.font_book),
      ),
      borderRadius: BorderRadius.circular(10),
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
    )
      /*..onStatusChanged = (FlushbarStatus status) {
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
      }*/
      ..show(context);
    return flushStatus;
  }

  /*Toast message default*/
  openToast(String message) {
    showToast(message,
        context: singleton.contextGlobal,
        animation: StyledToastAnimation.slideFromBottomFade,
        reverseAnimation: StyledToastAnimation.slideToBottomFade,
        curve: Curves.linearToEaseOut,
        reverseCurve: Curves.fastOutSlowIn,
        textStyle: TextStyle(
            fontSize: Dimens.fontSize15,
            color: CustomColors.white,
            fontFamily: Strings.font_semiBold),
        backgroundColor: CustomColors.blueDark.withOpacity(.8),
        textPadding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
        borderRadius: BorderRadius.vertical(
            top: Radius.elliptical(20.0, 20.0),
            bottom: Radius.elliptical(20.0, 20.0)),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr);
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
    Navigator.of(context).pushReplacement(PageTransition(
        type: PageTransitionType.fade,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: TourPage()));
  }

  /*View Select Access*/
  openSelectAccess(BuildContext context) {
    Navigator.of(context).pushReplacement(PageTransition(
        type: PageTransitionType.fade,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child:
            //GoogleAuthentication()
            SelectAccessPage()));
  }

  /*View Login*/
  openLogin(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.leftToRight,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: LoginPage()));
  }

  /*View aceptTerms*/
  openTerms(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.leftToRight,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: TermsConditions()));
  }

  /*View Login Delete views*/
  openLoginReset(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => SelectAccessPage()),
        (Route<dynamic> route) => false);
  }

  /*View Recovery Pwd*/
  openRecoveryPwd(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.leftToRight,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: RecoveryPasswordPage()));
  }

  /*View Verification Code Pwd*/
  openVerificationCodePwd(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.leftToRight,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: CodeVerificationPwdPage()));
  }

  /*View Restore Pwd*/
  openRestorePwd(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.leftToRight,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: RestorePasswordPage()));
  }

  /*View Register Name*/
  openRegisterName(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.leftToRight,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: RegisterNamePage()));
  }

  /*View Register Email*/
  openRegisterEmail(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.leftToRight,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: RegisterEmailPage()));
  }

  /*View Register Phone*/
  openRegisterPhone(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.leftToRight,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: RegisterPhonePage()));
  }

  /*View Register Phone*/
  openRegisterPhoneSocialMedia(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.leftToRight,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: RegisterPhoneSocialMediaPage()));
  }

  /*View Verification Code Phone*/
  openVerificationCodePhone(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.leftToRight,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: RegisterVerificationCodePage()));
  }

  /*View Create Password User*/
  openCreatePasswordUser(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.leftToRight,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: RegisterCreatePasswordPage()));
  }

  /*View Welcome User*/
  openWelcomeUser(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.fade,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: WelcomePage()));
  }

  /*View Welcome Home*/
  openWelcomeHome(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.leftToRight,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: WelcomeHomePage()));
  }

  /*View Home*/
  openHomeSinceWelcome(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => HomePage()),
        (Route<dynamic> route) => false);
  }

  /*View Home*/
  openHome(BuildContext context) {
    Navigator.of(context).pushReplacement(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: HomePage()));
  }

  openDialogPayment(BuildContext context,String orderId) {
    Navigator.of(context).pushReplacement(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: CallBackPayments(orderId: orderId,)));
  }

  /*View Booking Home*/
  openBookingHome(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: BookingHomePage()));
  }

  /*View Booking  Gang Home*/
  openBookingGangHome(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: BookingGangHomePage()));
  }

  /*View Booking Home Same Hour*/
  openBookingHomeSameHour(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: BookingHomeSameHourPage()));
  }

  /*View Booking Home Different Hour*/
  openBookingHomeDifferentHour(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: BookingHomeDifferentHourPage()));
  }

  /*View Booking Home Select Hour of Service Day*/
  openBookingHomeSelectHourServiceDay(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: BookingHomeSelectHourDayPage()));
  }

  /*View Booking Home Summary*/
  openBookingHomeSummary(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: BookingHomeSummaryPage()));
  }

  /*View Booking Home Summary Confirmation*/
  openBookingHomeSummaryConfirmation(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: BookingHomeSummaryConfirmationPage()));
  }

  /*View Booking Home Summary Specific Service Confirmation Confirmation*/
  openBookingHomeSummarySpecificServiceConfirmation(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: BookingHomeCustomSpecificServiceConfirmationPage()));
  }

  /*View Booking Home Custom Service*/
  openBookingHomeCustomService(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: BookingHomeCustomServicePage()));
  }

  /*View Booking Home Custom  Gang Service*/
  openBookingHomeCustomGangService(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: CreatedGangServicePage()));
  }

  /*View Booking Home Custom Service*/
  openBookingHomeCustomServiceSpecific(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: BookingHomeCustomSpecificServicePage()));
  }

  /*View Booking Home Custom Service*/
  openDetailGang(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: DetailGangPage()));
  }

  /*View Rating service*/
  openRatingService(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: RateService()));
  }

  /*View Rating service*/
  openStatusService(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: StateOrder()));
  }

  /*View Booking Home Custom Service Detail*/
  openBookingHomeCustomServiceDetail(BuildContext context, Function function) {
    Navigator.of(context)
        .push(PageTransition(
            type: PageTransitionType.fade,
            curve: Curves.decelerate,
            duration: Duration(milliseconds: 500),
            child: BookingHomeCustomServiceDetailPage()))
        .then((value) {
      if (value != null && value.containsKey('update')) {
        if (value['update']) {
          function();
        }
      }
    });
  }

  /*View Booking Home Custom Service Detail*/
  openBookingHomeCustomServiceConfirmation(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.fade,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: BookingHomeCustomServiceConfirmationPage()));
  }

  /*View Booking Detail Area*/
  openBookingDetailArea(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: BookingDetailAreaPage()));
  }

  /*View Booking Detail Area*/
  openBookingDetailSpecificService(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: BookingDetailSpecificService()));
  }

  /*View Booking Detail Area*/
  openBookingDetailSpecificMachine(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: BookingMachineDetailPage()));
  }

  /*View professionals*/
  openProfessionals(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: ProfessionalsPage()));
  }

  /*View professional selected*/
  openProfessionalSelected(BuildContext context, Function function) {
    Navigator.of(context)
        .push(PageTransition(
            type: PageTransitionType.bottomToTop,
            curve: Curves.decelerate,
            duration: Duration(milliseconds: 500),
            child: ProfessionalSelectedPage()))
        .then((value) {
      if (value != null && value.containsKey('update')) {
        if (value['update']) {
          function();
        }
      }
    });
  }

  /*View detail professional*/
  openDetailProfessional(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: ProfessionalDetailPage()));
  }

  /*View detail professional*/
  openFinishOrder(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: FinishOrderPage()));
  }

  //Open web view
  openPayment(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: PaymentPage()));
  }

  /*View dialog delete date*/
  openDialogDelete(
      BuildContext context, Function functionLeft, Function functionRight) {
    dialogDelete(context, Strings.delete_date, Strings.no, Strings.yes,
        functionLeft, functionRight);
  }

  /*View Profile*/
  openProfile(BuildContext context) {
    Navigator.of(context).pushReplacement(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: ProfilePage()));
  }

  /*View change password*/
  openChangePassword(BuildContext context) {
    Navigator.of(context).push(PageRouteBuilder(
        opaque: false,
        pageBuilder: (BuildContext context, _, __) => ChangePasswordPage()));
  }

  /*View Notifications*/
  openNotifications(BuildContext context) {
    Navigator.of(context).pushReplacement(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: NotificationsPage(can: false,)));
  }
  /*View Notifications*/
  goNotifications(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: NotificationsPage(can: true,)));
  }
  /*View My AddressDrawer*/
  openMyAddress(BuildContext context, bool can) {
    Navigator.of(context).pushReplacement(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: MyAddressPage(can: can)));
  }

/*View My order*/
  openMyOrder(BuildContext context) {
    Navigator.of(context).pushReplacement(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: MyOrder()));
  }

  /*View My Address*/
  openHistoryOrders(BuildContext context) {
    Navigator.of(context).pushReplacement(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: HistorialOrders()));
  }

  /*View My Address*/
  openSubOrders(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: SubOrders()));
  }

  /*View My Address*/
  openDetailSubOrders(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: DetailSubOrder()));
  }

  /*View Add Address*/
  openAddAddress(BuildContext context, bool can) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: AddAddressPage(can: can)));
  }

  /*View Set Address*/
  openSetAddress(BuildContext context, bool can) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: SetAddressPage(can: can,)));
  }

  /*View dialog delete address*/
  openDialogDeleteAddress(
      BuildContext context, Function functionLeft, Function functionRight) {
    dialogDelete(context, Strings.delete_address, Strings.no, Strings.yes,
        functionLeft, functionRight);
  }

/*View dialog delete address*/
  openDialogDifferentCity(
      BuildContext context, Function functionLeft, Function functionRight) {
    dialogDifferentCity(context, Strings.diff_city_message, Strings.sorry,
        Strings.put_on, functionLeft, functionRight);
  }

  /*View Help Center*/
  openHelpCenter(BuildContext context) {
    Navigator.of(context).pushReplacement(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: HelpCenterPage()));
  }

  /*View Help Center Detail*/
  openHelpCenterDetail(BuildContext context) {
    Navigator.of(context).push(PageTransition(
        type: PageTransitionType.fade,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: HelpCenterDetailPage()));
  }

  /*View Know Want*/
  openKnowWant(BuildContext context) {
    Navigator.of(context).pushReplacement(PageTransition(
        type: PageTransitionType.bottomToTop,
        curve: Curves.decelerate,
        duration: Duration(milliseconds: 500),
        child: KnowWantPage()));
  }

  /*View logOut*/
  logOutUser(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => SelectAccessPage()),
        (Route<dynamic> route) => false);
  }

  /*View dialog logOut*/
  openLogOut(BuildContext context) {
    dialogLogOut(context);
  }

  /*Event for close menu*/
  _closeMenu(BuildContext context) async {
    Navigator.pop(context);
    Future.delayed(Duration(milliseconds: 2500));
  }

  /*View item menu*/
  openItemMenu(BuildContext context, int? idItem) {
    if (idItem != singleton.idItemMenu) {
      switch (idItem) {
        case 1:
          Navigator.pop(context);
          Future.delayed(const Duration(milliseconds: 500), () {
            openHome(singleton.contextGlobal!);
          });
          singleton.idItemMenu = 1;
          break;
        case 2:
          Navigator.pop(context);
          Future.delayed(const Duration(milliseconds: 500), () {
            openNotifications(singleton.contextGlobal!);
          });
          singleton.idItemMenu = 2;
          break;
        case 3:
          Future.delayed(const Duration(milliseconds: 500), () {
            openHistoryOrders(singleton.contextGlobal!);
          });
          singleton.idItemMenu = 3;
          break;
        case 4:
          Future.delayed(const Duration(milliseconds: 500), () {
            openMyOrder(singleton.contextGlobal!);
          });
          singleton.idItemMenu = 4;
          break;
        case 5:
          Navigator.pop(context);
          Future.delayed(const Duration(milliseconds: 500), () {openMyAddress(singleton.contextGlobal!, false);
          });
          singleton.idItemMenu = 5;
          break;
        case 6:
          Navigator.pop(context);
          Future.delayed(const Duration(milliseconds: 500), () {
            openHelpCenter(singleton.contextGlobal!);
          });
          singleton.idItemMenu = 6;
          break;
        case 7:
          Navigator.pop(context);
          Future.delayed(const Duration(milliseconds: 500), () {
            openKnowWant(singleton.contextGlobal!);
          });
          singleton.idItemMenu = 7;
          break;
      }
    } else {
      Navigator.pop(context);
    }
  }
}

final functions = Functions();
