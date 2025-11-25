import 'package:flutter_test/flutter_test.dart';
import 'package:guia09/temperature_converter.dart';

void main() {
  group('TemperatureConverter', () {
    late TemperatureConverter converter;

    setUp(() {
      converter = TemperatureConverter();
    });

    group('Celsius to Fahrenheit', () {
      test('debería convertir 0°C a 32°F', () {
        final result = converter.celsiusToFahrenheit(0);
        expect(result, 32.0);
      });

      test('debería convertir 100°C a 212°F', () {
        final result = converter.celsiusToFahrenheit(100);
        expect(result, 212.0);
      });

      test('debería convertir 25°C a 77°F', () {
        final result = converter.celsiusToFahrenheit(25);
        expect(result, 77.0);
      });

      test('debería convertir -40°C a -40°F', () {
        final result = converter.celsiusToFahrenheit(-40);
        expect(result, -40.0);
      });
    });

    group('Fahrenheit to Celsius', () {
      test('debería convertir 32°F a 0°C', () {
        final result = converter.fahrenheitToCelsius(32);
        expect(result, 0.0);
      });

      test('debería convertir 212°F a 100°C', () {
        final result = converter.fahrenheitToCelsius(212);
        expect(result, 100.0);
      });

      test('debería convertir 77°F a 25°C', () {
        final result = converter.fahrenheitToCelsius(77);
        expect(result, 25.0);
      });

      test('debería convertir -40°F a -40°C', () {
        final result = converter.fahrenheitToCelsius(-40);
        expect(result, -40.0);
      });
    });
  });
}