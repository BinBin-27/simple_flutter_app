import 'package:ats_project/login_page.dart';
import 'package:flutter/material.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register Page")),
      body: Container(
        child: Column(
          children: [
            TextFormField(
              decoration: InputDecoration(labelText: "Nama Lengkap"),
            ),
            TextFormField(decoration: InputDecoration(labelText: "Username")),
            TextFormField(
              decoration: InputDecoration(labelText: "Password"),
              obscureText: true,
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return LoginPage();
                    },
                  ),
                );
              },
              child: Text("Daftar"),
            ),
          ],
        ),
      ),
    );
  }
}
