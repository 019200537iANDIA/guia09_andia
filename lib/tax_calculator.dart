class TaxCalculator {
  static const double IGV_RATE = 0.18; // 18%

  /// Calcula el IGV (18%) para un solo precio
  double calculateIGV(double price) {
    if (price < 0) {
      throw ArgumentError('El precio no puede ser negativo');
    }
    return price * IGV_RATE;
  }

  /// Calcula el IGV para una lista de precios
  List<double> calculateIGVForList(List<double> prices) {
    return prices.map((price) => calculateIGV(price)).toList();
  }

  /// Calcula el IGV total de una lista de precios
  double calculateTotalIGV(List<double> prices) {
    return prices.fold(0.0, (sum, price) => sum + calculateIGV(price));
  }

  /// Calcula el precio total incluyendo IGV
  double calculatePriceWithIGV(double price) {
    if (price < 0) {
      throw ArgumentError('El precio no puede ser negativo');
    }
    return price + calculateIGV(price);
  }

  /// Calcula precios totales con IGV para una lista
  List<double> calculatePricesWithIGV(List<double> prices) {
    return prices.map((price) => calculatePriceWithIGV(price)).toList();
  }
}