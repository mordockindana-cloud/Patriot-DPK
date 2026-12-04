import 'package:dependency_demo_app/models/product.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Product сериализуется в snake_case и восстанавливается', () {
    final product = Product(
      id: 7,
      title: 'Tea',
      price: 2.5,
      createdAt: DateTime.utc(2026, 2, 3),
    );

    final json = product.toJson();

    expect(json['created_at'], isNotNull);
    expect(json.containsKey('createdAt'), isFalse);

    final restored = Product.fromJson(json);
    expect(restored.id, product.id);
    expect(restored.title, product.title);
    expect(restored.createdAt, product.createdAt);
  });
}
