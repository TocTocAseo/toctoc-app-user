import 'package:intl/intl.dart';

class DataDates {

  late DateTime date;
  String? day = "";
  String? startHour ="";
  String? endtHour = "";

  DataDates({required this.date, this.startHour, this.endtHour,this.day});

  DataDates.fromJson(Map<String, dynamic> json){
    date = DateTime.parse(json['date']);
    day = json['day'];
    startHour =json['startHour'];
    endtHour = json['endHour'];
  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = DateFormat("yyyy-MM-dd").format(this.date);
    data['day'] = this.day;
    data['startHour'] = this.startHour;
    data['endHour'] = this.endtHour;
    return data;
  }
}