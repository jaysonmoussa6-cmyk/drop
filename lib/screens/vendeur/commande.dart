import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:heroicons/heroicons.dart';

class Commande_Vendeurs extends StatefulWidget {
  const Commande_Vendeurs({super.key});

  @override
  State<Commande_Vendeurs> createState() => _Commande_VendeursState();
}

class _Commande_VendeursState extends State<Commande_Vendeurs> {
  String selectedTab = "All";
  String search = "";

  final List<Order> orders = [
    Order(
      id: "#ORD-1021",
      customer: "Jean Mukendi",
      product: "Baskets Nike",
      price: 45000,
      status: "Pending",
      date: "Today",
    ),
    Order(
      id: "#ORD-1020",
      customer: "Sarah Ilunga",
      product: "Sac cuir",
      price: 35000,
      status: "Paid",
      date: "Yesterday",
    ),
    Order(
      id: "#ORD-1019",
      customer: "Patrick Kalonji",
      product: "Montre luxe",
      price: 85000,
      status: "Shipped",
      date: "2 days ago",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredOrders = orders.where((o) {
      final matchesTab =
          selectedTab == "All" || o.status == selectedTab;
      final matchesSearch =
          o.id.toLowerCase().contains(search.toLowerCase()) ||
          o.customer.toLowerCase().contains(search.toLowerCase());
      return matchesTab && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Text(
          "Commande",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 15
          ),
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [
          /// SEARCH
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) => setState(() => search = value),
              decoration: InputDecoration(
                hintText: "Search order or customer",
                prefixIcon: Icon(FeatherIcons.search),
                filled: true,
                fillColor: Colors.grey.shade900,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          /// TABS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _tab("All"),
                _tab("Pending"),
                _tab("Paid"),
                _tab("Shipped"),
              ],
            ),
          ),

          const SizedBox(height: 12),

          /// LIST
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredOrders.length,
              itemBuilder: (context, index) {
                final order = filteredOrders[index];
                return _orderCard(order);
              },
            ),
          ),
        ],
      ),
    );
  }

  /// ================= COMPONENTS =================

  Widget _tab(String title) {
    final isActive = selectedTab == title;
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = title),
        child: Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: isActive ? Colors.grey : Colors.grey.shade500,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: isActive ? Colors.white : Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _orderCard(Order order) {
    Color statusColor;
    switch (order.status) {
      case "Paid":
        statusColor = Colors.green;
        break;
      case "Shipped":
        statusColor = Colors.blue;
        break;
      default:
        statusColor = Colors.orange;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                order.id,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  order.status,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            "Customer: ${order.customer}",
            style: GoogleFonts.poppins(fontSize: 13, color: Colors.white),
          ),
          Text(
            "Product: ${order.product}",
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 10),

          /// FOOTER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${order.price} FC",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold, color: Colors.black
                ),
              ),
              Text(
                order.date,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// ================= MODEL =================
class Order {
  final String id;
  final String customer;
  final String product;
  final int price;
  final String status;
  final String date;

  Order({
    required this.id,
    required this.customer,
    required this.product,
    required this.price,
    required this.status,
    required this.date,
  });
}