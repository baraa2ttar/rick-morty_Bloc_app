class Character {
  late int charId;
  late String name;
  late String statusIfDeadOrAlive;
  late String species;
  late String gender;
  late Map<String, dynamic> origin;
  late Map<String, dynamic> location;
  late String image;
  late List<String> episode;
  late String url;
  late String created;

  Character.fromJson(Map<String, dynamic> json) {
    charId = json["id"] ?? 0;
    name = json["name"] ?? "";
    statusIfDeadOrAlive = json["status"] ?? "";
    species = json["species"] ?? "";
    gender = json["gender"] ?? "";

    origin = json["origin"] ?? {};
    location = json["location"] ?? {};
    episode = List<String>.from(json["episode"] ?? []);
    url = json["url"] ?? "";
    created = json["created"] ?? "";
    image = json["image"] ?? "";
  }
}
