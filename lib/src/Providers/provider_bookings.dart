import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:toc_toc/src/Models/data_areas_service_VO.dart';
import 'package:toc_toc/src/Models/data_benefits_VO.dart';
import 'package:toc_toc/src/Models/data_duration_services_VO.dart';
import 'package:toc_toc/src/Models/data_events_calendar.dart';
import 'package:toc_toc/src/Models/data_range_time_service_VO.dart';
import 'package:toc_toc/src/Models/data_service_date_different_hour.dart';
import 'package:toc_toc/src/Models/data_summary_service_VO.dart';
import 'package:toc_toc/src/Models/data_value_service_VO.dart';

class ProviderBookings with ChangeNotifier{

  int _page = 0;
  int _totalPage = 0;
  bool _selectSameHour = false;
  CalendarController _calendarController = CalendarController();
  Map<DateTime, List<Event>> _selectedDays;
  List<DateTime> _daysService = List<DateTime>();
  List<DataDurationServicesInfoVO> _typesService = List<DataDurationServicesInfoVO>();
  DataDurationServicesInfoVO _typesServiceSelect;
  List<DataServiceDateDifferentHour> _daysServiceDifferentHour = List<DataServiceDateDifferentHour>();
  DataServiceDateDifferentHour _dayServiceDifferentHourSelect;
  List<DataRangeTimeServiceInfoVO> _rangesServices = List<DataRangeTimeServiceInfoVO>();
  DataRangeTimeServiceInfoVO _rangeServiceSelect;
  List<DataBenefitsInfoVO> _benefits = List<DataBenefitsInfoVO>();
  List<DataAreasServiceInfoAreaVO> _primaryAreas = List<DataAreasServiceInfoAreaVO>();
  List<DataAreasServiceInfoAreaVO> _secondaryAreas = List<DataAreasServiceInfoAreaVO>();
  DataAreasServiceInfoAreaDetailVO _areaSelect;
  DataAreasServiceInfoAreaDetailVO _primaryAreaSelect;
  DataAreasServiceInfoAreaDetailVO _secondaryAreaSelect;
  List<DataSummaryServiceVO> _summaryServices = List<DataSummaryServiceVO>();
  DataSummaryServiceVO _summaryService;
  String _whatsAppContact = '';
  DataBenefitsInfoVO _benefitSelect;
  DataValueServiceVO _valueService;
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

  get page {
    return _page;
  }
  set page(int page) {
    this._page = page;
    notifyListeners();
  }

  get totalPage {
    return _totalPage;
  }
  set totalPage(int totalPage) {
    this._totalPage = totalPage;
    notifyListeners();
  }

  get loadingView {
    return _loadingView;
  }
  set loadingView(bool loadingView) {
    this._loadingView = loadingView;
    notifyListeners();
  }

  get loadingViewPrimaryArea {
    return _loadingViewPrimaryArea;
  }
  set loadingViewPrimaryArea(bool loadingViewPrimaryArea) {
    this._loadingViewPrimaryArea = loadingViewPrimaryArea;
    notifyListeners();
  }

  get loadingViewSecondaryArea {
    return _loadingViewSecondaryArea;
  }
  set loadingViewSecondaryArea(bool loadingViewSecondaryArea) {
    this._loadingViewSecondaryArea = loadingViewSecondaryArea;
    notifyListeners();
  }

  get viewEmpty {
    return _viewEmpty;
  }
  set viewEmpty(bool viewEmpty) {
    this._viewEmpty = viewEmpty;
    notifyListeners();
  }

  get viewEmptyPrimaryArea {
    return _viewEmptyPrimaryArea;
  }
  set viewEmptyPrimaryArea(bool viewEmptyPrimaryArea) {
    this._viewEmptyPrimaryArea = viewEmptyPrimaryArea;
    notifyListeners();
  }

  get viewEmptySecondaryArea {
    return _viewEmptySecondaryArea;
  }
  set viewEmptySecondaryArea(bool viewEmptySecondaryArea) {
    this._viewEmptySecondaryArea = viewEmptySecondaryArea;
    notifyListeners();
  }

  get loadingBtn {
    return _loadingBtn;
  }
  set loadingBtn(bool loadingBtn) {
    this._loadingBtn = loadingBtn;
    notifyListeners();
  }

  get selectSameHour {
    return _selectSameHour;
  }
  set selectSameHour(bool selectSameHour) {
    this._selectSameHour = selectSameHour;
    notifyListeners();
  }

  get calendarController {
    return _calendarController;
  }
  set calendarController(CalendarController calendarController) {
    this._calendarController = calendarController;
    notifyListeners();
  }

  set updateFormatCalendar(CalendarFormat formatCalendar) {
    this._calendarController.setCalendarFormat(formatCalendar);
    notifyListeners();
  }

  get rangeServiceSelect {
    return _rangeServiceSelect;
  }
  set rangeServiceSelect(DataRangeTimeServiceInfoVO rangeServiceSelect) {
    this._rangeServiceSelect = rangeServiceSelect;
    notifyListeners();
  }

  List<DateTime> get daysService {
    return _daysService;
  }
  set daysService(List<DateTime> daysService) {
    this._daysService = daysService;
    notifyListeners();
  }

  set addDayService(DateTime dayService) {
    this._daysService.add(dayService);
    notifyListeners();
  }
  set removeDayService(DateTime daySelect) {
    this._daysService.remove(daySelect);
    notifyListeners();
  }

  get selectedDays {
    return _selectedDays;
  }
  set selectedDays(Map<DateTime, List<Event>> selectedDays) {
    this._selectedDays = selectedDays;
    notifyListeners();
  }
  set addSelectedDays(DateTime daySelect) {
    List<Event> events = [Event(title: 'Servicio')];
    this._selectedDays.addAll({daySelect:events});
    notifyListeners();
  }
  set removeSelectedDays(DateTime daySelect) {
    this._selectedDays.remove(daySelect);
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

  get dayServiceDifferentHourSelect {
    return _dayServiceDifferentHourSelect;
  }
  set dayServiceDifferentHourSelect(DataServiceDateDifferentHour dayServiceDifferentHourSelect) {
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

  get typesServiceSelect {
    return _typesServiceSelect;
  }
  set typesServiceSelect(DataDurationServicesInfoVO typesServiceSelect) {
    this._typesServiceSelect = typesServiceSelect;
    notifyListeners();
  }

  get whatsAppContact {
    return _whatsAppContact;
  }
  set whatsAppContact(String whatsAppContact) {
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

  get benefitSelect {
    return _benefitSelect;
  }
  set benefitSelect(DataBenefitsInfoVO benefitSelect) {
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

  get areaSelect {
    return _areaSelect;
  }
  set areaSelect(DataAreasServiceInfoAreaDetailVO areaSelect) {
    this._areaSelect = areaSelect;
    notifyListeners();
  }

  get primaryAreaSelect {
    return _primaryAreaSelect;
  }
  set primaryAreaSelect(DataAreasServiceInfoAreaDetailVO primaryAreaSelect) {
    this._primaryAreaSelect = primaryAreaSelect;
    notifyListeners();
  }

  get secondaryAreaSelect {
    return _secondaryAreaSelect;
  }
  set secondaryAreaSelect(DataAreasServiceInfoAreaDetailVO secondaryAreaSelect) {
    this._secondaryAreaSelect = secondaryAreaSelect;
    notifyListeners();
  }

  List<DataSummaryServiceVO> get summaryServices {
    return _summaryServices;
  }
  set summaryServices(List<DataSummaryServiceVO> summaryServices) {
    this._summaryServices=summaryServices;
    notifyListeners();
  }
  set addSummaryServices(DataSummaryServiceVO summaryService) {
    this._summaryServices.add(summaryService);
    notifyListeners();
  }

  get summaryService {
    return _summaryService;
  }
  set summaryService(DataSummaryServiceVO summaryService) {
    this._summaryService = summaryService;
    notifyListeners();
  }

  get valueService {
    return _valueService;
  }
  set valueService(DataValueServiceVO valueService) {
    this._valueService = valueService;
    notifyListeners();
  }

  get checkSameRoutineService {
    return _checkSameRoutineService;
  }
  set checkSameRoutineService(bool checkSameRoutineService) {
    this._checkSameRoutineService = checkSameRoutineService;
    notifyListeners();
  }

  get checkDifferentRoutineService {
    return _checkDifferentRoutineService;
  }
  set checkDifferentRoutineService(bool checkDifferentRoutineService) {
    this._checkDifferentRoutineService = checkDifferentRoutineService;
    notifyListeners();
  }

  get addOtherActivities {
    return _addOtherActivities;
  }
  set addOtherActivities(bool addOtherActivities) {
    this._addOtherActivities = addOtherActivities;
    notifyListeners();
  }

  get addComment {
    return _addComment;
  }
  set addComment(bool addComment) {
    this._addComment = addComment;
    notifyListeners();
  }


}