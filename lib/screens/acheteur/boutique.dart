import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class SellerShopPage extends StatelessWidget {
  final String shopName;
  final String description;
  final List<Map<String, dynamic>> products;

  const SellerShopPage({
    super.key,
    required this.shopName,
    required this.description,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      /// APP BAR
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          shopName,
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),

      /// BODY
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                /// DESCRIPTION BOUTIQUE
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      description,
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                  ),
                ),

                /// PRODUITS DU VENDEUR
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverMasonryGrid.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// IMAGE
                          ClipRRect(
                            borderRadius: BorderRadius.circular(18),
                            child: Image.network(
                              product["image"],
                              height: index.isEven ? 220 : 260,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(height: 8),

                          /// NOM PRODUIT
                          Text(
                            product["name"],
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          const SizedBox(height: 4),

                          /// PRIX
                          Text(
                            product["price"],
                            style: GoogleFonts.poppins(
                              color: Colors.white70,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                const SliverToBoxAdapter(
                  child: SizedBox(height: 90),
                ),
              ],
            ),
          ),

          /// BOUTON PAYER
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
                onPressed: () {
  //                 Navigator.push(
  //   context,
  //   MaterialPageRoute(
  //     builder: (_) => CheckoutPage(
  //       cartItems: cartItems,
  //       totalPrice: totalPrice,
  //     ),
  //   ),
  // );
                },
                child: Text(
                  "Payer",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}



