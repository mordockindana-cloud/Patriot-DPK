import 'package:json_annotation/json_annotation.dart';

part 'product.g.dart';

@JsonSerializable()
class Product {
  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.createdAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) => _$ProductFromJson(json);

  final int id;
  final String title;
  final double price;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => _$ProductToJson(this);
}
