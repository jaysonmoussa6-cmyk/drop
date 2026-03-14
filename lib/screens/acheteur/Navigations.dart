import 'package:drop/screens/acheteur/commande.dart';
import 'package:drop/screens/acheteur/marketplace.dart';
import 'package:drop/screens/acheteur/panier.dart';
import 'package:drop/screens/acheteur/profil_acheteur.dart';
import 'package:drop/screens/acheteur/recherche_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:heroicons/heroicons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:heroicons/heroicons.dart';



class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    MarketPlace(),
    SearchPage(),
    CartPages(),
    OrdersPage(),
    BuyerProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      /// BODY
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),

      /// BOTTOM NAV
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white38,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items:  [
          BottomNavigationBarItem(
            icon: HeroIcon(HeroIcons.squares2x2),
            label: "",
          ),
          BottomNavigationBarItem(
            icon:  Icon(FeatherIcons.search),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: HeroIcon( HeroIcons.shoppingBag),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: HeroIcon(HeroIcons.userCircle),
            label: "",
          ),
        ],
      ),
    );
  }
}