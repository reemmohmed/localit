import 'package:flutter/material.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ✅ صورة المستخدم
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue.shade100,
              backgroundImage: const NetworkImage(
                "https://i.pravatar.cc/300", // صورة عشوائية (تقدر تغيرها)
              ),
            ),
            const SizedBox(height: 12),

            // ✅ الاسم و الإيميل
            const Text(
              "Reem Mohamed",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text("reem@example.com", style: TextStyle(color: Colors.grey[600])),
            const SizedBox(height: 24),

            // ✅ أزرار الإعدادات
            Column(
              children: [
                CustomListProfile(
                  coloricon: Colors.blue,
                  iconleading: Icons.edit,
                  text: "Edit Profile",
                  onTap: () {},
                ),
                SizedBox(height: 24),
                const Divider(height: 0, endIndent: 50, indent: 50),
                SizedBox(height: 24),
                CustomListProfile(
                  coloricon: Colors.green,
                  iconleading: Icons.shopping_bag,
                  text: "My Orders",
                  onTap: () {},
                ),
                SizedBox(height: 24),
                const Divider(height: 0, endIndent: 50, indent: 50),
                SizedBox(height: 24),
                CustomListProfile(
                  coloricon: Colors.orange,
                  iconleading: Icons.settings,
                  text: "Settings",
                  onTap: () {},
                ),
                SizedBox(height: 24),
                const Divider(height: 0, endIndent: 50, indent: 50),
                SizedBox(height: 24),
                CustomListProfile(
                  coloricon: Colors.red,
                  iconleading: Icons.logout,
                  text: "Logout",
                  onTap: () {},
                ),
                SizedBox(height: 24),
                const Divider(height: 0, endIndent: 50, indent: 50),
                SizedBox(height: 24),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CustomListProfile extends StatelessWidget {
  const CustomListProfile({
    super.key,
    required this.iconleading,
    required this.text,
    required this.coloricon,
    this.onTap,
  });
  final IconData iconleading;
  final String text;
  final Color coloricon;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: Colors.grey[200], // اللون العادي
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.transparent),
      ),

      leading: Icon(
        iconleading,
        // Icons.edit
        color: coloricon,
        // Colors.blue,
      ),
      title: Text(
        // "Edit Profile"
        text,
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
