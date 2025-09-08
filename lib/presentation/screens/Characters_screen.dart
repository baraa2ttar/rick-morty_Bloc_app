import 'package:breakingbad_block_app/constants/my_colors.dart';
import 'package:breakingbad_block_app/presentation/widgets/character_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../busness_logic/cubit/characters_cubit.dart';

class CharactersScreen extends StatefulWidget {


  @override
  State<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  List<dynamic> allCharecters = [];
  List<dynamic> searchedForCharacters = [];
  bool _isSearching = false;
  final _searchController = TextEditingController();

  Widget BuildSearchScreen() {
    return TextField(
      controller: _searchController,
      cursorColor: MyColors.Mygray,
      style: TextStyle(color: MyColors.Mygray),
      decoration: InputDecoration(
        hintText: "Find a Character",
        border: InputBorder.none,
        hintStyle: TextStyle(color: MyColors.Mygray, fontSize: 18),
      ),
      onChanged: (searchedCharacter) {
        AddSearchedForItemsToSearchedList(searchedCharacter);
      },
    );
  }

  void AddSearchedForItemsToSearchedList(String searchedCharacter) {
    searchedForCharacters = allCharecters
        .where(
          (character) =>
              character.name.toLowerCase().startsWith(searchedCharacter),
        )
        .toList();
    setState(() {});
  }

  List<Widget> _BuildAppBarActions() {
    if (_isSearching) {
      return [
        IconButton(
          onPressed: () {
            _clearSearch();
            Navigator.pop(context);
          },

          icon: Icon(Icons.clear, color: MyColors.Mygray),
        ),
      ];
    } else {
      return [
        IconButton(
          onPressed: _startSearch,
          icon: Icon(Icons.search, color: MyColors.Mygray),
        ),
      ];
    }
  }

  void _startSearch() {
    ModalRoute.of(
      context,
    )!.addLocalHistoryEntry(LocalHistoryEntry(onRemove: _StopSearch));
    setState(() {
      _isSearching = true;
    });
  }

  void _StopSearch() {
    _clearSearch();
    setState(() {
      _isSearching = false;
    });
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
      searchedForCharacters.clear();
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    BlocProvider.of<CharactersCubit>(context).getAllCharacters();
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
    List<dynamic> charactersToShow = _searchController.text.isEmpty
        ? allCharecters
        : searchedForCharacters;

    if (charactersToShow.isEmpty) {
      return Center(
        child: Text(
          _searchController.text.isEmpty
              ? "No characters found"
              : "No characters match your search",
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
      itemCount: charactersToShow.length,
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        return CharacterItem(character: charactersToShow[index]);
      },
    );
  }

  Widget _buildAppBarTitle() {
    return Text('Characters ', style: TextStyle(color: MyColors.Mygray));
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyColors.MyYello,
        //  title: Text("characters", style: TextStyle(color: MyColors.Mygray)),
        title: _isSearching ? BuildSearchScreen() : _buildAppBarTitle(),
        leading: _isSearching
            ? BackButton(color: MyColors.Mygray)
            : Container(),
        actions: _BuildAppBarActions(),
      ),
      body: BuildBlocWidget(),
    );
  }
}
