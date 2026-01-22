import 'package:flutter/material.dart';
import 'package:localit/Fetusers/Home/presentation/view/subcategory_view.dart';

class CategoryGridPage extends StatelessWidget {
  const CategoryGridPage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {"name": "Makeup", "icon": Icons.brush},
      {"name": "Skincare", "icon": Icons.face},
      {"name": "Haircare", "icon": Icons.cut},
      {"name": "Fragrance", "icon": Icons.spa},
      {"name": "Accessories", "icon": Icons.watch},
      {"name": "Health", "icon": Icons.favorite},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // عمودين
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1, // مربع
          ),
          itemBuilder: (context, index) {
            final category = categories[index];
            return GestureDetector(
              onTap: () {
                // هنا نفتح صفحة السب كاتيجوري
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SubCategoryView(
                      categoryName: category["name"] as String,
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(category["icon"] as IconData, size: 50, color: Colors.blue),
                    const SizedBox(height: 10),
                    Text(
                      category["name"] as String,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
