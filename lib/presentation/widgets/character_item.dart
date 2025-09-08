import 'package:breakingbad_block_app/constants/my_colors.dart';
import 'package:breakingbad_block_app/data/models/Character.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../constants/Strings.dart';

class CharacterItem extends StatelessWidget {
  final Character character;

  const CharacterItem({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsetsDirectional.fromSTEB(8, 8, 8, 8),
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: MyColors.MyWhite,
        borderRadius: BorderRadius.circular(8),
      ),
      child: InkWell(
        onTap:()=> Navigator.pushNamed(context, CharectersDetailsScreen,arguments: character),
        child: GridTile(

          child: Hero(
            tag: character.charId,
            child: Container(
              color: MyColors.Mygray,
              child: (character.image.isNotEmpty && character.image != "")
                  ? FadeInImage.assetNetwork(
                      width: double.infinity,
                      height: double.infinity,
                      placeholder: "assets/images/Loading.gif",
                      image: character.image,
                      fit: BoxFit.cover,
                      imageErrorBuilder: (context, error, stackTrace) {
                        return Image.asset("assets/images/placeHolder.png");
                      },
                    )
                  : Image.asset("assets/images/placeHolder.png"),
            ),
          ),
          footer: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            color: Colors.black54,
            alignment: Alignment.bottomCenter,
            child: Text(
              "${character.name}",
              style: TextStyle(height: 1.3, fontWeight: FontWeight.bold),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
