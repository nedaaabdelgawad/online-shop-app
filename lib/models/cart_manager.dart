import 'package:my_fashion_app/data/mock_data.dart';

class CartItem {
  final Product product;
  final ProductColor selectedColor;
  int quantity;

  CartItem({
    required this.product,
    required this.selectedColor,
    required this.quantity,
  });
}

List<CartItem> cartItems = [];
