abstract interface class CartRemoteDataSource {
  Future<List<Map<String, dynamic>>> fetchCart();
}
