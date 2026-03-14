import 'package:drop/screens/vendeur/boutique.dart';
import 'package:drop/screens/vendeur/commande.dart';
import 'package:drop/screens/vendeur/dasboard.dart';
import 'package:drop/screens/vendeur/model_boutique.dart';
import 'package:drop/screens/vendeur/produits.dart';
import 'package:drop/screens/vendeur/profil_vendeur.dart';
import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';




class MainScreenWithBoutique extends StatefulWidget {
  final Boutique boutique;

  const MainScreenWithBoutique({
    super.key,
    required this.boutique,
  });

  @override
  State<MainScreenWithBoutique> createState() =>
      _MainScreenWithBoutiqueState();
}

class _MainScreenWithBoutiqueState extends State<MainScreenWithBoutique> {
  int currentIndex = 0;

  // void addProduct(Product product) {
  //   setState(() {
  //     widget.boutique.products.add(product);
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    final pages = [
      Dashboard(boutique: widget.boutique),

      /// 👇 PRODUITS CONNECTÉS À LA BOUTIQUE
      SellerProducts(
        // Products: widget.boutique.products,
        // onAddProduct: AddProductPage(),
      ),

      const Commande_Vendeurs(),
      BoutiquePage(boutique: widget.boutique),
      const ProfileVendeur(),
      
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        currentIndex: currentIndex,
        selectedItemColor: Colors.grey,
        unselectedItemColor: Colors.grey.shade500,
        onTap: (i) => setState(() => currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: "Dashboard"),
          BottomNavigationBarItem(icon: Icon(Icons.inventory), label: "Produits"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Commandes"),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: "Boutique"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }
}


