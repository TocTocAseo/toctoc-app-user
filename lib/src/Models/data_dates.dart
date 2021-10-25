import 'package:intl/intl.dart';

class DataDates {
  late DateTime date;
  int  startHour =0;
  int  endtHour = 0;

  DataDates({required this.date, this.startHour=0, this.endtHour=0 });

  DataDates.fromJson(Map<String, dynamic> json){
    date = DateTime.parse(json['date']);
    startHour =json['startHour'];
    endtHour = json['endHour'];
  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = DateFormat("yyyy-MM-dd").format(this.date);
    data['startHour'] = this.startHour;
    data['endHour'] = this.endtHour;
    return data;
  }
}