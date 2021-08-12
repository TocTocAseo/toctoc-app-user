import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class ProviderBookings with ChangeNotifier{

  bool _loadingView = true;
  CalendarController _calendarController = CalendarController();

  get loadingView {
    return _loadingView;
  }
  set loadingView(bool loadingView) {
    this._loadingView = loadingView;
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

}