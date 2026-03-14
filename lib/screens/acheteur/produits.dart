
class Product {
  final String name;
  final String image;
  final String price;

  Product({
    required this.name,
    required this.image,
    required this.price,
  });
}




final List<Product> products = [
  Product(
    name: "Nike Air Max",
    image: "https://images.unsplash.com/photo-1519744792095-2f2205e87b6f",
    price: "\$140.00",
  ),
  Product(
    name: "Adidas Run",
    image: "https://images.unsplash.com/photo-1528701800489-20be1c1cda01",
    price: "\$120.00",
  ),
];