import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

final prefs =                       PreferencesUser();
final String accessToken =          prefs.accessToken.toString();
final String authToken =            prefs.authToken.toString();

class ApiConstants {

  //static const String urlBase =

  //static const String urlBase =                   'http://toctocapi.inkubo.co:50039/v1/';
  //static const String urlPayment =               'http://toctocapi.inkubo.co/payment/';
  //static const String urlBase =                     'http://toctocapi.inkubo.co/v1/';

  /*Production environment*/
  static const String urlBase =                 'https://api.toctocaseo.com/v1/';
  static const String urlPayment =               'https://api.toctocaseo.com/payment/';


  static const String key_encrypt =               'UnMgmGNjuM8LjmMKWznskPBdhMwnablJ';
  static const int timeOut =                      40;
  Map getHeaderAccessToken(String accessToken)    {
    var headerAccessToken =                       {"Content-Type": "application/json", 'X-TOC-Access-Token': accessToken};
    return headerAccessToken;
  }

  Map getHeaderAuthToken(String authToken)      {
    var headerAuthToken =                       {"Content-Type": "application/json", 'X-TOC-Auth-Token': authToken};
    return headerAuthToken;
  }

  static const String apiAccessToken =            urlBase + 'toc/generate-access-token';
  static const String apiLogin =                  urlBase + 'onboarding/login';
  static const String apiRecoveryPwd =            urlBase + 'onboarding/password-recovery';
  static const String apiVerifyCodePwd =          urlBase + 'onboarding/verify-code';
  static const String apiUpdatePwd =              urlBase + 'onboarding/update-password';
  static const String apiValidateEmail =          urlBase + 'onboarding/check-email';
  static const String apiValidateAppleCode =      urlBase + 'onboarding/apple-login';
  static const String apiValidatePhone =          urlBase + 'onboarding/verify-phone';
  static const String apiRegister =               urlBase + 'onboarding/create-account';
  static const String apiUpdateProfile =          urlBase + 'onboarding/update-profile';
  static const String apiDeleteAccount =          urlBase + 'onboarding/delete-account';
  static const String apiUpdatePhoto =            urlBase + 'onboarding/upload-photo';
  static const String apiServices =               urlBase + 'service/property-list';
  static const String apiFirstTime =              urlBase + 'service/first-order';
  static const String apiTypeServices =           urlBase + 'service/service-list';
  static const String apiRangesTime =             urlBase + 'service/service-list-hours';
  static const String holidays =                  urlBase + 'service/holidays';
  static const String apiContactWhatsApp =        urlBase + 'system/contact-number/';
  static const String apiAreasService =           urlBase + 'service/areas-by-property/';
  static const String apiActivitiesService =      urlBase + 'service/activities-property';
  static const String apiCountries =              urlBase + 'system/countries/';
  static const String apiStates =                 urlBase + 'address/states/';
  static const String apiCities =                 urlBase + 'address/cities/';
  static const String apiDistrict =               urlBase + 'address/district/';
  static const String apiAddAddress =             urlBase + 'address/add-address';
  static const String apiAddress =                urlBase + 'address/addresses';
  static const String apiDeleteAddress =          urlBase + 'address/delete';
  static const String apiSearchProfessional =     urlBase + 'service/search-professional';
  static const String apiGift =                   urlBase + 'service/gifts';
  static const String apiGetMachines =            urlBase + 'service/service-machines';
  static const String apiCreateOrder =            urlBase + 'service/create-order';
  static const String apiValidateCoupon =         urlBase + 'service/validate-coupon';
  static const String apiHistory =                urlBase + 'orders/history';
  static const String apiOrder =                  urlBase + 'orders/current';
  static const String apiRateOrder =              urlBase + 'orders/rate-suborder';
  static const String apiRateProfessional =       urlBase + 'orders/rate-suborder-professional';
  static const String apiGetPets =                urlBase + 'pet/get';
  static const String apiPostPets =               urlBase + 'pet/set';
  static const String apiPostSetSocialNetwork =   urlBase + 'user/set-social-network';
  static const String apiPostSetOptionContact =   urlBase + 'user/set-option-contact';
  static const String apiGetNotifications =       urlBase + 'notification/get';
  static const String apiDeleteNotifications =    urlBase + 'notification/delete';
  static const String apiGetFaq =                 urlBase + 'user/faq';
  static const String apiAddImageGang =           urlBase + 'service/add-order-image';
}

final apiConstants = ApiConstants();