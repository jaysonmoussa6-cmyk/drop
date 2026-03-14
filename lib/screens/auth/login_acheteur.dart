import 'package:drop/screens/acheteur/Navigations.dart';
import 'package:drop/screens/vendeur/navigation .dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:drop/services/api_services.dart';


class LoginAcheteurPage extends StatefulWidget {
  const LoginAcheteurPage({super.key});

  @override
  State<LoginAcheteurPage> createState() => _LoginAcheteurPageState();
}

class _LoginAcheteurPageState extends State<LoginAcheteurPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;

 Future<void> handleLogin() async {
  final email = emailController.text.trim();
  final password = passwordController.text.trim();

  if (email.isEmpty || password.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Remplis tous les champs")),
    );
    return;
  }

  setState(() {
    isLoading = true;
  });

  final result = await ApiService.login(email, password);

  setState(() {
    isLoading = false;
  });

  if (result != null) {
    final token = result["access_token"];

    // 🔥 sauvegarde token
    await AuthService.saveToken(token);

    // 🔥 récupérer user
    final user = await ApiService.getMe(token);

    if (user != null && user["role"] == "buyer") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const MainScreen(),
        ),
      );
    } else {
      // 🔥 récupérer boutique
      final storeData = await ApiService.getMyStore(token);

      if (storeData != null) {
        final boutique = Boutique.fromJson(storeData);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => MainScreenWithBoutique(boutique: boutique),
          ),
        );
      }
    }
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Email ou mot de passe incorrect")),
    );
  }
}
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text("Connexion"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Bienvenue 👋",
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "Entrez votre email ou numéro pour continuer",
              style: GoogleFonts.poppins(color: Colors.grey),
            ),

            const SizedBox(height: 24),

            /// EMAIL
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: "Email ou Téléphone",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            /// PASSWORD
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Mot de passe",
                border: OutlineInputBorder(),
              ),
            ),

            const Spacer(),

            /// BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isLoading ? null : handleLogin,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Continuer"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}



