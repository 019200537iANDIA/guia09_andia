import 'package:flutter_test/flutter_test.dart';
import 'package:guia09/tax_calculator.dart';

void main() {
  group('TaxCalculator', () {
    late TaxCalculator calculator;

    setUp(() {
      calculator = TaxCalculator();
    });

    group('Cálculo de IGV individual', () {
      test('debería calcular IGV de 100.0 como 18.0', () {
        final result = calculator.calculateIGV(100.0);
        expect(result, 18.0);
      });

      test('debería calcular IGV de 250.0 como 45.0', () {
        final result = calculator.calculateIGV(250.0);
        expect(result, 45.0);
      });

      test('debería calcular IGV de 50.0 como 9.0', () {
        final result = calculator.calculateIGV(50.0);
        expect(result, 9.0);
      });

      test('debería lanzar error con precio negativo', () {
        expect(
          () => calculator.calculateIGV(-100.0),
          throwsArgumentError,
        );
      });

      test('debería retornar 0.0 cuando el precio es 0.0', () {
        final result = calculator.calculateIGV(0.0);
        expect(result, 0.0);
      });
    });

    group('Cálculo de IGV para lista', () {
      test('debería calcular IGV para lista [100.0, 250.0, 50.0]', () {
        final prices = [100.0, 250.0, 50.0];
        final result = calculator.calculateIGVForList(prices);
        expect(result, [18.0, 45.0, 9.0]);
      });

      test('debería retornar lista vacía cuando la entrada es vacía', () {
        final result = calculator.calculateIGVForList([]);
        expect(result, []);
      });

      test('debería calcular IGV total de [100.0, 250.0, 50.0] como 72.0', () {
        final prices = [100.0, 250.0, 50.0];
        final result = calculator.calculateTotalIGV(prices);
        expect(result, 72.0);
      });
    });

    group('Cálculo de precio con IGV', () {
      test('debería calcular precio con IGV de 100.0 como 118.0', () {
        final result = calculator.calculatePriceWithIGV(100.0);
        expect(result, 118.0);
      });

      test('debería calcular precios con IGV para lista [100.0, 250.0, 50.0]', () {
        final prices = [100.0, 250.0, 50.0];
        final result = calculator.calculatePricesWithIGV(prices);
        expect(result, [118.0, 295.0, 59.0]);
      });
    });
  });
}