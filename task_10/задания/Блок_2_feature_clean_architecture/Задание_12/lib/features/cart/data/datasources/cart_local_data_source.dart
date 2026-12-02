abstract interface class CartLocalDataSource {
  Future<List<Map<String, dynamic>>> readCart();
  Future<void> saveCart(List<Map<String, dynamic>> items);
}
