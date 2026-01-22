

 import 'package:flutter/material.dart';
class DrawerApp extends StatelessWidget {
  const DrawerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.blueAccent,
      child: ListView(
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
        children: [
          // const DrawerHeader(
          //   decoration: BoxDecoration(
          //     color: Colors.grey, // لون مختلف للهيدر
          //   ),
          //   child: Text(
          //     'Categories',
          //     style: TextStyle(color: Colors.white, fontSize: 24),
          //   ),
          // ),
          ListTile(
            leading: const Icon(Icons.home, color: Colors.white),
            title: const Text('Home', style: TextStyle(color: Colors.white)),
            onTap: () {
              // التنقل لصفحة Home
            },
          ),
          ListTile(
            leading: const Icon(Icons.phone_android, color: Colors.white),
            title: const Text('Mobiles', style: TextStyle(color: Colors.white)),
            onTap: () {
              // التنقل لصفحة Mobiles
            },
          ),
          ListTile(
            leading: const Icon(Icons.laptop, color: Colors.white),
            title: const Text('Laptops', style: TextStyle(color: Colors.white)),
            onTap: () {
              // التنقل لصفحة Laptops
            },
          ),
          ListTile(
            leading: const Icon(Icons.watch, color: Colors.white),
            title: const Text('Watches', style: TextStyle(color: Colors.white)),
            onTap: () {
              // التنقل لصفحة Watches
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.white),
            title: const Text("Logout", style: TextStyle(color: Colors.white)),
            onTap: () {
              // تسجيل خروج
            },
          ),
        ],
      ),
    );
  }
}
