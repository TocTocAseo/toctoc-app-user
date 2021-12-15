class SetPet {
  int? pet;

  SetPet({this.pet});

  SetPet.fromJson(Map<String, dynamic> json) {
    pet = json['pet'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['pet'] = this.pet;
    return data;
  }
}
class SocialMedia {
  String? network;

  SocialMedia({this.network});

  SocialMedia.fromJson(Map<String, dynamic> json) {
    network = json['network'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['network'] = this.network;
    return data;
  }
}
class ContactOption {
  String? channel;

  ContactOption({this.channel});

  ContactOption.fromJson(Map<String, dynamic> json) {
    channel = json['channel'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['channel'] = this.channel;
    return data;
  }
}