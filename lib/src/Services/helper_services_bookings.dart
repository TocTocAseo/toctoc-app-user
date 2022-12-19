import 'dart:convert';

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
import 'package:toc_toc/src/Models/first_time/response_first_time.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class HelperServicesBookings {
  final prefs = PreferencesUser();

  /*Services*/
  Future<DataServicesVO?> helperServices(
      BuildContext context, dynamic response) async {
    var decodeJSON = jsonDecode(response.body);
    ResponseServices data = ResponseServices.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      if (data.data!.property!.isEmpty) {
        return DataServicesVO();
      } else {
        return data.data;
      }
    } else {
      return DataServicesVO();
    }
  }
  /*Service First time*/
  Future<FirstTime?> helperFirstTime(dynamic response) async {
    var decodeJSON = jsonDecode(response.body);
    ResponseFirstTime data = ResponseFirstTime.
    fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      return data.data;

    } else {
      return FirstTime();
    }
  }

  /*Type Services*/
  Future<DataDurationServicesVO?> helperTypeServices(
      BuildContext context, dynamic response) async {
    var decodeJSON = jsonDecode(response.body);
    ResponseDurationServices data =
        ResponseDurationServices.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      if (data.data!.items!.isEmpty) {
        return DataDurationServicesVO();
      } else {
        return data.data;
      }
    } else {
      return DataDurationServicesVO();
    }
  }
  /*Holidays services*/
  Future<List<HolidaysItems>?> helperHolidaysService(
      BuildContext context, dynamic response) async {
    var decodeJSON = jsonDecode(response.body);
    Holidays data = Holidays.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      if (data.data!.items!.isEmpty) {
       // print(data.data!.items);
        return [];
      } else {
        return data.data!.items;
      }
    } else {
      print(data.code);
    }
  }

  /*Machine  Services*/
  Future<List<DataMachinesInfoVO>?> helperMachineService(
      BuildContext context, dynamic response) async {
    var decodeJSON = jsonDecode(response.body);
    ResponseMachines data = ResponseMachines.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      if (data.data!.items!.isEmpty) {
        print(data.data!.items);
      } else {
        return data.data!.items;
      }
    } else {
      print(data.code);
    }
  }

  /*Gift service*/
  Future<List<ItemsGift>?> helperGiftService(
      BuildContext context, dynamic response) async {
    var decodeJSON = jsonDecode(response.body);
    Gifta data = Gifta.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      if (data.data!.items!.isEmpty) {
        return null;
      } else {
        return data.data!.items;
      }
    } else {
      print(data.code);
    }
  }

  /*Ranges time*/
  Future<DataRangeTimeServiceVO?> helperRangesTime(
      BuildContext context, dynamic response) async {
    var decodeJSON = jsonDecode(response.body);
    ResponseRangeTimeService data =
        ResponseRangeTimeService.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      if (data.data!.hoursInitial![0].hours!.isEmpty) {
        return DataRangeTimeServiceVO();
      } else {
        return data.data;
      }
    } else {
      return DataRangeTimeServiceVO();
    }
  }

  /*Contact WhatsApp Service*/
  Future<DataWhatsAppVO?> helperWhatsAppService(
      BuildContext context, dynamic response) async {
    var decodeJSON = jsonDecode(response.body);
    ResponseWhatsApp data = ResponseWhatsApp.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      if (data.data!.items!.isEmpty) {
        return DataWhatsAppVO();
      } else {
        return data.data;
      }
    } else {
      return DataWhatsAppVO();
    }
  }

  /*Activity service*/
  Future<List<ItemsActivity>?> helperActivityService(
      BuildContext context, dynamic response) async {
    var decodeJSON = jsonDecode(response.body);
    ActivitiesService data = ActivitiesService.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      if (data.data!.items!.isEmpty) {
        return null;
      } else {
      return data.data?.items;
    }
    } else {
      return null;
    }
  }

  /*Areas service*/
  Future<DataAreas?> helperAreasService(
      BuildContext context, dynamic response) async {
    var decodeJSON = jsonDecode(response.body);
    ResponseAreasService data = ResponseAreasService.fromJson(decodeJSON);
    if (data.code.toString() == "100") {
      if (data.data!.items!.isEmpty) {
        return DataAreas();
      } else {
        return data.data;
      }
    } else {
      return DataAreas();
    }
  }
}
