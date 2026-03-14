import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AccountSettingsPage extends StatelessWidget {
  const AccountSettingsPage({super.key});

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
          "Paramètres du compte",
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
          _sectionTitle("Compte"),

          _settingTile(
            icon: Icons.person_outline,
            title: "Informations personnelles",
            onTap: () {
              // Navigator.push(...)
            },
          ),

          _settingTile(
            icon: Icons.location_on_outlined,
            title: "Adresse de livraison",
            onTap: () {
              // Navigator.push(...)
            },
          ),

          _settingTile(
            icon: Icons.notifications_none,
            title: "Notifications",
            onTap: () {
              // Navigator.push(...)
            },
          ),

          const SizedBox(height: 24),
          _sectionTitle("Sécurité"),

          _settingTile(
            icon: Icons.lock_outline,
            title: "Sécurité du compte",
            onTap: () {
             Navigator.push(context, MaterialPageRoute(builder: (context)=> SecurityPage()));
            },
          ),

          _settingTile(
            icon: Icons.language,
            title: "Langue",
            subtitle: "Français", 
            onTap: () {},
          ),

          const SizedBox(height: 24),
          _sectionTitle("Session"),

          _settingTile(
            icon: Icons.logout,
            title: "Se déconnecter",
            color: Colors.red,
            onTap: () {
              // Logout
            },
          ),
        ],
      ),
    );
  }

  /// 🧩 SECTION TITLE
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

  /// 🧩 SETTING TILE
  Widget _settingTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Color color = Colors.white,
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
        leading: Icon(icon, color: color),
        title: Text(
          title,
          style: GoogleFonts.poppins(
            color: color,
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











class SecurityPage extends StatelessWidget {
  const SecurityPage({super.key});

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
          "Sécurité du compte",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle("Connexion & protection"),

          _securityTile(
            icon: Icons.lock_outline,
            title: "Changer le mot de passe",
            onTap: () {
              // Navigator.push(ChangePasswordPage)
            },
          ),

          _securitySwitch(
            icon: Icons.pin_outlined,
            title: "Activer le code PIN",
            value: true,
            onChanged: (v) {},
          ),

          _securitySwitch(
            icon: Icons.fingerprint,
            title: "Biométrie",
            subtitle: "Empreinte / Face ID",
            value: false,
            onChanged: (v) {},
          ),

          const SizedBox(height: 24),
          _sectionTitle("Sessions"),

          _securityTile(
            icon: Icons.devices_outlined,
            title: "Appareils connectés",
            subtitle: "Gérer les sessions actives",
            onTap: () {},
          ),

          _securityTile(
            icon: Icons.logout,
            title: "Se déconnecter de tous les appareils",
            danger: true,
            onTap: () {},
          ),

          const SizedBox(height: 24),
          _sectionTitle("Zone sensible"),

          _securityTile(
            icon: Icons.delete_outline,
            title: "Supprimer mon compte",
            subtitle: "Action irréversible",
            danger: true,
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

  /// 🔹 SECURITY TILE
  Widget _securityTile({
    required IconData icon,
    required String title,
    String? subtitle,
    bool danger = false,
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
        leading: Icon(
          icon,
          color: danger ? Colors.redAccent : Colors.white,
        ),
        title: Text(
          title,
          style: GoogleFonts.poppins(
            color: danger ? Colors.redAccent : Colors.white,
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

  /// 🔹 SWITCH TILE
  Widget _securitySwitch({
    required IconData icon,
    required String title,
    String? subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(16),
      ),
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        activeColor: Colors.indigo,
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
        secondary: Icon(icon, color: Colors.white),
      ),
    );
  }
}