import 'package:breakingbad_block_app/busness_logic/cubit/characters_cubit.dart';
import 'package:breakingbad_block_app/data/repos/Characters_repo.dart';
import 'package:breakingbad_block_app/presentation/screens/Characters_screen.dart';
import 'package:flutter/material.dart';

import 'constants/Strings.dart';
class AppRouter {

  late CharactersRepo charactersRepo ;
  late CharactersCubit charactersCubit ;
  AppRouter(){
    charactersRepo = CharactersRepo (charactersWebServices());
    CharactersCubit =CharactersCubit(charactersRepository);
  }
  Route ? generateRoute(RouteSettings settings){
    switch(settings.name){
      case HomeScreen :
      return MaterialPageRoute(builder: (_)=> CharactersScreen());
      case CharectersDetailsScreen :
        return MaterialPageRoute(builder: (_)=> CharactersScreen());
    }
    return null;
  }
}