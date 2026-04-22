import 'package:flutter/material.dart';
import 'package:flutter_session2/screens/ColorDetails.dart';

class ColorItem {
  final String name;
  final Color color;
  final String hex;
  final String category;

  ColorItem(this.name, this.color, this.hex, this.category);
}

List<ColorItem> colors = [
  ColorItem("Sky Breeze", Color(0xFFB3E5FC), "#B3E5FC", "Pastel"),
  ColorItem("Sunset Glow", Color(0xFFFFCCBC), "#FFCCBC", "Warm"),
  ColorItem("Forest Mint", Color(0xFFC8E6C9), "#C8E6C9", "Nature"),
  ColorItem("Royal Lilac", Color(0xFFE1BEE7), "#E1BEE7", "Elegant"),

  ColorItem("Soft Peach", Color(0xFFFFDAB9), "#FFDAB9", "Warm"),
  ColorItem("Ocean Mist", Color(0xFFB2DFDB), "#B2DFDB", "Pastel"),
  ColorItem("Green Whisper", Color(0xFFD0F0C0), "#D0F0C0", "Nature"),
  ColorItem("Purple Dream", Color(0xFFD1C4E9), "#D1C4E9", "Elegant"),

  ColorItem("Blush Cloud", Color(0xFFF8BBD0), "#F8BBD0", "Pastel"),
  ColorItem("Golden Sand", Color(0xFFFFE082), "#FFE082", "Warm"),
  ColorItem("Leafy Calm", Color(0xFFA5D6A7), "#A5D6A7", "Nature"),
  ColorItem("Soft Violet", Color(0xFFCE93D8), "#CE93D8", "Elegant"),
];

class GalleryScreen extends StatelessWidget {
   GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(15, 30, 15, 0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),),

          SizedBox(height: 10),
          Expanded(
            child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.7,
                ),
                itemCount: colors.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                      onTap: (){
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => ColorDetails(color: colors[index].color),));
                      },
                      child: Item(color: colors[index].color, category: colors[index].category,hex:colors[index].hex,name: colors[index].name,));
                },),
          ),
        ],
      )
    );
  }
}

class Item extends StatelessWidget {
   Color color;
   String category;
   String hex;
   String name;
   Item({required this.color,required this.category,required this.hex,required this.name});


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15)
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadiusDirectional.only(
                      topEnd: Radius.circular(15),
                      topStart: Radius.circular(15),
                    ),
                    color: color,
                  ),
                ),
                Positioned(
                    bottom: 10,
                    left: 10,

                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child: Text(category),
                    ))
              ],
            ),
            SizedBox(height: 10),

            Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(name,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18))),
            SizedBox(height: 5),
            Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(hex,style: TextStyle(color: Colors.grey,fontSize: 15))),
          ],
        ),
      ),
    );
  }
}
