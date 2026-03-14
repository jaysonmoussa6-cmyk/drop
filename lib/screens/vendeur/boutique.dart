
import 'package:drop/screens/vendeur/model_boutique.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:heroicons/heroicons.dart';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';







class BoutiquePage extends StatelessWidget {
  final   Boutique   boutique;

  const BoutiquePage({super.key, required this.boutique});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(boutique.name)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(boutique.image, height: 200, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(boutique.description),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: boutique.products.length,
              itemBuilder: (_, index) {
                final p = boutique.products[index];
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Image.network(p.image, fit: BoxFit.cover),
                      ),
                      Text(p.name),
                      Text("\$${p.price}"),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}















