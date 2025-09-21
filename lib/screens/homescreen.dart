import 'package:flutter/material.dart';

import 'package:tune_app/screens/customlistview_widget.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text("Flutter Tune", style: TextStyle(color: Colors.white)),
        ),
        backgroundColor: Color(0xff253139),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          for (var item in colors)
            ListItemView(tune: item.sound, containerColor: item.itemColor),
        ],
      ),
    );
  }
}
