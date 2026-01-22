import 'package:flutter/material.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  String searchQuery = "";
  String selectedFilter = "All";
  double minPrice = 0;
  double maxPrice = 500;
  int selectedRating = 0;

  final List<String> products = [
    "Lipstick",
    "Foundation",
    "Eyeliner",
    "Shampoo",
    "Conditioner",
    "Serum",
  ];

  @override
  Widget build(BuildContext context) {
    final filteredProducts = products.where((p) {
      final matchesSearch = p.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesFilter =
          selectedFilter == "All" || p.startsWith(selectedFilter);

      // ✅ لسه هنا مفيش أسعار أو تقييم، دي تقدر تضيفها لو هتربط بمنتجات حقيقية
      return matchesSearch && matchesFilter;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        title: TextField(
          decoration: const InputDecoration(
            hintText: "Search products...",
            border: InputBorder.none,
          ),
          onChanged: (value) {
            setState(() {
              searchQuery = value;
            });
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                builder: (context) {
                  return _buildFilterSheet();
                },
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: filteredProducts.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) {
            final product = filteredProducts[index];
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
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.shopping_bag, size: 48),
                  const SizedBox(height: 8),
                  Text(
                    product,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "\$25.00",
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFilterSheet() {
    double tempMinPrice = minPrice;
    double tempMaxPrice = maxPrice;
    int tempSelectedRating = selectedRating;
    String tempCategory = selectedFilter;

    return StatefulBuilder(
      builder: (context, setModalState) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Filter Products",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),

                // ✅ Category Filter
                const Text(
                  "Category",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Wrap(
                  spacing: 8,
                  children: ["All", "Makeup", "Skincare", "Hair", "Perfume"]
                      .map(
                        (f) => ChoiceChip(
                          label: Text(f),
                          selected: tempCategory == f,
                          onSelected: (val) {
                            setModalState(() => tempCategory = f);
                          },
                        ),
                      )
                      .toList(),
                ),

                const SizedBox(height: 16),

                // ✅ Price Range
                const Text(
                  "Price Range",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                RangeSlider(
                  values: RangeValues(tempMinPrice, tempMaxPrice),
                  min: 0,
                  max: 1000,
                  divisions: 20,
                  labels: RangeLabels(
                    "\$${tempMinPrice.toInt()}",
                    "\$${tempMaxPrice.toInt()}",
                  ),
                  onChanged: (values) {
                    setModalState(() {
                      tempMinPrice = values.start;
                      tempMaxPrice = values.end;
                    });
                  },
                ),

                const SizedBox(height: 16),

                // ✅ Rating Filter
                const Text(
                  "Rating",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Row(
                  children: List.generate(5, (i) {
                    return IconButton(
                      icon: Icon(
                        i < tempSelectedRating ? Icons.star : Icons.star_border,
                        color: Colors.amber,
                      ),
                      onPressed: () {
                        setModalState(() {
                          tempSelectedRating = i + 1;
                        });
                      },
                    );
                  }),
                ),

                const SizedBox(height: 16),

                // ✅ Apply Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        minPrice = tempMinPrice;
                        maxPrice = tempMaxPrice;
                        selectedRating = tempSelectedRating;
                        selectedFilter = tempCategory;
                      });
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text("Apply Filters"),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
