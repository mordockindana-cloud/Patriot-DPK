library;

int gcd(int a, int b) {
  var x = a.abs();
  var y = b.abs();
  while (y != 0) {
    final t = y;
    y = x % y;
    x = t;
  }
  return x;
}

bool isPrime(int value) {
  if (value < 2) return false;
  for (var i = 2; i * i <= value; i++) {
    if (value % i == 0) return false;
  }
  return true;
}

List<int> fib(int count) {
  final result = <int>[];
  var a = 0;
  var b = 1;
  for (var i = 0; i < count; i++) {
    result.add(a);
    final next = a + b;
    a = b;
    b = next;
  }
  return result;
}
