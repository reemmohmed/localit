import 'package:flutter/material.dart';
import 'package:localit/Fetusers/Home/presentation/view/products_view.dart';
import 'package:localit/core/widget/titel_text.dart';
import 'package:shimmer/shimmer.dart';

class SubCategoryView extends StatelessWidget {
  final String categoryName;

  const SubCategoryView({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    final subcategories = {
      "Makeup": ["Lipstick", "Foundation", "Blush"],
      "Skincare": ["Moisturizer", "Serum", "Cleanser"],
      "Haircare": ["Shampoo", "Conditioner", "Hair Oil"],
      "Fragrance": ["Perfume", "Body Spray"],
      "Accessories": ["Bags", "Watches", "Glasses"],
      "Health": ["Vitamins", "Supplements"],
    };

    final list = subcategories[categoryName] ?? [];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,

        title: TitelText(text: categoryName),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 5,
      ),

      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) {
          final sub = list[index];
          return
          //         isLoading
          // ? ListView.builder(
          //     itemCount: 5,
          //     itemBuilder: (context, index) => const Padding(
          //       padding: EdgeInsets.all(16.0),
          //       child: ShimmerListTile(),
          //     ),
          //   )
          // :
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListTile(
              shape: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.transparent),
              ),
              tileColor: Colors.grey[200], // اللون العادي
              selectedTileColor: Colors.blue[100],

              // splashColor: Colors.red,
              title: TitelText(text: sub, color: Colors.black, fontSize: 16),
              onTap: () {
                // هنا تفتحي المنتجات الخاصة بالسب كاتيجوري
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        Productsview(category: categoryName, subCategory: sub),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class ShimmerListTile extends StatelessWidget {
  const ShimmerListTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: ListTile(
        tileColor: Colors.grey[200],
        title: Container(height: 16, width: 120, color: Colors.white),
      ),
    );
  }
}
