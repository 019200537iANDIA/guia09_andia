import 'package:flutter_test/flutter_test.dart';
import 'package:guia09/cart.dart';

void main() {
  group('Cart', () {
    late Cart cart;

    setUp(() {
      cart = Cart();
    });

    group('Añadir productos', () {
      test('debería añadir un producto correctamente', () {
        cart.addProduct('Manzana');
        expect(cart.getItemCount(), 1);
        expect(cart.contains('Manzana'), true);
      });

      test('debería añadir múltiples productos', () {
        cart.addProduct('Manzana');
        cart.addProduct('Banana');
        cart.addProduct('Naranja');
        
        expect(cart.getItemCount(), 3);
        expect(cart.contains('Manzana'), true);
        expect(cart.contains('Banana'), true);
        expect(cart.contains('Naranja'), true);
      });

      test('debería permitir productos duplicados', () {
        cart.addProduct('Manzana');
        cart.addProduct('Manzana');
        
        expect(cart.getItemCount(), 2);
      });

      test('debería lanzar error al añadir producto vacío', () {
        expect(
          () => cart.addProduct(''),
          throwsArgumentError,
        );
      });
    });

    group('Eliminar productos', () {
      test('debería eliminar un producto existente', () {
        cart.addProduct('Manzana');
        cart.addProduct('Banana');
        
        final removed = cart.removeProduct('Manzana');
        
        expect(removed, true);
        expect(cart.getItemCount(), 1);
        expect(cart.contains('Manzana'), false);
        expect(cart.contains('Banana'), true);
      });

      test('debería retornar false al eliminar producto inexistente', () {
        cart.addProduct('Manzana');
        
        final removed = cart.removeProduct('Banana');
        
        expect(removed, false);
        expect(cart.getItemCount(), 1);
      });

      test('debería eliminar solo una instancia de producto duplicado', () {
        cart.addProduct('Manzana');
        cart.addProduct('Manzana');
        
        cart.removeProduct('Manzana');
        
        expect(cart.getItemCount(), 1);
        expect(cart.contains('Manzana'), true);
      });
    });

    group('Conteo de productos', () {
      test('debería iniciar con conteo 0', () {
        expect(cart.getItemCount(), 0);
        expect(cart.isEmpty(), true);
      });

      test('debería actualizar conteo al añadir productos', () {
        expect(cart.getItemCount(), 0);
        
        cart.addProduct('Producto 1');
        expect(cart.getItemCount(), 1);
        
        cart.addProduct('Producto 2');
        expect(cart.getItemCount(), 2);
        
        cart.addProduct('Producto 3');
        expect(cart.getItemCount(), 3);
      });

      test('debería actualizar conteo al eliminar productos', () {
        cart.addProduct('Producto 1');
        cart.addProduct('Producto 2');
        cart.addProduct('Producto 3');
        
        expect(cart.getItemCount(), 3);
        
        cart.removeProduct('Producto 2');
        expect(cart.getItemCount(), 2);
        
        cart.removeProduct('Producto 1');
        expect(cart.getItemCount(), 1);
      });
    });

    group('Operaciones adicionales', () {
      test('debería limpiar el carrito correctamente', () {
        cart.addProduct('Manzana');
        cart.addProduct('Banana');
        cart.addProduct('Naranja');
        
        cart.clear();
        
        expect(cart.getItemCount(), 0);
        expect(cart.isEmpty(), true);
      });

      test('debería obtener lista de productos correctamente', () {
        cart.addProduct('Manzana');
        cart.addProduct('Banana');
        
        final products = cart.getProducts();
        
        expect(products, ['Manzana', 'Banana']);
        expect(products.length, 2);
      });
    });

    group('Escenarios complejos', () {
      test('debería manejar añadir, eliminar y verificar conteo correctamente', () {
        // Añadir productos
        cart.addProduct('Laptop');
        cart.addProduct('Mouse');
        cart.addProduct('Teclado');
        expect(cart.getItemCount(), 3);
        
        // Eliminar uno
        cart.removeProduct('Mouse');
        expect(cart.getItemCount(), 2);
        expect(cart.contains('Mouse'), false);
        
        // Añadir más
        cart.addProduct('Monitor');
        expect(cart.getItemCount(), 3);
        
        // Verificar contenido
        expect(cart.contains('Laptop'), true);
        expect(cart.contains('Teclado'), true);
        expect(cart.contains('Monitor'), true);
      });
    });
  });
}