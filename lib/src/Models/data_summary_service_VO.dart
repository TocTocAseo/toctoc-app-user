import 'package:toc_toc/src/Models/data_areas_service_VO.dart';

class DataSummaryServiceVO {
  int? id;
  List<DataSummaryServiceInfoVO>? services;
  String? comment;
  DataSummaryServiceVO({this.id,this.services,this.comment});
}

class DataSummaryServiceInfoVO {
  int? idTypeService;
  String? nameTypeService;
  String? date;
  String? metersProperty;
  List<DataAreasServiceInfoAreaVO>? areas;
  DataSummaryServiceInfoVO({this.idTypeService,this.nameTypeService,this.date,this.metersProperty,this.areas});
}