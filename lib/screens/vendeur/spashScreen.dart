import 'package:drop/screens/vendeur/model_boutique.dart';
import 'package:flutter/material.dart';
import 'package:drop/services/auth_service.dart';
import 'package:drop/screens/acheteur/Navigations.dart';
import 'package:drop/screens/vendeur/navigation .dart';
import 'package:drop/services/api_services.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    checkUser();
  }

  Future<void> checkUser() async {
    final token = await AuthService.getToken();

    if (token == null) {
      /// ❌ pas connecté
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainScreen()),
      );
      return;
    }

    /// ✅ connecté → récupérer user + boutique
    final userData = await ApiService.getMe(); // on va créer ça

    if (userData == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainScreen()),
      );
      return;
    }

    final role = userData["role"];

    if (role == "buyer") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainScreen()),
      );
    } else {
      /// 🔥 récupérer boutique vendeur
      final boutique = await ApiService.getMyStore();

      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(
      //     builder: (_) => MainScreenWithBoutique(boutique: Boutique),
      //   ),
      // );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}