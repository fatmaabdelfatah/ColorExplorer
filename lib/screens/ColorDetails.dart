import 'package:flutter/material.dart';

class ColorDetails extends StatelessWidget {
  Color color;
   ColorDetails({required this.color});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: color,
      body: Padding(
        padding: EdgeInsets.all(15),
        child: FloatingActionButton(
          onPressed: () => Navigator.pop(context),
          backgroundColor: color.withOpacity(0.5),
          child: Center(child:Icon(Icons.arrow_back, color: Colors.black),)
        )
      ),
    );
  }
}
