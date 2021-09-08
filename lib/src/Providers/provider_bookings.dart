import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:toc_toc/src/Models/data_benefits_VO.dart';
import 'package:toc_toc/src/Models/data_duration_services_VO.dart';
import 'package:toc_toc/src/Models/data_events_calendar.dart';
import 'package:toc_toc/src/Models/data_range_time_service_VO.dart';
import 'package:toc_toc/src/Models/data_service_date_different_hour.dart';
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
  String _whatsAppContact = '';
  DataBenefitsInfoVO _benefitSelect;
  DataValueServiceVO _valueService;
  bool _checkSameRoutineService = false;
  bool _checkDifferentRoutineService = false;
  bool _addOtherActivities = false;
  bool _loadingView = true;
  bool _viewEmpty = false;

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

  get viewEmpty {
    return _viewEmpty;
  }
  set viewEmpty(bool viewEmpty) {
    this._viewEmpty = viewEmpty;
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

}