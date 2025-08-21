import 'package:breakingbad_block_app/data/models/Character.dart';
import '../Web_services/characters_web_services.dart';


class CharactersRepo {
  final CharactersWebServices charactersWebServices;

  CharactersRepo({required this.charactersWebServices});
  Future<List<Character>> getAllCharacters() async {
    final Characters = await charactersWebServices.getAllCharacters();
    return Characters.map((character) => Character.fromJson(character)).toList();
  }
}
