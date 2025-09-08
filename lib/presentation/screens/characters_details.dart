import 'package:breakingbad_block_app/constants/my_colors.dart';
import 'package:flutter/material.dart';

import '../../data/models/Character.dart';

class CharactersDetails extends StatelessWidget {
  final Character character;

  const CharactersDetails({super.key, required this.character});
  Widget characterInfo(String title, String value) {
    return RichText(text: TextSpan(
      children: [
        TextSpan(text: title,
        style: TextStyle(color: MyColors.MyWhite,fontWeight: FontWeight.bold,fontSize: 18,)
        ),
        TextSpan(text: value,
            style: TextStyle(color: MyColors.MyWhite,fontSize: 16)
        )
      ]
    ), maxLines: 1, overflow: TextOverflow.fade);
  }

  Widget buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 600,
      pinned: true,
      stretch: true,
      backgroundColor: MyColors.Mygray,
      flexibleSpace: FlexibleSpaceBar(
        //centerTitle: true,
        title: Text(
          character.name,
          style: TextStyle(color: MyColors.MyWhite),
          // textAlign: TextAlign.start,
        ),
        background: Hero(
          tag: character.charId,
          child: Image.network(character.image, fit: BoxFit.cover),
        ),
      ),
    );
  }
  Widget buildDivider(double endIndent){
    return Divider(
      color: MyColors.MyYello,
      height: 30,
      endIndent:endIndent ,
      thickness: 2,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.Mygray,
      body: CustomScrollView(
        slivers: [
          buildSliverAppBar(),
          SliverList(
            delegate: SliverChildListDelegate([
              Container(
                margin: EdgeInsets.fromLTRB(14, 14, 14, 0),
                padding: EdgeInsets.all(8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    characterInfo('gender : ',character.gender ),
                    buildDivider(300),
                    characterInfo('origin : ',character.species ),
                    buildDivider(300),
                    characterInfo('status : ',character.statusIfDeadOrAlive ),
                    buildDivider(300),
                    characterInfo('created  : ',character.created ),
                    buildDivider(300),
                    SizedBox(height: 500,)

                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
