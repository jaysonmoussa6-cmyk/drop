import 'package:drop/screens/acheteur/details_produits.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:heroicons/heroicons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:heroicons/heroicons.dart';


class MarketPlace extends StatefulWidget {
  const MarketPlace({super.key});

  @override
  State<MarketPlace> createState() => _MarketPlaceState();
}

enum MarketplaceTab { explorer, forYou, following }

class _MarketPlaceState extends State<MarketPlace> {
  MarketplaceTab selectedTab = MarketplaceTab.explorer;

  final ScrollController _scrollController = ScrollController();
  final List<Map<String, dynamic>> products = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadMoreProducts();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >
              _scrollController.position.maxScrollExtent - 300 &&
          !isLoading) {
        _loadMoreProducts();
      }
    });
  }

  void _loadMoreProducts() async {
    isLoading = true;

    await Future.delayed(const Duration(milliseconds: 800));

    final newProducts = List.generate(10, (index) {
      final id = products.length + index + 1;
      return {
        "image": "https://picsum.photos/500/700?random=$id",
        "name": "Produit tendance #$id",
        "price": "${25 + index} 000 FC",
      };
    });

    setState(() {
      products.addAll(newProducts);
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      /// BODY
      body: SafeArea(
        child: Column(
          children: [
            /// TOP TABS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  _tab("Explorer", MarketplaceTab.explorer),
                  const SizedBox(width: 24),
                  _tab("Pour vous", MarketplaceTab.forYou),
                  const SizedBox(width: 24),
                  _tab("Tendance", MarketplaceTab.following),
                ],
              ),
            ),

            /// GRID INFINI
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: MasonryGridView.count(
                  controller: _scrollController,
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductDetailPage(
                              product: product,
                              allProducts: products,
                            ),
                          ),
                        );
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// IMAGE
                          ClipRRect(
                            borderRadius: BorderRadius.circular(18),
                            child: Container(
                              height: index.isEven ? 270 : 270,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(product["image"]),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 6),

                          /// NOM PRODUIT
                          Text(
                            product["name"],
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),

                          /// PRIX
                          Text(
                            product["price"],
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),

    );
  }

  /// TAB WIDGET
  Widget _tab(String title, MarketplaceTab tab) {
    final bool isActive = selectedTab == tab;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = tab;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight:
                  isActive ? FontWeight.w600 : FontWeight.w400,
              color: isActive ? Colors.white : Colors.white38,
            ),
          ),
          const SizedBox(height: 6),
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: 3,
            width: isActive ? 26 : 0,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}



