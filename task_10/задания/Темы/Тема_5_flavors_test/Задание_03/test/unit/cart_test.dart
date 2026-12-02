import 'package:flutter_test/flutter_test.dart';

import '../../lib/cart.dart';

void main() {
  test('суммирует стоимость корзины', () {
    expect(calculateCartTotal([10, 20, 30]), 60);
  });
}
