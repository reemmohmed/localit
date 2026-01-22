import 'package:flutter/material.dart';
import 'package:localit/core/const/image_app.dart';
import 'package:localit/core/widget/titel_text.dart';
import 'package:shimmer/shimmer.dart';

class Productsview extends StatelessWidget {
  final String category;
  final String subCategory;

  const Productsview({
    super.key,
    required this.category,
    required this.subCategory,
  });
  final bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: TitelText(text: "$category - $subCategory"),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: 10, // اربطيها بالمنتجات الفعلية
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // عدد الأعمدة
            crossAxisSpacing: 16, // المسافة الأفقية
            mainAxisSpacing: 12, // المسافة الرأسية
            childAspectRatio: 0.9, // نسبة العرض للارتفاع
          ),
          itemBuilder: (context, index) {
            if (isLoading) {
              // أثناء التحميل
              return const ShimmerProductItem();
            } else {
              return CustomProduct();
            }
          },
        ),
      ),
    );
  }
}

class CustomProduct extends StatelessWidget {
  const CustomProduct({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صورة المنتج
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Image.asset(
                ImageApp.profile, // غيرها بالصورة الفعلية
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Product Name",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4),
                Text(
                  "\$25.00",
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ShimmerProductItem extends StatelessWidget {
  const ShimmerProductItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // صورة وهمية
            Container(
              height: 130,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 8),
            // اسم المنتج الوهمي
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              height: 14,
              width: 100,
              color: Colors.white,
            ),
            const SizedBox(height: 6),
            // السعر الوهمي
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              height: 14,
              width: 60,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
