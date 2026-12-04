import 'package:codegen_stack/app_router.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('роутер содержит два маршрута', () {
    expect(AppRouter().routes.length, 2);
  });
}
