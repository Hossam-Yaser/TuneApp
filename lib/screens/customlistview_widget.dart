import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

// ignore: must_be_immutable
class ListItemView extends StatelessWidget {
  ListItemView({required this.tune, required this.containerColor, super.key});
  String tune;
  Color containerColor;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: () {
          final player = AudioPlayer();
          player.play(AssetSource(tune));
        },
        child: Container(color: containerColor),
      ),
    );
  }
}

class ItemColors {
  ItemColors({required this.itemColor, required this.sound});
  Color itemColor;
  String sound;
}

List<ItemColors> colors = [
  ItemColors(itemColor: Colors.red, sound: "note1.wav"),
  ItemColors(itemColor: Colors.orange, sound: "note2.wav"),
  ItemColors(itemColor: Colors.yellow, sound: "note3.wav"),
  ItemColors(itemColor: Colors.lightGreen, sound: "note4.wav"),
  ItemColors(itemColor: Colors.green, sound: "note5.wav"),
  ItemColors(itemColor: Colors.blue, sound: "note6.wav"),
  ItemColors(itemColor: Colors.purple, sound: "note7.wav"),
];
