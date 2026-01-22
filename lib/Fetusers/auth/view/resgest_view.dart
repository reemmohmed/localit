import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:localit/Fetusers/Home/presentation/view/home_view.dart';
import 'package:localit/core/widget/navebar/navebar_app.dart';

class ResgestView extends StatelessWidget {
  const ResgestView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Regester"),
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
                      builder: (contex) {
                        return NavebarApp();
                      },
                    ),
                  );
                },
                child: Text("Regest"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
 // used FtuerBuilder // switch (snackshot.)