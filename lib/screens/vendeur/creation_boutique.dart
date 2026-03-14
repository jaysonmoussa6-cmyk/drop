import 'package:drop/screens/vendeur/model_boutique.dart';
import 'package:drop/screens/vendeur/navigation%20.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';



class CreateBoutiquePage extends StatefulWidget {
  const CreateBoutiquePage({super.key});

  @override
  State<CreateBoutiquePage> createState() => _CreateBoutiquePageState();
}

class _CreateBoutiquePageState extends State<CreateBoutiquePage> {
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final imageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Créer votre boutique",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Lancez votre business 🚀",
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              "Ces informations seront visibles par vos clients",
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 24),

            /// NOM BOUTIQUE
            _input(
              controller: nameController,
              label: "Nom de la boutique",
              hint: "Ex: La bonne Cam",
            ),

            const SizedBox(height: 16),

            /// DESCRIPTION
            _input(
              controller: descriptionController,
              label: "Description",
              hint: "Parlez de votre boutique",
              maxLines: 4,
            ),

            const SizedBox(height: 16),

            /// IMAGE
            _input(
              controller: imageController,
              label: "Image de couverture (URL)",
              hint: "https://images.unsplash.com/...",
            ),

            const SizedBox(height: 32),

            /// CTA
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                ),
                onPressed: () {
                  if (nameController.text.isEmpty ||
                      descriptionController.text.isEmpty ||
                      imageController.text.isEmpty) {
                    return;
                  }

                  final boutique = Boutique(
                    name: nameController.text,
                    description: descriptionController.text,
                    image: imageController.text,
                  );

                             Navigator.pushReplacement(
  context,
  MaterialPageRoute(
    builder: (_) => MainScreenWithBoutique(boutique: boutique),
  ),
);
                },
                child: Text(
                  "Créer la boutique",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// INPUT WIDGET
  Widget _input({
    required TextEditingController controller,
    required String label,
    required String hint,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ],
    );
  }
}