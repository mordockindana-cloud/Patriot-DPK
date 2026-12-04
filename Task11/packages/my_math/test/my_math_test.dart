import 'package:my_math/my_math.dart';
import 'package:test/test.dart';

void main() {
  test('gcd', () => expect(gcd(48, 18), 6));
  test('isPrime', () => expect(isPrime(97), isTrue));
  test('fib', () => expect(fib(6), [0, 1, 1, 2, 3, 5]));
}
