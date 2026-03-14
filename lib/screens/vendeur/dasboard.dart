


import 'package:drop/screens/vendeur/model_boutique.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';


class Dashboard extends StatefulWidget {
  final Boutique  boutique;

  const Dashboard({
    super.key,
    required this.boutique,
  });

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  String selectedRange = "90";
  String searchQuery = "";

  late List<SalesData> salesData;

  @override
  void initState() {
    super.initState();
    salesData = _generateSales();
  }

  List<SalesData> _generateSales() {
    return List.generate(30, (index) {
      return SalesData(
        DateTime.now().subtract(Duration(days: 30 - index)),
        (index * 300 + 500 + (index % 5) * 800).toDouble(),
      );
    });
  }

  double get totalSales =>
      salesData.fold(0, (sum, item) => sum + item.amount);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

                          /// HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _badge(
                      widget.boutique.name.length >= 2
                          ? widget.boutique.name.substring(0, 2).toUpperCase()
                          : widget.boutique.name.toUpperCase(),
                    ),
                  // _badge(
                  //   widget.boutique.name.substring(0, 2).toUpperCase(),
                  // ),
                  IconButton(
                    icon: const Icon(Icons.notifications_none, color: Colors.black),
                    onPressed: () {},
                  )
                ],
              ),

              const SizedBox(height: 16),

              /// SEARCH (DYNAMIQUE)
              TextField(
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: "Search orders, products...",
                  prefixIcon: Icon(FeatherIcons.search),
                  filled: true,
                  fillColor: Colors.grey.shade900,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// FILTERS
              Row(
                children: [
                  _filter("30", "Last 30 days"),
                  const SizedBox(width: 8),
                  _filter("90", "Last 90 days"),
                  const Spacer(),
                  _filter("report", "Report", icon: Icons.insert_chart),
                ],
              ),

              const SizedBox(height: 20),

              /// STATS
              _statsCard(),

              const SizedBox(height: 20),

              /// QUICK ACTIONS
              Row(
                children: [
                  Expanded(
                    child: _actionCard("18", "Orders to fulfill",
                        Icons.inventory_2_outlined),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _actionCard(
                        "22", "Orders pending", Icons.timelapse),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ================= COMPONENTS =================

  Widget _statsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade800,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Ventes total",
              style: GoogleFonts.poppins(color: Colors.grey)),

          const SizedBox(height: 6),

          Row(
            children: [
              Text(
                "\$${totalSales.toStringAsFixed(2)}",
                style: GoogleFonts.poppins(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white
                ),
              ),
              const SizedBox(width: 10),
              Text("↑ 265%",
                  style: GoogleFonts.poppins(
                      color: Colors.green,
                      fontWeight: FontWeight.w600)),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _kpi("Orders", "716", "↑214%"),
              _kpi("Conversion", "1.64%", "↑115%"),
            ],
          ),

          const SizedBox(height: 20),

          /// REAL GRAPH
          SizedBox(
            height: 160,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    isCurved: true,
                    color: Colors.green,
                    barWidth: 3,
                    dotData: FlDotData(show: false),
                    spots: salesData
                        .asMap()
                        .entries
                        .map(
                          (e) => FlSpot(
                            e.key.toDouble(),
                            e.value.amount / 1000,
                          ),
                        )
                        .toList(),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _filter(String value, String label, {IconData? icon}) {
    final isActive = selectedRange == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRange = value;
          salesData = _generateSales();
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? Colors.black : Colors.grey.shade800,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16),
              const SizedBox(width: 6),
            ],
            Text(label, style: GoogleFonts.poppins(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _kpi(String label, String value, String percent) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 4),
        Row(
          children: [
            Text(value,
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black)),
            const SizedBox(width: 6),
            Text(percent,
                style: GoogleFonts.poppins(
                    color: Colors.green, fontSize: 12)),
          ],
        )
      ],
    );
  }

  Widget _actionCard(String value, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 26),
          const SizedBox(height: 12),
          Text(value,
              style: GoogleFonts.poppins(
                  fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
          Text(label,
              style:
                  GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _badge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.deepPurple,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(text,
          style: GoogleFonts.poppins(
              color: Colors.white, fontWeight: FontWeight.w600)),
    );
  }
}

class SalesData {
  final DateTime date;
  final double amount;

  SalesData(this.date, this.amount);
}








