import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_activities_service.dart';
import 'package:toc_toc/src/Models/data_areas_service_VO.dart';
import 'package:toc_toc/src/Models/data_duration_services_VO.dart';
import 'package:toc_toc/src/Models/data_gifts.dart';
import 'package:toc_toc/src/Models/data_machines_VO.dart';
import 'package:toc_toc/src/Models/data_range_time_service_VO.dart';
import 'package:toc_toc/src/Models/data_services_VO.dart';
import 'package:toc_toc/src/Models/data_whatsapp_contact_VO.dart';
import 'package:toc_toc/src/Models/data_holidays.dart';
import 'package:toc_toc/src/Models/first_time/first_time.dart';
import 'package:toc_toc/src/Services/helper_services_bookings.dart';
import 'package:toc_toc/src/Utils/api_constants.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:http/http.dart' as http;
import 'package:toc_toc/src/Utils/strings.dart';

class ServicesBookings {
  final prefs = PreferencesUser();
  HelperServicesBookings helperProviderBookings = HelperServicesBookings();
  final List<GiftProperties> giftProperties = [];
  /*Services*/
  Future<DataServicesVO?> services(
      BuildContext context, int limit, int? offset, Function function) async {
    Map jsonData = {"limit": limit, "offset": offset, "filter": ""};
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiServices),
              headers:
                  apiConstants.getHeaderAuthToken(prefs.authToken.toString())
                      as Map<String, String>?,
              body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
        functions.timeOut(context, true, function);
      });
      return helperProviderBookings.helperServices(context, response);
    } on SocketException catch (_) {
      return DataServicesVO();
    }
  }

  /*Type Services*/
  Future<DataDurationServicesVO?> typeServices(BuildContext context, int limit,
      int offset, int? idService, Function function) async {
    Map jsonData = {"propertyId": idService};
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiTypeServices),
              headers:
                  apiConstants.getHeaderAuthToken(prefs.authToken.toString())
                      as Map<String, String>?,
              body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
        functions.timeOut(context, true, function);
      });
      return helperProviderBookings.helperTypeServices(context, response);
    } on SocketException catch (_) {
      return DataDurationServicesVO();
    }
  }

  /*Ranges time*/
  Future<DataRangeTimeServiceVO?> rangeTime(
      BuildContext context, String id, Function function) async {
    Map jsonData = {"id": id};
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiRangesTime),
              headers:
                  apiConstants.getHeaderAuthToken(prefs.authToken.toString())
                      as Map<String, String>?,
              body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
        functions.timeOut(context, true, function);
      });
      return helperProviderBookings.helperRangesTime(context, response);
    } on SocketException catch (_) {
      return DataRangeTimeServiceVO();
    }
  }

  /*Holidays service*/
  Future<List<HolidaysItems>?> holidays(BuildContext context) async {
    try {
      var response = await http
          .get(Uri.parse(ApiConstants.holidays),
              headers:
                  apiConstants.getHeaderAuthToken(prefs.authToken.toString())
                      as Map<String, String>?)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
        //functions.timeOut(context, true, function);
      });
      return helperProviderBookings.helperHolidaysService(context, response);
    } catch (_) {
      print(_);
      return [];
    }
  }


  Future<List<HolidaysItems>?> holidays2() async {

    final response = await http.get(Uri.parse(ApiConstants.holidays),
        headers:
        apiConstants.getHeaderAuthToken(prefs.authToken.toString())
        as Map<String, String>?)

        .timeout(const Duration(seconds: ApiConstants.timeOut))
        .catchError((value) {
      throw "Ha ocurrido un error de parte nuestra, por favor vuelve a intentarlo.";
    });
    Map<String, dynamic> decodeJson = json.decode(response.body);

      if (decodeJson['code'] == 100) {
        Holidays data = Holidays.fromJson(decodeJson);

        if (data.data!.items!.isEmpty) {
          return [];
        } else {
          return data.data!.items;
        }
      } else {
        return [];
        //throw decodeJson['message'];
      }
    }


  /*Machine service*/
  Future<List<DataMachinesInfoVO>?> machineService(BuildContext context) async {
    try {
      var response = await http
          .get(Uri.parse(ApiConstants.apiGetMachines),
              headers:
                  apiConstants.getHeaderAuthToken(prefs.authToken.toString())
                      as Map<String, String>?)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
        //functions.timeOut(context, true, function);
      });
      return helperProviderBookings.helperMachineService(context, response);
    } catch (_) {
      print(_);
      return null;
    }
  }

  /*Gift service*/
  Future<List<ItemsGift>?> giftService(
      BuildContext context, String numberDays, String propertyFunction) async {
    try {
      var response = await http
          .get(
              Uri.parse(ApiConstants.apiGift +
                  '/' +
                  numberDays +
                  '/' +
                  propertyFunction),
              headers:
                  apiConstants.getHeaderAuthToken(prefs.authToken.toString())
                      as Map<String, String>?)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
        //functions.timeOut(context, true, function);
      });
      return helperProviderBookings.helperGiftService(context, response);
    } catch (_) {
      print(_);
      return null;
    }
  }

  /*Contact WhatsApp Service*/
  Future<DataWhatsAppVO?> whatsAppService(
      BuildContext context, Function function) async {
    try {
      var response = await http
          .get(Uri.parse(ApiConstants.apiContactWhatsApp + 'CO'),
              headers:
                  apiConstants.getHeaderAuthToken(prefs.authToken.toString())
                      as Map<String, String>?)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
        functions.timeOut(context, true, function);
      });
      return helperProviderBookings.helperWhatsAppService(context, response);
    } on SocketException catch (_) {
      return DataWhatsAppVO();
    }
  }

  /*Activity service*/
  Future<List<ItemsActivity>?> activityService(BuildContext context, int propertyId, int activityId) async {
    Map jsonData = {"propertyId": propertyId, "propertyServiceTypeId": activityId};
    var body = jsonEncode(jsonData);
    try {
      var response = await http
          .post(Uri.parse(ApiConstants.apiActivitiesService),
              headers:
                  apiConstants.getHeaderAuthToken(prefs.authToken.toString())
                      as Map<String, String>?,
              body: body)
          .timeout(const Duration(seconds: ApiConstants.timeOut));
      return helperProviderBookings.helperActivityService(context, response);
    } on SocketException catch (_) {
      return null;
    }
  }

  /*Areas service*/
  Future<DataAreas?> areasService(BuildContext context, String serviceTypeId,
      String propertyId, Function function) async {
    try {
      var response = await http
          .get(
              Uri.parse(ApiConstants.apiAreasService +
                  serviceTypeId +
                  '/' +
                  propertyId),
              headers:
                  apiConstants.getHeaderAuthToken(prefs.authToken.toString())
                      as Map<String, String>?)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
        functions.timeOut(context, true, function);
      });
      return helperProviderBookings.helperAreasService(context, response);
    } on SocketException catch (_) {
      return DataAreas();
    }
  }

  /*Areas service*/
  Future<FirstTime?> fistBuild() async {
    try {
      var response = await http
          .get(
              Uri.parse(ApiConstants.apiFirstTime),
              headers:
                  apiConstants.getHeaderAuthToken(prefs.authToken.toString())
                      as Map<String, String>?)
          .timeout(const Duration(seconds: ApiConstants.timeOut))
          .catchError((value) {
      });
      return helperProviderBookings.helperFirstTime(response);
    } on SocketException catch (_) {
      return FirstTime();
    }
  }
}
