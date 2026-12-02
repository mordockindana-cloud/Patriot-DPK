double calculateCartTotal(List<double> prices) {
  return prices.fold(0, (total, price) => total + price);
}
