import 'package:flutter/material.dart';
import 'package:localit/Fetusers/auth/view/login_view.dart';
import 'package:localit/core/const/image_app.dart';
import 'package:localit/core/const/styels.dart';
import 'package:localit/core/widget/navebar/navebar_app.dart';

class CustomSplash extends StatelessWidget {
  const CustomSplash({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox.expand(
          child: Image.asset(ImageApp.profile, fit: BoxFit.cover),
        ),
        Center(
          child: Buttons.elevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) {
                    return LoginView();
                  },
                ),
              );
            },
            text: "  Let's Go the app  ",
          ),
        ),
      ],
    );
  }
}
