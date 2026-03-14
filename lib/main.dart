import 'package:drop/screens/vendeur/dasboard.dart';
import 'package:drop/screens/vendeur/navigation%20.dart';
import 'package:drop/screens/vendeur/spashScreen.dart';
import 'package:flutter/material.dart';
import 'package:drop/services/auth_service.dart';
import 'package:drop/screens/acheteur/Navigations.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final isLogged = await AuthService.isLoggedIn();

  runApp(MyApp(isLogged: isLogged));
}

class MyApp extends StatelessWidget {
  final bool isLogged;

  const MyApp({super.key, required this.isLogged});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Drop',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),

      /// 🔥 ici on décide où envoyer l’utilisateur
      home: isLogged ? const MainScreen() : const SplashScreen(),
    );
  }
}