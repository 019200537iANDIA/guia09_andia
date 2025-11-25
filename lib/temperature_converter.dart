class TemperatureConverter {
  /// Convierte de Celsius a Fahrenheit
  /// Fórmula: F = (C × 9/5) + 32
  double celsiusToFahrenheit(double celsius) {
    return (celsius * 9 / 5) + 32;
  }

  /// Convierte de Fahrenheit a Celsius
  /// Fórmula: C = (F - 32) × 5/9
  double fahrenheitToCelsius(double fahrenheit) {
    return (fahrenheit - 32) * 5 / 9;
  }
}