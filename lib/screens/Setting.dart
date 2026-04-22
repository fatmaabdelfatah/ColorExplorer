import 'package:flutter/material.dart';

import 'LoginScreen.dart';
class Setting extends StatelessWidget {
  final String name;
  final String userName;

  Setting({required this.name, required this.userName});

  @override
  Widget build(BuildContext context) {

    List<Map<String, String>> devInfo = [
      {"title": "Developer Name", "value": name},
      {"title": "UserName", "value": userName},
    ];

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            SizedBox(height: 60),

            Text(
              "Welcome ",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 30),

            Expanded(
              child: ListView.builder(
                itemCount: devInfo.length,
                itemBuilder: (context, index) {
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      title: Text(devInfo[index]["title"]!),
                      subtitle: Text(devInfo[index]["value"]!),
                    ),
                  );
                },
              ),
            ),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff6EC9F7),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                        (route) => false,
                  );
                },
                child: Text(
                  "Logout",
                  style: TextStyle(fontSize: 18,color: Colors.white),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}