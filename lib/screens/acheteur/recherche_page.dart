import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:heroicons/heroicons.dart';





class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String query = "";
  String selectedCategory = "Tous";

  final List<String> categories = [
    "Tous",
    "Technologie",
    "Mode",
    "Selfies",
    "Finance",
  ];

  final List<Map<String, String>> allProducts = [
    {
      "name": "Iphone 6",
      "category": "Technologie",
      "price": "250 \$",
      "image": "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9",
    },
    {
      "name": "Macbook Pro",
      "category": "Technologie",
      "price": "1200 \$",
      "image": "https://images.unsplash.com/photo-1517336714731-489689fd1ca8",
    },
    {
      "name": "Sac cuir",
      "category": "Mode",
      "price": "80 \$",
      "image": "https://images.unsplash.com/photo-1512436991641-6745cdb1723f",
    },
     {
      "name": "Camera",
      "category": "Technologie",
      "price": "80 \$",
      "image": "https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f",
    },

  ];

  @override
  Widget build(BuildContext context) {
    final filteredProducts = allProducts.where((product) {
      final matchQuery = product["name"]!
          .toLowerCase()
          .contains(query.toLowerCase());

      final matchCategory =
          selectedCategory == "Tous" ||
          product["category"] == selectedCategory;

      return matchQuery && matchCategory;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            /// 🔍 SEARCH BAR
            Padding(
              padding: const EdgeInsets.all(12),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade900,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextField(
                  style: const TextStyle(color: Colors.white),
                  onChanged: (value) {
                    setState(() => query = value);
                  },
                  decoration:  InputDecoration(
                    icon: Icon(FeatherIcons.search, color: Colors.white54),
                    hintText: "Rechercher un produit",
                    suffixIcon: HeroIcon(HeroIcons.camera),
                    hintStyle: GoogleFonts.poppins(color: Colors.white54, fontSize: 13),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),

            /// 🏷️ FILTERS
            SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final isActive = selectedCategory == category;

                  return GestureDetector(
                    onTap: () {
                      setState(() => selectedCategory = category);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: isActive
                            ? Colors.white
                            : Colors.grey.shade900,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        category,
                        style: GoogleFonts.poppins(
                            fontSize: 13,
                          color: isActive
                              ? Colors.black
                              : Colors.white70,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            /// 🧱 RESULTS
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: filteredProducts.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.9,
                ),
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];

                  return GestureDetector(
                    onTap: () {
                      // 👉 ProductDetailPage plus tard
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        product["image"]!,
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class CategoryPage extends StatelessWidget {
  final String title;
  final List<Map<String, String>> products;

  const CategoryPage({
    super.key,
    required this.title,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    final filteredProducts = products
        .where((product) => product["category"] == title)
        .toList();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(title),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: filteredProducts.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          final product = filteredProducts[index];

          return GestureDetector(
            onTap: () {
              // 👉 PLUS TARD : ProductDetailPage
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    product["image"]!,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    color: Colors.black.withOpacity(0.25),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product["name"]!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            product["price"]!,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

