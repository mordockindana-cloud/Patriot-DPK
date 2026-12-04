class Product {
  const Product({required this.id, required this.title, required this.price});

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: (json['id'] as num).toInt(),
        title: json['title'] as String,
        price: (json['price'] as num).toDouble(),
      );

  final int id;
  final String title;
  final double price;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'price': price,
      };
}
