import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:toc_toc/src/Models/data_cities_VO.dart';
import 'package:toc_toc/src/Models/data_district_VO.dart';
import 'package:toc_toc/src/Models/data_professionals_VO.dart';
import 'package:toc_toc/src/Models/data_property_VO.dart';
import 'package:toc_toc/src/Models/data_service_date_different_hour.dart';
import 'package:toc_toc/src/Models/data_states_VO.dart';
import 'package:toc_toc/src/Models/data_summary_service_VO.dart';
import 'package:toc_toc/src/Models/data_types_property_VO.dart';
import 'package:toc_toc/src/Models/data_types_via_VO.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_default.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';

class Validators {

  var expRegEmail = RegExp(r"^[a-zA-Z0-9._-]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
  Pattern patternPassword = r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W\_])[A-Za-z\d\W\_]{8,}$';

  /*Validator connection status*/
  connectionStatus(BuildContext context, Function function) async{
    if(!await utils.connectionStatus()){
      function();
    }else{
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.no_internet, CustomColors.red, 'ic_sad.png');}
    }
  }

  /*Validator login*/
  login(BuildContext context, String email, String pwd, Function function) {
    if(email.trim().isEmpty){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.empty_email, CustomColors.red, 'ic_sad.png');}
    } else if(!expRegEmail.hasMatch(email)) {
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.invalid_email, CustomColors.red, 'ic_sad.png');}
    } else if(pwd.trim().isEmpty) {
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.empty_pwd, CustomColors.red, 'ic_sad.png');}
    } else {
      FocusScope.of(context).requestFocus(new FocusNode());
      function();
    }
  }
// 'dd-MM-yyyy', "es_CO"
//'h:mm a', "es_CO"
  String formatDate(DateTime date, String pattern, String locale) {
    final formatDateFirst = DateFormat(pattern, locale);
    return formatDateFirst.format(date);
  }
  /*Validator recovery pwd*/
  recoveryPwd(BuildContext context, String email, Function function) {
    if(email.trim().isEmpty){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.empty_email, CustomColors.red, 'ic_sad.png');}
    } else if(!expRegEmail.hasMatch(email)) {
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.invalid_email, CustomColors.red, 'ic_sad.png');}
    } else {
      FocusScope.of(context).requestFocus(new FocusNode());
      function();
    }
  }

  /*Verify code restore pwd*/
  verifyCode(BuildContext context, String code, Function function) {
    if(code.trim().isEmpty){
      functions.openSnackBarInfo(context, Strings.invalid_code, CustomColors.red, 'ic_sad.png');
    } else if(code.trim().length<4) {
      functions.openSnackBarInfo(context, Strings.invalid_code, CustomColors.red, 'ic_sad.png');
    } else {
      FocusScope.of(context).requestFocus(new FocusNode());
      function();
    }
  }

  /*Create New Pwd*/
  createNewPwd(BuildContext context, String pwd, String pwdConfirm, Function function) {
    RegExp expRegPwd = RegExp(patternPassword as String);
    if(pwd.trim().isEmpty) {
      functions.openSnackBarInfo(context, Strings.empty_pwd_new, CustomColors.red, 'ic_sad.png');
    } else if(pwdConfirm.trim().isEmpty) {
      functions.openSnackBarInfo(context, Strings.empty_pwd_repeat, CustomColors.red, 'ic_sad.png');
    } else if(pwd.trim()!=pwdConfirm.trim()) {
      functions.openSnackBarInfo(context, Strings.incorrect_pwd, CustomColors.red, 'ic_sad.png');
    } else if(!expRegPwd.hasMatch(pwd.trim())){
      functions.openSnackBarInfo(context, Strings.pwd_invalid, CustomColors.red, 'ic_sad.png');
    } else {
      FocusScope.of(context).requestFocus(new FocusNode());
      function();
    }
  }

  /*Validator register name user*/
  registerNameUser(BuildContext context, String fullName, Function function) {
    if(fullName.trim().isEmpty){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.empty_name, CustomColors.red, 'ic_sad.png');}
    } else {
      FocusScope.of(context).requestFocus(new FocusNode());
      function();
    }
  }

  /*Validator register email user*/
  registerEmailUser(BuildContext context, String email, Function function) {
    if(email.trim().isEmpty){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.empty_email, CustomColors.red, 'ic_sad.png');}
    } else if(!expRegEmail.hasMatch(email)) {
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.invalid_email, CustomColors.red, 'ic_sad.png');}
    } else {
      FocusScope.of(context).requestFocus(new FocusNode());
      function();
    }
  }

  /*Validator register phone user*/
  registerPhoneUser(BuildContext context, String phone, Function function) {
    if(phone.trim().isEmpty||phone.trim().length<10){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.invalid_phone, CustomColors.red, 'ic_sad.png');}
    } else {
      FocusScope.of(context).requestFocus(new FocusNode());
      function();
    }
  }

  /*Create New Pwd User*/
  createNewPwdUser(BuildContext context, String pwd, String pwdConfirm, bool acceptTerms, Function function) {
    RegExp expRegPwd = RegExp(patternPassword as String);
    _closeDialog(){Navigator.pop(context);}
    if(!acceptTerms) {
      dialogDefault(context, '', Strings.no_select_terms, Strings.accept, _closeDialog);
    } else if(pwd.trim().isEmpty) {
      functions.openSnackBarInfo(context, Strings.empty_pwd_new, CustomColors.red, 'ic_sad.png');
    } else if(pwdConfirm.trim().isEmpty) {
      functions.openSnackBarInfo(context, Strings.empty_pwd_repeat, CustomColors.red, 'ic_sad.png');
    } else if(pwd.trim()!=pwdConfirm.trim()) {
      functions.openSnackBarInfo(context, Strings.incorrect_pwd, CustomColors.red, 'ic_sad.png');
    } else if(!expRegPwd.hasMatch(pwd.trim())){
      functions.openSnackBarInfo(context, Strings.pwd_invalid, CustomColors.red, 'ic_sad.png');
    } else {
      FocusScope.of(context).requestFocus(new FocusNode());
      function();
    }
  }

  /*Change password*/
  changePassword(BuildContext context, String pwdOld, String pwd, String pwdConfirm, Function function) {
    if(pwdOld.trim().isEmpty) {
      functions.openSnackBarInfo(context, Strings.empty_pwd, CustomColors.red, 'ic_sad.png');
    } else if(pwd.trim().isEmpty) {
      functions.openSnackBarInfo(context, Strings.empty_pwd_new, CustomColors.red, 'ic_sad.png');
    } else if(pwdConfirm.trim().isEmpty) {
      functions.openSnackBarInfo(context, Strings.empty_pwd_repeat, CustomColors.red, 'ic_sad.png');
    } else if(pwd.trim().length<6) {
      functions.openSnackBarInfo(context, Strings.min_length_pwd, CustomColors.red, 'ic_sad.png');
    } else if(pwdConfirm.trim().length<6) {
      functions.openSnackBarInfo(context, Strings.min_length_pwd, CustomColors.red, 'ic_sad.png');
    } else if(pwd.trim()!=pwdConfirm.trim()) {
      functions.openSnackBarInfo(context, Strings.incorrect_pwd, CustomColors.red, 'ic_sad.png');
    } else {
      FocusScope.of(context).requestFocus(new FocusNode());
      function();
    }
  }

  /*Create service*/
  createServiceHouse(BuildContext context, bool daysSelect, bool hourSelect, Function function) {
    if(!daysSelect){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.no_select_days_service, CustomColors.red, 'ic_sad.png');}
    } else if(!hourSelect){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.hours_no_select, CustomColors.red, 'ic_sad.png');}
    } else {
      function();
    }
  }
  /*Create gang service*/
  createServiceGang(BuildContext context, bool daysSelect, Function function) {
    if(!daysSelect){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.no_select_days_service, CustomColors.red, 'ic_sad.png');}
    } else {
      function();
    }
  }
  /*Create gang service*/
  customServiceGang(BuildContext context,bool timeSelect, int startHour, int meters, bool image, Function function) {
    if(!timeSelect) {
      functions.openSnackBarInfo(context, "Por favor seleccione un tipo de servicio ", CustomColors.red, 'ic_sad.png');
    }else if(startHour <=0 || startHour >24) {
        functions.openSnackBarInfo(context, "Por favor escriba la hora en la que quiere que comience su servicio", CustomColors.red, 'ic_sad.png');
      }else if (meters <=0){
        functions.openSnackBarInfo(context, "Por favor escriba la cantidad de metros que tiene el lugar", CustomColors.red, 'ic_sad.png');
      }else if(image){
        functions.openSnackBarInfo(context, "Por favor adjunte una imagen del lugar", CustomColors.red, 'ic_sad.png');
      } else {
      function();
    }
  }

  /*Create service same hour*/
  createServiceHouseSameHour(BuildContext context, bool rangeTimeSelect, Function function) {
    if(!rangeTimeSelect){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.no_select_range_time, CustomColors.red, 'ic_sad.png');}
    } else {
      function();
    }
  }

  /*Create service different hour*/
  createServiceHouseDifferentHour(BuildContext context, List<DataServiceDateDifferentHour> items, Function function) {
    bool continueService=true;
    for(var item in items){
      if(item.hour==""){
        continueService = false;
      }
    }
    if(!continueService){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.no_select_all_range_time, CustomColors.red, 'ic_sad.png');}
    }else{
      function();
    }
  }

  /*Validator register address*/
  registerAddress(BuildContext context, DataStatesInfoVO? state, DataCitiesInfoVO? city, DataTypesViaVO? typeVia, String addressNumberOne, String addressNumberTwo, String addressNumberThree, DataPropertyVO? property,
      String nameAddress, DataDistrictInfoVO? district, String neighborhoodAddress, DataTypesPropertyVO? typeProperty, Function function) {
    if(state==null||state.name==''){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.invalid_state, CustomColors.red, 'ic_sad.png');}
    } else if(city==null||city.name==''){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.invalid_city, CustomColors.red, 'ic_sad.png');}
    } else if(typeVia==null||typeVia.typeViaName==''){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.invalid_type_via, CustomColors.red, 'ic_sad.png');}
    } else if(addressNumberOne==''||addressNumberTwo==''||addressNumberThree==''){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.invalid_address, CustomColors.red, 'ic_sad.png');}
    } else if(property==null||property.propertyName==''){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.invalid_property, CustomColors.red, 'ic_sad.png');}
    } else if(nameAddress==''){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.invalid_name_address, CustomColors.red, 'ic_sad.png');}
    } else if(district==null||district.name==''){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.invalid_located, CustomColors.red, 'ic_sad.png');}
    } else if(neighborhoodAddress==''){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.invalid_neighborhood, CustomColors.red, 'ic_sad.png');}
    } else {
      FocusScope.of(context).requestFocus(new FocusNode());
      function();
    }
  }

  /*Continue custom service and validate different routine or same routine in selected days*/
  continueCustomService(BuildContext context, DataSummaryServiceVO? services,bool checkDifferentRoutine, bool checkSameRoutine, Function function) {
    if(services==null||services.services!.length==0){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.warning_area_counter, CustomColors.yellow, 'ic_prevention.png');}
    } else {
      if(checkSameRoutine ==false && checkDifferentRoutine == false){
        functions.openSnackBarInfo(context, Strings.warning_area_counter, CustomColors.yellow, 'ic_prevention.png');
      }
       else{function();}

    }
  }

  /*Continue custom specific service*/
  continueCustomSpecificService(BuildContext context, DataSummaryServiceVO? services,Function function){
    if(services==null||services.activityService!.length==0){
      functions.openSnackBarInfo(context, Strings.warning_specific_serv, CustomColors.red, 'ic_sad.png');
    }else{function();}

  }

  /*Validator filter name professional*/
  bool filterNameProfessional(String nameProfessional, String search) {
    if(nameProfessional.toLowerCase().contains(search.toLowerCase())){
      return true;
    }else{
      return false;
    }
  }

  /*Select professional*/
  selectProfessional(BuildContext context, DataServiceProfessionalInfoVO? professional, Function function) {
    if(professional==null){
      if(functions.flushStatus==FlushbarStatus.DISMISSED){functions.openSnackBarInfo(context, Strings.no_select_professional, CustomColors.red, 'ic_sad.png');}
    } else {
      function();
    }
  }
  List<String> listMonths() {
    List<String> lts = [];
    for (int i = 1; i <= 12; i++) {
      if (i <= 9) {
        lts.add("0$i");
      } else {
        lts.add('$i');
      }
    }
    return lts;
  }
  List<String> listDays() {
    List<String> lts = [];
    for (int i = 1; i <= 31; i++) {
      if (i <= 9) {
        lts.add("0$i");
      } else {
        lts.add('$i');
      }
    }
    return lts;
  }

  List<DropdownMenuItem<String>> buildDropItems(List items) {
    List<DropdownMenuItem<String>> list = [];
    items.forEach((item) {
      list.add(DropdownMenuItem(
        child: Text(
          item,
          style: TextStyle(fontFamily: Strings.font_semiBold, fontSize: 13),
        ),
        value: item,
      ));
    });
    return list;
  }
}

final validators = Validators();