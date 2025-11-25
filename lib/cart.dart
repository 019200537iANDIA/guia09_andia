class Cart {
  final List<String> _products = [];

  /// Añade un producto al carrito
  void addProduct(String product) {
    if (product.isEmpty) {
      throw ArgumentError('El nombre del producto no puede estar vacío');
    }
    _products.add(product);
  }

  /// Elimina un producto del carrito
  /// Retorna true si se eliminó, false si no existía
  bool removeProduct(String product) {
    return _products.remove(product);
  }

  /// Obtiene el conteo total de productos
  int getItemCount() {
    return _products.length;
  }

  /// Obtiene todos los productos
  List<String> getProducts() {
    return List.unmodifiable(_products);
  }

  /// Limpia el carrito
  void clear() {
    _products.clear();
  }

  /// Verifica si el carrito contiene un producto
  bool contains(String product) {
    return _products.contains(product);
  }

  /// Verifica si el carrito está vacío
  bool isEmpty() {
    return _products.isEmpty;
  }
}