import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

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
          "Support & Aide",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontSize: 15),
        ),
      ),

      /// BODY
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle("Besoin d’aide ?"),

          _supportTile(
            icon: Icons.help_outline,
            title: "Questions fréquentes (FAQ)",
            onTap: () {
              // Navigator.push(...)
            },
          ),

          _supportTile(
            icon: Icons.chat_bubble_outline,
            title: "Chat avec le support",
            subtitle: "Réponse rapide",
            onTap: () {
              // Live chat
            },
          ),

          _supportTile(
            icon: Icons.phone_outlined,
            title: "Contacter via WhatsApp",
            subtitle: "+243 XXX XXX XXX",
            onTap: () {
              // open WhatsApp
            },
          ),

          _supportTile(
            icon: Icons.email_outlined,
            title: "Envoyer un email",
            subtitle: "support@drop.app",
            onTap: () {
              // mailto
            },
          ),

          const SizedBox(height: 24),
          _sectionTitle("Commandes"),

          _supportTile(
            icon: Icons.report_problem_outlined,
            title: "Signaler un problème",
            subtitle: "Commande, paiement, livraison",
            onTap: () {
              // Navigator.push(...)
            },
          ),

          _supportTile(
            icon: Icons.local_shipping_outlined,
            title: "Problème de livraison",
            onTap: () {},
          ),

          const SizedBox(height: 24),
          _sectionTitle("Informations"),

          _supportTile(
            icon: Icons.info_outline,
            title: "À propos de DROP",
            onTap: () {},
          ),

          _supportTile(
            icon: Icons.description_outlined,
            title: "Conditions & Confidentialité",
            onTap: () {},
          ),
        ],
      ),
    );
  }

  /// 🔹 SECTION TITLE
  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          color: Colors.white38,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  /// 🔹 SUPPORT TILE
  Widget _supportTile({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: Colors.white),
        title: Text(
          title,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle,
                style: GoogleFonts.poppins(
                  color: Colors.white38,
                  fontSize: 12,
                ),
              )
            : null,
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.white38,
        ),
      ),
    );
  }
}

