import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:localit/core/widget/navebar/navebar_app.dart';
import 'package:localit/core/widget/titel_text.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Logen"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Column(
            children: [
              TitelText(text: "WellCom Back🖐🖐🖐😉"),
              const SizedBox(height: 10),
              TextField(
                controller: TextEditingController(),
                decoration: InputDecoration(
                  hintText: "Enter Your name",
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: TextEditingController(),
                decoration: InputDecoration(
                  hintText: "Enter Your Emial",
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextField(
                obscureText: true,

                decoration: InputDecoration(
                  hintText: "Enter Your password",

                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  log("Hellow progect in the world");
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) {
                        return NavebarApp();
                      },
                    ),
                  );
                },
                child: Text("Logn"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
 // used FtuerBuilder // switch (snackshot.)