import 'package:flutter/material.dart';
import 'package:localit/Fetusers/Home/presentation/view/subcategory_view.dart';
import 'package:localit/core/const/image_app.dart';
import 'package:localit/core/widget/subtitel.dart';
import 'package:localit/core/widget/titel_text.dart';

import '../../../../l10n/app_localizations.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final tr = AppLocalizations.of(context)!;
    return Scaffold(
    
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListView.builder(
                itemCount: 3,
                shrinkWrap: true, // يخلي الليست فيو تاخد مساحة العناصر بس
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CustomcardItemHome(),
                  );
                },
              ),

              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) {
                        return SubCategoryView(categoryName: "Makeup");
                      },
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(
                  12,
                ), // عشان تأثير الضغط يبقى ناعم
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.blue.shade50, // خلفية خفيفة
                    border: Border.all(color: Colors.blue, width: 1.5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.2),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.category, color: Colors.blue),
                      const SizedBox(width: 8),
                      TitelText(
                        text: "Categories",
                        color: Colors.blue,
                        fontSize: 16,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.01),
              // SizedBox(
              //   height: size.height * .08,
              //   child: ListView.builder(
              //     itemCount: 10,
              //     scrollDirection: Axis.horizontal,
              //     itemBuilder: (context, index) {
              //       return Padding(
              //         padding: const EdgeInsets.all(8.0),
              //         child: CustomCatogery(),
              //       );
              //     },
              //   ),
              // ),
              SizedBox(height: size.height * 0.01),
              GridView.builder(
                shrinkWrap: true, // يخلي الجريد فيو تاخد مساحة العناصر بس
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 6, // عدد العناصر
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // كام كارت في الصف
                  crossAxisSpacing: 12,

                  mainAxisSpacing: 12,
                  childAspectRatio: 0.8, // نسبة العرض للارتفاع
                ),
                itemBuilder: (context, index) {
                  return const CustomGrid();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomGrid extends StatelessWidget {
  const CustomGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final tr = AppLocalizations.of(context)!;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),

            child: Image.asset(
              ImageApp.profile,
              height: size.height * .15,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),

          const Text(
            "enyveeeeeeeeeeeeetr",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            "kdsnfm",
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),

          const SizedBox(height: 8),

          // أيقونة
          Align(
            alignment: Alignment.centerRight,
            child: Icon(Icons.shopping_cart, color: Colors.red),
          ),
        ],
      ),
    );
  }
}

class CustomCatogery extends StatelessWidget {
  const CustomCatogery({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(right: 4, left: 4),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          "dmscnmxeori",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class CustomcardItemHome extends StatelessWidget {
  const CustomcardItemHome({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final tr = AppLocalizations.of(context)!;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              // الصورة
              Image.asset(
                ImageApp.soshey,
                height: size.height * .12,
                width: size.width * .18,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 12),

              // النصوص (title + subtitle + price)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Product Title Product Title",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Product Subtitle",
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "\$25.00",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),

              // أيقونة
              GestureDetector(
                onTap: () {},
                child: const Icon(Icons.add, color: Colors.blue),
              ),
              SizedBox(width: size.width * .01),
              GestureDetector(
                onTap: () {},
                child: const Icon(Icons.remove, color: Colors.blue),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
