import 'package:breakingbad_block_app/constants/my_colors.dart';
import 'package:breakingbad_block_app/presentation/widgets/character_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../busness_logic/cubit/characters_cubit.dart';
import '../../data/models/Character.dart';

class CharactersScreen extends StatefulWidget {
  const CharactersScreen({super.key});

  @override
  State<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  List<dynamic> allCharecters = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    allCharecters = BlocProvider.of<CharactersCubit>(
      context,
    ).getAllCharacters();
  }

  Widget BuildBlocWidget() {
    return BlocBuilder<CharactersCubit, CharactersState>(
      builder: (context, state) {
        if (state is CharactersLoaded) {
          allCharecters = (state).characters;
          return buildLoadedListWiget();
        } else {
          return showLoadingIndicator();
        }
      },
    );
  }

  Widget showLoadingIndicator() {
    return Center(child: CircularProgressIndicator(color: MyColors.MyYello));
  }

  Widget buildLoadedListWiget() {
    return SingleChildScrollView(
      child: Container(
        color: MyColors.Mygray,
        child: Column(children: [BuildCharactersList()]),
      ),
    );
  }

  Widget BuildCharactersList() {
    if (allCharecters.isEmpty) {
      return Center(
        child: Text(
          "No characters found",
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      );
    }

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2 / 3,
        crossAxisSpacing: 1,
      ),
      itemCount: allCharecters.length,
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        //TODO : notDone
        return CharacterItem(character: allCharecters[index]);
      },
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyColors.MyYello,
        title: Text("characters", style: TextStyle(color: MyColors.Mygray)),
      ),
      body: BuildBlocWidget(),
    );
  }
}
