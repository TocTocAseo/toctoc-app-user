import 'dart:math';

import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:toc_toc/src/Models/data_areas_service_VO.dart';
import 'package:toc_toc/src/Models/data_benefits_VO.dart';
import 'package:toc_toc/src/Models/data_dates.dart';
import 'package:toc_toc/src/Models/data_duration_services_VO.dart';
import 'package:toc_toc/src/Models/data_events_calendar.dart';
import 'package:toc_toc/src/Models/data_range_time_service_VO.dart';
import 'package:toc_toc/src/Models/data_service_date_different_hour.dart';
import 'package:toc_toc/src/Models/data_summary_service_VO.dart';
import 'package:toc_toc/src/Models/data_value_service_VO.dart';

class ProviderBookings with ChangeNotifier{

  int _page = 0;
  int? _totalPage = 0;
  bool _selectSameHour = false;
/*  CalendarController _calendarController = CalendarController();*/
  Map<DateTime, List<Event>>? _selectedDays;
  List<DateTime?> _daysService = [];
  List<DataDurationServicesInfoVO> _typesService =[];
  DataDurationServicesInfoVO? _typesServiceSelect;
  List<DataServiceDateDifferentHour> _daysServiceDifferentHour = [];
  DataServiceDateDifferentHour? _dayServiceDifferentHourSelect;
  List<DataRangeTimeServiceInfoVO> _rangesServices = [];
  DataRangeTimeServiceInfoVO? _rangeServiceSelect;
  List<DataBenefitsInfoVO> _benefits = [];
  List<DataAreasServiceInfoAreaVO> _primaryAreas = [];
  List<DataAreasServiceInfoAreaVO> _secondaryAreas = [];
  DataAreasServiceInfoAreaDetailVO? _areaSelect;
  DataAreasServiceInfoAreaDetailVO? _primaryAreaSelect;
  DataAreasServiceInfoAreaDetailVO? _secondaryAreaSelect;
  List<DataSummaryServiceVO?> _summaryServices = [];
  DataSummaryServiceVO? _summaryService;
  String? _whatsAppContact = '';
  DataBenefitsInfoVO? _benefitSelect;
  DataValueServiceVO? _valueService;
  bool _checkSameRoutineService = false;
  bool _checkDifferentRoutineService = false;
  bool _addOtherActivities = false;
  bool _loadingView = true;
  bool _viewEmpty = false;
  bool _viewEmptyPrimaryArea = false;
  bool _viewEmptySecondaryArea = false;
  bool _loadingViewPrimaryArea = false;
  bool _loadingViewSecondaryArea = false;
  bool _addComment = false;
  bool _loadingBtn = false;

  int get page {
    return _page;
  }
  set page(int page) {
    this._page = page;
    notifyListeners();
  }

  int? get totalPage {
    return _totalPage;
  }
  set totalPage(int? totalPage) {
    this._totalPage = totalPage;
    notifyListeners();
  }

  bool get loadingView {
    return _loadingView;
  }
  set loadingView(bool loadingView) {
    this._loadingView = loadingView;
    notifyListeners();
  }

 bool get loadingViewPrimaryArea {
    return _loadingViewPrimaryArea;
  }
  set loadingViewPrimaryArea(bool loadingViewPrimaryArea) {
    this._loadingViewPrimaryArea = loadingViewPrimaryArea;
    notifyListeners();
  }

  bool get loadingViewSecondaryArea {
    return _loadingViewSecondaryArea;
  }
  set loadingViewSecondaryArea(bool loadingViewSecondaryArea) {
    this._loadingViewSecondaryArea = loadingViewSecondaryArea;
    notifyListeners();
  }

  bool get viewEmpty {
    return _viewEmpty;
  }
  set viewEmpty(bool viewEmpty) {
    this._viewEmpty = viewEmpty;
    notifyListeners();
  }

  bool get viewEmptyPrimaryArea {
    return _viewEmptyPrimaryArea;
  }
  set viewEmptyPrimaryArea(bool viewEmptyPrimaryArea) {
    this._viewEmptyPrimaryArea = viewEmptyPrimaryArea;
    notifyListeners();
  }

  bool get viewEmptySecondaryArea {
    return _viewEmptySecondaryArea;
  }
  set viewEmptySecondaryArea(bool viewEmptySecondaryArea) {
    this._viewEmptySecondaryArea = viewEmptySecondaryArea;
    notifyListeners();
  }

  bool get loadingBtn {
    return _loadingBtn;
  }
  set loadingBtn(bool loadingBtn) {
    this._loadingBtn = loadingBtn;
    notifyListeners();
  }

  bool get selectSameHour {
    return _selectSameHour;
  }
  set selectSameHour(bool selectSameHour) {
    this._selectSameHour = selectSameHour;
    notifyListeners();
  }

  /*get calendarController {
    return _calendarController;
  }
*//*  set calendarController(CalendarController calendarController) {
    this._calendarController = calendarController;
    notifyListeners();
  }*//*

  set updateFormatCalendar(CalendarFormat formatCalendar) {
    this._calendarController.setCalendarFormat(formatCalendar);
    notifyListeners();
  }*/

   DataRangeTimeServiceInfoVO? get  rangeServiceSelect {
    return _rangeServiceSelect;
  }
  set rangeServiceSelect(DataRangeTimeServiceInfoVO? rangeServiceSelect) {
    this._rangeServiceSelect = rangeServiceSelect;
    notifyListeners();
  }

  List<DateTime?> get daysService {
    return _daysService;
  }
  set daysService(List<DateTime?> daysService) {
    this._daysService = daysService;
    notifyListeners();
  }

  set addDayService(DateTime? dayService) {
    this._daysService.add(dayService);
    notifyListeners();
  }
  set removeDayService(DateTime daySelect) {
    this._daysService.forEach((day){
      if(daySelect==day){
        _daysService.remove(day);
      }
    });
    notifyListeners();
  }

  Map<DateTime, List<Event>>? get selectedDays {
    return _selectedDays;
  }

  bool selectedDaysContainsKey(DateTime date){
     bool result = false;
       selectedDays?.entries.forEach((element) {
         if(element.key==date){
           result = true;
         }
       });
       return result;
  }

  set selectedDays(Map<DateTime, List<Event>>? selectedDays) {
     this._selectedDays = selectedDays;

    notifyListeners();
  }
  set addSelectedDays(DateTime daySelect) {
    List<Event> events = [Event(title: 'Servicio')];
    this._selectedDays!.addAll({daySelect:events});
    notifyListeners();
  }
  set removeSelectedDays(DateTime daySelect) {
     selectedDays!.remove(daySelect);
    notifyListeners();
  }

  List<DataRangeTimeServiceInfoVO> get rangesServices {
    return _rangesServices;
  }
  set rangesServices(List<DataRangeTimeServiceInfoVO> rangesServices) {
    this._rangesServices=rangesServices;
    notifyListeners();
  }

  set addRangeService(DataRangeTimeServiceInfoVO rangeService) {
    this._rangesServices.add(rangeService);
    notifyListeners();
  }

  List<DataServiceDateDifferentHour> get daysServiceDifferentHour {
    return _daysServiceDifferentHour;
  }
  set daysServiceDifferentHour(List<DataServiceDateDifferentHour> daysServiceDifferentHour) {
    this._daysServiceDifferentHour = daysServiceDifferentHour;
    notifyListeners();
  }

  set addDayServiceDifferentHour(DataServiceDateDifferentHour dayService) {
    this._daysServiceDifferentHour.add(dayService);
    notifyListeners();
  }

  set updateHourDayServiceDifferentHour(DataServiceDateDifferentHour dayService) {
    int pos = _daysServiceDifferentHour.indexOf(dayService);
    this._daysServiceDifferentHour[pos].hour = dayService.hour;
    //this._daysServiceDifferentHour.add(dayService);
    notifyListeners();
  }

  set removeDayServiceDifferentHour(DataServiceDateDifferentHour dayService) {
    this._daysServiceDifferentHour.remove(dayService);
    notifyListeners();
  }

  DataServiceDateDifferentHour? get dayServiceDifferentHourSelect {
    return _dayServiceDifferentHourSelect;
  }
  set dayServiceDifferentHourSelect(DataServiceDateDifferentHour? dayServiceDifferentHourSelect) {
    this._dayServiceDifferentHourSelect = dayServiceDifferentHourSelect;
    notifyListeners();
  }

  List<DataDurationServicesInfoVO> get typesService {
    return _typesService;
  }
  set typesService(List<DataDurationServicesInfoVO> typesService) {
    this._typesService=typesService;
    notifyListeners();
  }

  set addTypeService(DataDurationServicesInfoVO typeService) {
    this._typesService.add(typeService);
    notifyListeners();
  }

   DataDurationServicesInfoVO? get typesServiceSelect {
    return _typesServiceSelect;
  }
  set typesServiceSelect(DataDurationServicesInfoVO? typesServiceSelect) {
    this._typesServiceSelect = typesServiceSelect;
    notifyListeners();
  }

 String? get whatsAppContact {
    return _whatsAppContact;
  }
  set whatsAppContact(String? whatsAppContact) {
    this._whatsAppContact = whatsAppContact;
    notifyListeners();
  }

  List<DataBenefitsInfoVO> get benefits {
    return _benefits;
  }
  set benefits(List<DataBenefitsInfoVO> benefits) {
    this._benefits=benefits;
    notifyListeners();
  }

  set addBenefit(DataBenefitsInfoVO benefit) {
    this._benefits.add(benefit);
    notifyListeners();
  }

 DataBenefitsInfoVO? get benefitSelect {
    return _benefitSelect;
  }
  set benefitSelect(DataBenefitsInfoVO? benefitSelect) {
    this._benefitSelect = benefitSelect;
    notifyListeners();
  }

  List<DataAreasServiceInfoAreaVO> get primaryAreas {
    return _primaryAreas;
  }
  set primaryAreas(List<DataAreasServiceInfoAreaVO> primaryAreas) {
    this._primaryAreas=primaryAreas;
    notifyListeners();
  }
  set addPrimaryArea(DataAreasServiceInfoAreaVO primaryArea) {
    this._primaryAreas.add(primaryArea);
    notifyListeners();
  }

  List<DataAreasServiceInfoAreaVO> get secondaryAreas {
    return _secondaryAreas;
  }
  set secondaryAreas(List<DataAreasServiceInfoAreaVO> secondaryAreas) {
    this._secondaryAreas=secondaryAreas;
    notifyListeners();
  }
  set addSecondaryAreas(DataAreasServiceInfoAreaVO secondaryArea) {
    this._secondaryAreas.add(secondaryArea);
    notifyListeners();
  }

  DataAreasServiceInfoAreaDetailVO? get areaSelect {
    return _areaSelect;
  }
  set areaSelect(DataAreasServiceInfoAreaDetailVO? areaSelect) {
    this._areaSelect = areaSelect;
    notifyListeners();
  }

 DataAreasServiceInfoAreaDetailVO? get primaryAreaSelect {
    return _primaryAreaSelect;
  }
  set primaryAreaSelect(DataAreasServiceInfoAreaDetailVO? primaryAreaSelect) {
    this._primaryAreaSelect = primaryAreaSelect;
    notifyListeners();
  }

  DataAreasServiceInfoAreaDetailVO? get secondaryAreaSelect {
    return _secondaryAreaSelect;
  }
  set secondaryAreaSelect(DataAreasServiceInfoAreaDetailVO? secondaryAreaSelect) {
    this._secondaryAreaSelect = secondaryAreaSelect;
    notifyListeners();
  }

  List<DataSummaryServiceVO?> get summaryServices {
    return _summaryServices;
  }
  set summaryServices(List<DataSummaryServiceVO?> summaryServices) {
    this._summaryServices=summaryServices;
    notifyListeners();
  }
  set addSummaryServices(DataSummaryServiceVO? summaryService) {
    this._summaryServices.add(summaryService);
    notifyListeners();
  }

  DataSummaryServiceVO? get summaryService {
    return _summaryService;
  }
  set summaryService(DataSummaryServiceVO? summaryService) {
    this._summaryService = summaryService;
    notifyListeners();
  }

  DataValueServiceVO? get valueService {
    return _valueService;
  }
  set valueService(DataValueServiceVO? valueService) {
    this._valueService = valueService;
    notifyListeners();
  }

  bool get checkSameRoutineService {
    return _checkSameRoutineService;
  }
  set checkSameRoutineService(bool checkSameRoutineService) {
    this._checkSameRoutineService = checkSameRoutineService;
    notifyListeners();
  }

  bool get checkDifferentRoutineService {
    return _checkDifferentRoutineService;
  }
  set checkDifferentRoutineService(bool checkDifferentRoutineService) {
    this._checkDifferentRoutineService = checkDifferentRoutineService;
    notifyListeners();
  }

  bool get addOtherActivities {
    return _addOtherActivities;
  }
  set addOtherActivities(bool addOtherActivities) {
    this._addOtherActivities = addOtherActivities;
    notifyListeners();
  }

  bool get addComment {
    return _addComment;
  }
  set addComment(bool addComment) {
    this._addComment = addComment;
    notifyListeners();
  }


}