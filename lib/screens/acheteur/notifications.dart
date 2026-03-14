import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationsPage extends StatelessWidget {
  NotificationsPage({super.key});

  final List<AppNotification> notifications = [
    AppNotification(
      title: "Commande confirmée",
      message: "Votre commande #12345 a été confirmée",
      time: "Il y a 2 min",
      icon: Icons.check_circle,
      isRead: false,
    ),
    AppNotification(
      title: "Paiement réussi",
      message: "Paiement de 45 000 FC effectué avec succès",
      time: "Il y a 10 min",
      icon: Icons.credit_card,
      isRead: true,
    ),
    AppNotification(
      title: "Commande expédiée",
      message: "Votre colis est en route",
      time: "Hier",
      icon: Icons.local_shipping,
      isRead: true,
    ),
    AppNotification(
      title: "Nouvelle boutique",
      message: "Une boutique que vous suivez a ajouté un produit",
      time: "Il y a 2 jours",
      icon: Icons.store,
      isRead: true,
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
          "Notifications",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontSize: 14),
        ),
      ),

      /// BODY
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final notif = notifications[index];

          return Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: notif.isRead
                  ? Colors.grey.shade900
                  : Colors.indigo.withOpacity(0.15),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                    notif.icon,
                    color: Colors.white,
                    size: 22,
                  ),
                ),

                const SizedBox(width: 14),

                /// CONTENT
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        notif.title,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        notif.message,
                        style: GoogleFonts.poppins(
                          color: Colors.white70,
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        notif.time,
                        style: GoogleFonts.poppins(
                          color: Colors.white38,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),

                /// UNREAD DOT
                if (!notif.isRead)
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.indigo,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// 🔔 MODEL
class AppNotification {
  final String title;
  final String message;
  final String time;
  final IconData icon;
  final bool isRead;

  AppNotification({
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
    required this.isRead,
  });
}
