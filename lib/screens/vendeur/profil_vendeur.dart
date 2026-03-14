import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileVendeur extends StatelessWidget {
  const ProfileVendeur({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Profil vendeur",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 15
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            /// 🔹 HEADER
            const SizedBox(height: 20),
            CircleAvatar(
              radius: 42,
              backgroundImage: NetworkImage(
                "https://images.unsplash.com/photo-1520975916090-3105956dac38",
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "MeMe Boutique",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              "Vendeur actif",
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 32),

            /// 🔹 INFOS
            _infoTile(Icons.email_outlined, "Email", "contact@memeboutique.com"),
            _infoTile(Icons.phone_outlined, "Téléphone", "+243 000 000 000"),
            _infoTile(Icons.location_on_outlined, "Localisation", "Kinshasa, RDC"),

            const SizedBox(height: 24),

            /// 🔹 GESTION
            _sectionTitle("Gestion"),
            _actionTile(context, Icons.storefront, "Informations de la boutique"),
            _actionTile(context, Icons.local_shipping_outlined, "Adresse & livraison"),
            _actionTile(context, Icons.credit_card_outlined, "Paiements"),

            const SizedBox(height: 16),

            /// 🔹 ACTIVITÉ
            _sectionTitle("Activité"),
            _actionTile(context, Icons.shopping_bag_outlined, "Commandes"),
            _actionTile(context, Icons.inventory_2_outlined, "Produits"),
            _actionTile(context, Icons.bar_chart_outlined, "Statistiques"),

            const SizedBox(height: 16),

            /// 🔹 COMPTE
            _sectionTitle("Compte"),
            _actionTile(context, Icons.security_outlined, "Sécurité"),
            _actionTile(context, Icons.support_agent_outlined, "Support"),
            _actionTile(
              context,
              Icons.logout,
              "Déconnexion",
              isDanger: true,
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  /// 🔹 INFO TILE
  Widget _infoTile(IconData icon, String title, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(
        title,
        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        value,
        style: GoogleFonts.poppins(fontSize: 13),
      ),
    );
  }

  /// 🔹 SECTION TITLE
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  /// 🔹 ACTION TILE
  Widget _actionTile(
    BuildContext context,
    IconData icon,
    String title, {
    bool isDanger = false,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isDanger ? Colors.red : Colors.white,
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w500,
          color: isDanger ? Colors.red : Colors.white,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
      onTap: () {
        // Navigator.push(...)
      },
    );
  }
}