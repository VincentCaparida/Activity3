import 'dart:io';
import 'inventory.dart';

void main() {
  Inventory inv = Inventory();

  while (true) {
    print("\n========== Inventory System ==========");
    print("1. Add Product");
    print("2. View Products");
    print("3. Sell Product");
    print("4. Exit");

    stdout.write("Enter choice: ");
    int choice = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

    switch (choice) {
      case 1:
        stdout.write("Enter product name: ");
        String name = stdin.readLineSync() ?? "";

        stdout.write("Enter price: ");
        double price = double.tryParse(stdin.readLineSync() ?? "") ?? 0;

        stdout.write("Enter quantity: ");
        int qty = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

        inv.addProduct(name, price, qty);
        break;

      case 2:
        inv.viewProducts();
        break;

      case 3:
        stdout.write("Enter product ID: ");
        int id = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

        stdout.write("Enter quantity: ");
        int qty = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

        inv.sellProduct(id, qty);
        break;

      case 4:
        print("Program ended.");
        return;

      default:
        print("Invalid choice.");
    }
  }
}
