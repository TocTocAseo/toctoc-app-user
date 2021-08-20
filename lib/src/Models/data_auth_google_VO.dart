class DataAuthGoogleVO {
  String providerDetails;
  String userName;
  String photoUrl;
  String userEmail;
  List<DataDetailsAuthGoogleVO> providerData;
  DataAuthGoogleVO(this.providerDetails,this.userName, this.photoUrl,this.userEmail, this.providerData);
}

class DataDetailsAuthGoogleVO {
  DataDetailsAuthGoogleVO(this.providerDetails);
  final String providerDetails;
}