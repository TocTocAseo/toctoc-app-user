class DataDates {
  String  date ="";
  int  startHour =0;
  int  endtHour = 0;

  DataDates({this.date="", this.startHour=0, this.endtHour=0 });

  DataDates.fromJson(Map<String, dynamic> json){
    date =json['date'];
    startHour =json['startHour'];
    endtHour = json['endHour'];
  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = this.date;
    data['startHour'] = this.startHour;
    data['endHour'] = this.endtHour;
    return data;
  }
}