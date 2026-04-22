import 'package:flutter/material.dart';
import 'package:flutter_session2/screens/Setting.dart';

import 'GalleryScreen.dart';
class MainShell extends StatefulWidget {
  String name;
  String userName;
  MainShell({required this.name,required this.userName});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int currentIndex=0;

  @override
  Widget build(BuildContext context) {
    List<Widget> pages=[
      GalleryScreen(),
      Setting(name: widget.name, userName: widget.userName),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Container(
          width: 15,
          height: 15,
          margin: EdgeInsets.all(8),
          decoration: BoxDecoration(
              color: Color(0xff6EC9F7),
              borderRadius: BorderRadius.circular(10)

          ),
          child: Icon(Icons.bolt_outlined,size: 22,),
        ),
        centerTitle: true,
        title: Text("Color Explorer",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.black)),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage("https://th.bing.com/th/id/OIP.dCpgPQ0i-xX2gZ-yonm54gHaHa?w=191&h=191&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3"),

            ),
          ),
        ],
      ),
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index){
          setState(() {
            currentIndex=index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.photo_camera_back),label: "Gallery"),
          BottomNavigationBarItem(icon: Icon(Icons.settings),label: "Setting"),

        ],
      ),
    );
  }
}
