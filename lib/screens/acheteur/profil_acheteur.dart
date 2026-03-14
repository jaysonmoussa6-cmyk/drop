import 'package:drop/screens/acheteur/adresse.dart';
import 'package:drop/screens/acheteur/commande.dart';
import 'package:drop/screens/acheteur/notifications.dart';
import 'package:drop/screens/acheteur/paramettre.dart';
import 'package:drop/screens/acheteur/suivis.dart';
import 'package:drop/screens/acheteur/support.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class BuyerProfilePage extends StatelessWidget {
  const BuyerProfilePage({super.key});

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
          "Mon profil",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontSize: 16
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// 👤 HEADER PROFIL
            Container(
              padding: const EdgeInsets.all(20),
              decoration: _box(),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 34,
                    backgroundImage: NetworkImage(
                      "https://i.pravatar.cc/300",
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Justin Kalumba",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "justin@email.com",
                        style: GoogleFonts.poppins(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// 📦 MES COMMANDES
            _profileItem(
              icon: Icons.shopping_bag_outlined,
              title: "Mes commandes",
              onTap: () {
               Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const OrdersPage(),
              ),
              );
              },
            ),

            /// 📍 ADRESSES
            _profileItem(
              icon: Icons.location_on_outlined,
              title: "Mes adresses",
              onTap: () {
             Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const BuyerAddressPage(),
              ),
              );
              },
            ),

            /// 💳 MOYENS DE PAIEMENT
            _profileItem(
              icon: Icons.credit_card,
              title: "Moyens de paiement",
              onTap: () {
                // Navigator.push(context,
                //  MaterialPageRoute(builder: (context)=> BuyerPaymentMethodsPage()));
              },
            ),

             _profileItem(
              icon: Icons.notifications,
              title: "Notifications",
              onTap: () {
                Navigator.push(context,
                 MaterialPageRoute(builder: (context)=> NotificationsPage()));
              },
            ),
              _profileItem(
              icon: Icons.settings,
              title: "Parametres ",
              onTap: () {
                Navigator.push(context,
                 MaterialPageRoute(builder: (context)=> AccountSettingsPage()));
              },
            ),
             _profileItem(
              icon: Icons.support_agent,
              title:" State",
              onTap: () {
                Navigator.push(context,
                 MaterialPageRoute(builder: (context)=> OrderTrackingPage()));
              },
            ),

            /// 🛟 SUPPORT
            _profileItem(
              icon: Icons.support_agent,
              title: "Support",
              onTap: () {
                Navigator.push(context,
                 MaterialPageRoute(builder: (context)=> SupportPage()));
              },
            ),

            const SizedBox(height: 20),

            /// 🚪 DÉCONNEXION
            _profileItem(
              icon: Icons.logout,
              title: "Se déconnecter",
              color: Colors.redAccent,
              onTap: () {
                // logout
              },
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 ITEM PROFIL
  Widget _profileItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color color = Colors.white,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: _box(),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.poppins(
                  color: color,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.white38,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 BOX STYLE
  BoxDecoration _box() {
    return BoxDecoration(
      color: Colors.grey.shade900,
      borderRadius: BorderRadius.circular(18),
    );
  }
}



