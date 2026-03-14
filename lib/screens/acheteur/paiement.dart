import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BuyerPaymentMethodsPage extends StatefulWidget {
  const BuyerPaymentMethodsPage({super.key});

  @override
  State<BuyerPaymentMethodsPage> createState() =>
      _BuyerPaymentMethodsPageState();
}

class _BuyerPaymentMethodsPageState extends State<BuyerPaymentMethodsPage> {
  int selectedIndex = 0;

  final List<PaymentMethod> methods = [
    PaymentMethod(
      type: "Carte Visa",
      details: "****** 4231",
      icon: Icons.credit_card,
    ),
    PaymentMethod(
      type: "Africa Pay",
      details: "Solde principal",
      icon: Icons.account_balance_wallet,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      /// APP BAR
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Moyens de paiement",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontSize: 14),
        ),
      ),

      /// BODY
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: methods.length,
              itemBuilder: (context, index) {
                final method = methods[index];
                final isSelected = index == selectedIndex;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade900,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color:
                            isSelected ? Colors.indigo : Colors.transparent,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        /// ICON
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade800,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            method.icon,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(width: 14),

                        /// INFOS
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                method.type,
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                method.details,
                                style: GoogleFonts.poppins(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),

                        /// DEFAULT
                        if (isSelected)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.indigo,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "Par défaut",
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 11,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          /// ➕ ADD PAYMENT
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
                onPressed: () {
                  // Navigator.push -> AddPaymentMethodPage
                },
                child: Text(
                  "Ajouter un moyen de paiement",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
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

/// 🧱 MODEL
class PaymentMethod {
  final String type;
  final String details;
  final IconData icon;

  PaymentMethod({
    required this.type,
    required this.details,
    required this.icon,
  });
}