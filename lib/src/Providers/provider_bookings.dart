import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:toc_toc/src/Models/data_events_calendar.dart';

class ProviderBookings with ChangeNotifier{

  bool _loadingView = true;
  int _hoursService = 0;
  bool _selectSameHour = false;
  CalendarController _calendarController = CalendarController();
  String _rangeTimeSelect;
  List<String> _rangeTimes = List<String>();
  Map<DateTime, List<Event>> _selectedDays;
  get loadingView {
    return _loadingView;
  }
  set loadingView(bool loadingView) {
    this._loadingView = loadingView;
    notifyListeners();
  }

  get hoursService {
    return _hoursService;
  }
  set hoursService(int hoursService) {
    this._hoursService = hoursService;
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

  get rangeTimeSelect {
    return _rangeTimeSelect;
  }
  set rangeTimeSelect(String rangeTimeSelect) {
    this._rangeTimeSelect = rangeTimeSelect;
    notifyListeners();
  }

  List<String> get rangeTimes {
    return _rangeTimes;
  }
  set rangeTimes(List<String> rangeTimes) {
    this._rangeTimes = rangeTimes;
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

}