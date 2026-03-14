import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:heroicons/heroicons.dart';




import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SellerProducts extends StatefulWidget {
  const SellerProducts({super.key});

  @override
  State<SellerProducts> createState() => _SellerProductsState();
}

class _SellerProductsState extends State<SellerProducts> {
  String selectedFilter = "All";
  String searchQuery = "";

  final List<Product> products = [
    Product(
      id: "P001",
      name: "Nike Air Force 1",
      price: 120000,
      stock: 14,
      status: "Active",
      image: "https://images.unsplash.com/photo-1512436991641-6745cdb1723f",
    ),
    Product(
      id: "P002",
      name: "iPhone 13 Pro",
      price: 950000,
      stock: 0,
      status: "Out",
      image: "https://images.unsplash.com/photo-1512436991641-6745cdb1723f",
    ),
    Product(
      id: "P003",
      name: "Casque Bluetooth",
      price: 45000,
      stock: 32,
      status: "Draft",
      image: "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredProducts = products.where((product) {
      final matchesSearch =
          product.name.toLowerCase().contains(searchQuery.toLowerCase());

      final matchesFilter =
          selectedFilter == "All" || product.status == selectedFilter;

      return matchesSearch && matchesFilter;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Text(
          "Produits",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        onPressed: () {
          // TODO: navigate to add product
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// SEARCH
            TextField(
              onChanged: (value) {
                setState(() => searchQuery = value);
              },
              decoration: InputDecoration(
                hintText: "Cherchez un produit",
                prefixIcon:  Icon(FeatherIcons.search),
                filled: true,
                fillColor:   Colors.grey.shade900,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 14),

            /// FILTERS
            Row(
              children: [
                _filterChip("All"),
                _filterChip("Active"),
                _filterChip("Draft"),
                _filterChip("Out"),
              ],
            ),

            const SizedBox(height: 16),

            /// PRODUCTS LIST
            Expanded(
              child: ListView.separated(
                itemCount: filteredProducts.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return _productCard(filteredProducts[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= COMPONENTS =================

  Widget _filterChip(String label) {
    final isActive = selectedFilter == label;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () {
          setState(() => selectedFilter = label);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.grey,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: isActive ? Colors.black : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  Widget _productCard(Product product) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
      color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [

          /// IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              product.image,
              height: 60,
              width: 60,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 12),

          /// INFO
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w400,
                    color: Colors.white
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "${product.price} FC",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.bold
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Stock: ${product.stock}",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.white
                  ),
                ),
              ],
            ),
          ),

          /// STATUS
          _statusBadge(product.status),
        ],
      ),
    );
  }

  Widget _statusBadge(String status) {
    Color color;

    switch (status) {
      case "Active":
        color = Colors.green;
        break;
      case "Draft":
        color = Colors.orange;
        break;
      case "Out":
        color = Colors.red;
        break;
      default:
        color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        status,
        style: GoogleFonts.poppins(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// MODEL
class Product {
  final String id;
  final String name;
  final int price;
  final int stock;
  final String status;
  final String image;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.status,
    required this.image,
  });
}





