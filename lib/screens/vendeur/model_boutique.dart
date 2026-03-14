



import 'package:drop/screens/acheteur/produits.dart';

class Boutique {
  final String name;
  final String description;
  final String image;
  final List<Product> products;

  Boutique({
    required this.name,
    required this.description,
    required this.image,
    List<Product>? products,
  }) : products = products ?? [];
}