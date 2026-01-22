import 'package:flutter/material.dart';
import 'package:localit/Fetusers/profile/presentation/view/profile_view.dart';
import 'package:localit/Fetusers/search/presentation/view/search_view.dart';
import 'package:localit/Fetusers/test/testapp.dart';
import 'package:localit/core/util/function/applanguge.dart';
import 'package:localit/core/widget/drawer_app.dart';
import 'package:localit/core/widget/text_app_shimmer.dart';
import 'package:localit/l10n/app_localizations.dart';
import 'package:localit/Fetusers/Home/presentation/view/home_view.dart';

class NavebarApp extends StatelessWidget {
  const NavebarApp({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = AppLocalizations.of(context)!;

    return DefaultTabController(
      animationDuration: const Duration(milliseconds: 0),

      length: 4, // عدد التابات
      child: Scaffold(
        // backgroundColor: Colors.white,
        drawer: DrawerApp(),

        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: true,
          title: TextAppShammer(lable: "Funy app"),
          actions: [
            IconButton(
              icon: const Icon(Icons.language),
              onPressed: () {
                applanguge(context, tr);
              },
            ),
          ],
          bottom: const TabBar(
            overlayColor: WidgetStatePropertyAll(
              Colors.transparent,
            ), // يخفي اللون الأخضر
            indicator: UnderlineTabIndicator(
              borderSide: BorderSide(width: 2.0, color: Colors.blue),
            ),

            indicatorColor: Colors.transparent, // يخفي الخط أو المربع

            tabs: [
              Tab(icon: Icon(Icons.home), text: "Home"),
              Tab(icon: Icon(Icons.search), text: "Search"),
              Tab(icon: Icon(Icons.person), text: "Profile"),
              Tab(icon: Icon(Icons.text_snippet), text: "Test"),
            ],
          ),
        ),

        body: const TabBarView(
          children: [HomeView(), SearchView(), ProfileView(), Testapp()],
        ),
      ),
    );
  }
}
