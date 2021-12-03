import 'package:toc_toc/src/Models/data_areas_service_VO.dart';

import 'data_activities_service.dart';

class DataSummaryServiceVO {
  int? id;
  List<DataSummaryServiceInfoVO>? services;
  List<DataSummaryServiceActivityVO>? activityService;
  String? comment;
  DataSummaryServiceVO({this.id,this.services, this.activityService, this.comment});
}
class DataSummaryServiceActivityVO {
  int? idTypeService;
  String? nameTypeService;
  String? date;
  List<Activity?>? activity;
  DataSummaryServiceActivityVO({this.idTypeService,this.nameTypeService,this.date, this.activity});
}

class DataSummaryServiceInfoVO {
  int? idTypeService;
  String? nameTypeService;
  String? date;
  String? metersProperty;
  List<PropertyServiceArea>? areas;
  DataSummaryServiceInfoVO({this.idTypeService,this.nameTypeService,this.date,this.metersProperty,this.areas});
}