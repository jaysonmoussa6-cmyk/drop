
import 'package:drop/screens/connexion/role.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';






class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          const Spacer(),

          Text(
            "DROP",
            style: GoogleFonts.poppins(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            "Discover. Sell. Drop.",
            style: GoogleFonts.poppins(
              color: Colors.white54,
            ),
          ),

          const Spacer(),

          Padding(
            padding: const EdgeInsets.all(24),
            child: SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RoleSelectionPage(),
                    ),
                  );
                },
                child: const Text("Commencer",
                        style: TextStyle(
                          color: Colors.white
                        ),),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
