import 'product.dart';

class Inventory {
  List<Product> products = [];
  int nextId = 1;

  void addProduct(String name, double price, int quantity) {
    products.add(
      Product(
        id: nextId++,
        name: name,
        price: price,
        quantity: quantity,
      ),
    );
    print("\nProduct added successfully!");
  }

  void viewProducts() {
    if (products.isEmpty) {
      print("\nNo products in inventory.");
      return;
    }

    print("\n================== Inventory System ==================");

    // Header
    print(
      "ID".padRight(5) +
      "Product Name".padRight(25) +
      "Price".padRight(15) +
      "Quantity"
    );

    print("----------------------------------------------------------");

    // Rows
    for (var p in products) {
      print(
        p.id.toString().padRight(5) +
        p.name.padRight(25) +
        p.price.toStringAsFixed(2).padRight(15) +
        p.quantity.toString().padRight(10)
      );
    }
  }

  void sellProduct(int id, int qty) {
    // Safe way to find a product in null-safe Dart
    var item = products.where((p) => p.id == id).toList();
    if (item.isEmpty) {
      print("Product not found.");
      return;
    }

    var product = item.first;

    if (qty > product.quantity) {
      print("Insufficient stock. Available: ${product.quantity}");
      return;
    }

    product.quantity -= qty;
    print("Product sold successfully!");

    if (product.quantity == 0) {
      print("${product.name} is now out of stock.");
      products.remove(product);
    }
  }
}
