import 'package:breakingbad_block_app/busness_logic/cubit/characters_cubit.dart';
import 'package:breakingbad_block_app/data/Web_services/characters_web_services.dart';
import 'package:breakingbad_block_app/data/repos/Characters_repo.dart';
import 'package:breakingbad_block_app/presentation/screens/Characters_screen.dart';
import 'package:breakingbad_block_app/presentation/screens/characters_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'constants/Strings.dart';
import 'data/models/Character.dart';

class AppRouter {
  late CharactersRepo charactersRepo;
  late CharactersCubit charactersCubit;
  AppRouter() {
    charactersRepo = CharactersRepo(CharactersWebServices());
    charactersCubit = CharactersCubit(charactersRepo);
  }
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case HomeScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (BuildContext context) => CharactersCubit(charactersRepo),
            child: CharactersScreen(),
          ),
        );
      case CharectersDetailsScreen:
        final character =  settings.arguments as Character ;
        return MaterialPageRoute(builder: (_) => CharactersDetails(character: character));
    }
    return null;
  }
}
