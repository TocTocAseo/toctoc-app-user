import 'dart:io';

import 'package:flutter/material.dart';
import 'package:toc_toc/src/Models/data_activities_service.dart';
import 'package:toc_toc/src/Models/data_areas_service_VO.dart';
import 'package:toc_toc/src/Models/data_duration_services_VO.dart';
import 'package:toc_toc/src/Models/data_events_calendar.dart';
import 'package:toc_toc/src/Models/data_gifts.dart';
import 'package:toc_toc/src/Models/data_holidays.dart';
import 'package:toc_toc/src/Models/data_machines_VO.dart';
import 'package:toc_toc/src/Models/data_range_time_service_VO.dart';
import 'package:toc_toc/src/Models/data_service_date_different_hour.dart';
import 'package:toc_toc/src/Models/data_summary_service_VO.dart';
import 'package:toc_toc/src/Models/data_value_service_VO.dart';

class ProviderBookings with ChangeNotifier{

  int _page = 0;
  int? _totalPage = 0;
  bool _selectSameHour = false;
  Map<DateTime, List<Event>>? _selectedDays;
  List<DateTime?> _daysService = [];
  List<DataDurationServicesInfoVO> _typesService =[];
  DataDurationServicesInfoVO? _typesServiceSelect;
  List<DataServiceDateDifferentHour> _daysServiceDifferentHour = [];
  DataServiceDateDifferentHour? _dayServiceDifferentHourSelect;
  List<DataRangeTimeServiceInfoVO> _rangesServices = [];
  List<ItemsGift>? _giftList =[];
  ItemsGift? _gift;
  List<HolidaysItems>? _holidayList =[];
  HolidaysItems? _holiday;
  DataRangeTimeServiceInfoVO? _rangeServiceSelect;
  List<PropertyServiceArea> _areas = [];
  List<ItemsActivity>? _activities =[];
  List<PropertyServiceArea> _primaryAreas = [];
  List<PropertyServiceArea> _secondaryAreas = [];
  List<DataMachinesInfoVO>? _machines =[];
  Area? _areaSelect;
  List<Area> _areasSelect = [];
  ItemsActivity? _activitySelect;
  Area? _primaryAreaSelect;
  Area? _secondaryAreaSelect;
  List<DataSummaryServiceVO?> _summaryServices = [];
  DataSummaryServiceVO? _summaryService;
  String? _whatsAppContact = '';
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
  bool _addMachine = false;
  bool _loadingBtn = false;
  int _daysServiceDifferentHourCurrentIndex = 0;
  String _comments = "";
  String _type = "diff";
  double? _selectDiscount =0;
  int _countMeters =0;
  int _startHourGang =0;
  int _tip =0;
  int _totalActivity =0;
  int _percentFirstTime =0;
  double _discountActivity =0.0;
  int _discountFirstTime =0;
  String? _coupon;
  int _serviceTypeId =0;
  File? _imageGang;


  List<Area> get areasSelect => _areasSelect;

  validateSelectArea(Area area){

    int index = _areasSelect.indexWhere((element) => element.id == area.id);
    if(index != -1){
      _areasSelect.removeWhere((element) => element.id == area.id);
    }else{
      _areasSelect.add(area);
    }
    notifyListeners();
  }

  set areasSelect(List<Area> value) {
    _areasSelect = value;
    notifyListeners();
  }

  File? get imageGang {
    return _imageGang;
  }
  set imageGang(File? imageGang) {
    this._imageGang = imageGang;
    notifyListeners();
  }

  int get countMeters{
    return _countMeters;
  }

  set countMeters (int countMeters){
    this._countMeters = countMeters;
    notifyListeners();

  }  int get startHourGang{
    return _startHourGang;
  }

  set startHourGang (int startHourGang){
    this._startHourGang = startHourGang;
    notifyListeners();
  }
  int get serviceTypeId{
    return _serviceTypeId;
  }

  set serviceTypeId (int serviceTypeId){
    this._serviceTypeId = serviceTypeId;
    notifyListeners();
  }
  int get tip{
    return _tip;
  }

  set tip (int tip){
    this._tip = tip;
    notifyListeners();
  }
  int get totalActivity{
    return _totalActivity;
  }

  set totalActivity (int totalActivity){
    this._totalActivity = totalActivity;
    notifyListeners();
  }

  int get percentFirstTime{
    return _percentFirstTime;
  }

  set percentFirstTime (int percentFirstTime){
    this._percentFirstTime = percentFirstTime;
    notifyListeners();
  }
  double get discountActivity{
    return _discountActivity;
  }

  set discountActivity (double discountActivity){
    this._discountActivity = discountActivity;
    notifyListeners();
  }

  int get discountFirstTime{
    return _discountFirstTime;
  }

  set discountFirstTime (int discountFirstTime){
    this._discountFirstTime = discountFirstTime;
    notifyListeners();
  }

  String? get coupon{
    return _coupon;
  }

  set coupon (String? coupon){
    this._coupon = coupon;
    notifyListeners();
  }

  double? get selectDiscount {
    return _selectDiscount;
  }
  set selectDiscount (double? selectDiscount){
    this._selectDiscount = selectDiscount;
    notifyListeners();
  }
  String get comments{
    return _comments;
  }
  set comments (String comments){
    this._comments = comments;
    notifyListeners();
  }

  String get type{
    return _type;
  }
  set type (String type){
    this._type = type;
    notifyListeners();
  }
  void addGift (ItemsGift giftList){
    _giftList!.add(giftList);
    notifyListeners();
  }

  List<ItemsGift>? get giftList {
    return _giftList;
  }

  set giftList (List<ItemsGift>? giftList){
    _giftList = giftList;
    notifyListeners();
  }

  ItemsGift? get gift{
    return _gift;
  }

  set gift (ItemsGift? gift){
    _gift = gift;
    notifyListeners();
  }

  List<HolidaysItems>? get holidayList {
    return _holidayList;
  }

  set holidayList (List<HolidaysItems>? holidayList){
    _holidayList = holidayList;
    notifyListeners();
  }

  HolidaysItems? get holiday{
    return _holiday;
  }

  set holiday (HolidaysItems? holiday){
    _holiday = holiday;
    notifyListeners();
  }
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
    _daysService.remove(daySelect);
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
    _selectedDays!.addAll({daySelect:events});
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

  int get daysServiceDifferentHourCurrentIndex {
    return _daysServiceDifferentHourCurrentIndex;
  }

  set daysServiceDifferentHourCurrentIndex(int  daysServiceDifferentHourCurrentIndex) {
    this._daysServiceDifferentHourCurrentIndex = daysServiceDifferentHourCurrentIndex;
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

  List<PropertyServiceArea> get areas {
    return _areas;
  }
  set areas(List<PropertyServiceArea> areas) {
    this._areas=areas;
    notifyListeners();
  }
  set addArea(PropertyServiceArea area) {
    this._areas.add(area);
    notifyListeners();
  }

  List<ItemsActivity>? get activities {
    return _activities;
  }
  set activities(  List<ItemsActivity>? activities) {
    this._activities=activities;
    notifyListeners();
  }
  List<PropertyServiceArea> get primaryAreas {
    return _primaryAreas;
  }
  set primaryAreas(List<PropertyServiceArea> primaryAreas) {
    this._primaryAreas=primaryAreas;
    notifyListeners();
  }
  List<PropertyServiceArea> get secondaryAreas {
    return _secondaryAreas;
  }
  set secondaryAreas (List<PropertyServiceArea> secondaryAreas) {
    this._secondaryAreas=secondaryAreas;
    notifyListeners();
  }
  List<DataMachinesInfoVO>? get machines {
    return _machines;
  }
  set machines (List<DataMachinesInfoVO>? machines){
    this._machines = machines;
  }
  Area? get areaSelect {
    return _areaSelect;
  }
  set areaSelect(Area? areaSelect) {
    this._areaSelect = areaSelect;
    notifyListeners();
  }
  ItemsActivity? get activitySelect {
    return _activitySelect;
  }
  set activitySelect(ItemsActivity? activitySelect) {
    this._activitySelect = activitySelect;
    notifyListeners();
  }

   Area? get primaryAreaSelect {
    return _primaryAreaSelect;
  }
  set primaryAreaSelect(Area? primaryAreaSelect) {
    this._primaryAreaSelect = primaryAreaSelect;
    notifyListeners();
  }

  Area? get secondaryAreaSelect {
    return _secondaryAreaSelect;
  }
  set secondaryAreaSelect(Area? secondaryAreaSelect) {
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

  clearData(){
    valueService?.costBasic = "0";// = DataValueServiceVO();
    valueService?.costTotal = "0";
    valueService?.discount = "0";
    addMachine = false;
    machines = [];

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
  bool get addMachine {
    return _addMachine;
  }
  set addMachine(bool addMachine) {
    this._addMachine = addMachine;
    notifyListeners();
  }

}