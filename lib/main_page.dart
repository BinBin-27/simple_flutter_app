import 'package:flutter/material.dart';
import 'package:ats_project/menu1.dart';
import 'package:ats_project/menu2.dart';
import 'package:ats_project/menu3.dart';
import 'package:ats_project/menu4.dart';
import 'package:ats_project/login_page.dart';

class MainPage extends StatelessWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Halaman Utama")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Baris 1: Menu 1 & Menu 2
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Menu1()),
                    );
                  },
                  child: Text("Menu 1"),
                ),
                SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Menu2()),
                    );
                  },

                  child: Text("Menu 2"),
                ),
              ],
            ),
            SizedBox(height: 16), // Jarak antar baris
            // Baris 2: Menu 3 & Menu 4
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MyCal()),
                    );
                  },
                  child: Text("Menu 3"),
                ),
                SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Menu4()),
                    );
                  },
                  child: Text("Menu 4"),
                ),
              ],
            ),
            SizedBox(height: 16), // Jarak sebelum tombol logout
            // Tombol Logout
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              },
              child: Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}
