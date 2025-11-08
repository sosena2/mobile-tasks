import 'dart:io';

// class representing single product
class Product {
  String _name;
  String _description;
  double _price;

  Product(this._name, this._description, this._price);

  // Getters
  String get name => _name;
  String get description => _description;
  double get price => _price;

  // setter
  set name(String newName) => _name = newName;
  set description(String newDescription) => _description = newDescription;
  set price(double newPrice) => _price = newPrice;

  void display() {
    print('/n______________________');
    print('Name: $_name');
    print('Description: $_description');
    print('price: $price');
    print('_________________________');
  }
}

// manage product operations(add, view, edit, delete)
class ProductManager {
  final List<Product> _products = [];

  void addProduct(Product product) {
    _products.add(product);
    print('product addes successfully!');
  }

  void viewAllProducts() {
    if (_products.isEmpty) {
      print('No product available');
    } else {
      print('All products');
      for (int i = 0; i < _products.length; i++) {
        int count = i + 1;
        print('$count. ${_products[i].name} - \$${_products[i].price}');
      }
    }
  }

  void viewProduct(int index) {
    if (index >= 0 && index < _products.length) {
      _products[index].display();
    } else {
      print('product not found');
    }
  }

  void editProduct(
    int index,
    String newName,
    String newDescription,
    double newPrice,
  ) {
    if (index >= 0 && index < _products.length) {
      _products[index].name = newName;
      _products[index].description = newDescription;
      _products[index].price = newPrice;
      print('product updated successfully');
    } else {
      print('invalid index');
    }
  }

  void deleteProduct(int index) {
    if (index >= 0 && index < _products.length) {
      _products.removeAt(index);
      print('product deleted successfully');
    } else {
      print('invalid product index');
    }
  }
}

// main program
void main() {
  final manager = ProductManager();

  while (true) {
    print('\n========Welcome to our E-commerce Application========');
    print('1. Add product');
    print('2. View All Products');
    print('3. View Single Product');
    print('4. Edit Product');
    print('5. Delete Product');
    print('6. Exit');
    stdout.write('Choose an option: ');
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        stdout.write('Enter product name: ');
        String? name = stdin.readLineSync();

        stdout.write('Enter product description: ');
        String? description = stdin.readLineSync();

        stdout.write('Enter product price: ');
        double? price = double.tryParse(stdin.readLineSync() ?? '');

        if (name == null || description == null || price == null) {
          print('Invalid input. Please try again');
        } else {
          manager.addProduct(Product(name, description, price));
        }
        break;

      case '2':
        manager.viewAllProducts();
        break;

      case '3':
        stdout.write('Enter product index: ');
        int? index = int.tryParse(stdin.readLineSync() ?? '');
        if (index != null) {
          manager.viewProduct(index);
        }
        break;

      case '4':
        stdout.write('Enter product index to edit:');
        int? editIndex = int.tryParse(stdin.readLineSync() ?? '');
        if (editIndex != null) {
          stdout.write('Enter new product name: ');
          String? newName = stdin.readLineSync();

          stdout.write('Enter new product description: ');
          String? newDescription = stdin.readLineSync();

          stdout.write('Enter new product price: ');
          double? newPrice = double.tryParse(stdin.readLineSync() ?? '');

          if (newName == null || newDescription == null || newPrice == null) {
            print('Invalid input.');
          } else {
            manager.editProduct(editIndex, newName, newDescription, newPrice);
          }
          break;
        }

      case '5':
        stdout.write('Enter index to be deleted:');
        int? deleteIndex = int.tryParse(stdin.readLineSync() ?? '');
        if (deleteIndex == null) {
          print('Invalid index');
        } else {
          manager.deleteProduct(deleteIndex);
        }
        break;
      case '6':
        print('👋 Exiting application. Goodbye!');
        return;

      default:
        print('❌ Invalid option. Please try again.');
    }
  }
}
