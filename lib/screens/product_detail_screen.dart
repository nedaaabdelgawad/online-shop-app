import 'package:flutter/material.dart';
import 'package:my_fashion_app/constants/colors.dart';
import 'package:my_fashion_app/data/mock_data.dart';
import 'package:my_fashion_app/models/cart_manager.dart';
import 'package:my_fashion_app/models/favorite_manager.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late Product product;
  late ProductColor _selectedColor;
  int _quantity = 1;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    product = ModalRoute.of(context)!.settings.arguments as Product;
    _selectedColor = product.colors.first;
  }

  bool get isFavorite => favoriteItems.any((p) => p.id == product.id);

  void _toggleFavorite() {
    setState(() {
      if (isFavorite) {
        favoriteItems.removeWhere((p) => p.id == product.id);
      } else {
        favoriteItems.add(product);
      }
    });
  }

  void _addToCart() {
    final index = cartItems.indexWhere((i) => i.product.id == product.id);
    if (index != -1) {
      cartItems[index].quantity += _quantity;
    } else {
      cartItems.add(CartItem(
        product: product,
        selectedColor: _selectedColor,
        quantity: _quantity,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              _selectedColor.color.withOpacity(0.8),
              _selectedColor.color.withOpacity(0.4),
              Colors.white,
            ],
          ),
        ),
        child: Column(
          children: [
            // 🔙 Back + ❤️ Favorite
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.white24,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite ? Colors.red : Colors.grey,
                        ),
                        onPressed: _toggleFavorite,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 👜 Product Image
            Expanded(
              flex: 3,
              child: Hero(
                tag: product.id,
                child: Image.asset(product.imagePath, fit: BoxFit.contain),
              ),
            ),

            // 📄 Details Card
            Expanded(
              flex: 4,
              child: Container(
                padding: const EdgeInsets.fromLTRB(25, 35, 25, 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            product.title,
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                        ),
                        Text(
                          product.price,
                          style: const TextStyle(fontSize: 20, color: kPrimaryColor, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Text(
                      product.description,
                      style: TextStyle(color: Colors.grey[600], height: 1.5, fontSize: 15),
                    ),
                    const Spacer(),
                    
                    // ➕➖ Quantity Controller
                    Row(
                      children: [
                        const Text("Quantity", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const Spacer(),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove),
                                onPressed: () => setState(() { if (_quantity > 1) _quantity--; }),
                              ),
                              Text('$_quantity', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: () => setState(() => _quantity++),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // 🛒 Buttons
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey[300]!),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.shopping_cart_outlined, size: 28),
                            onPressed: () {
                              _addToCart();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Added to cart'), duration: Duration(seconds: 1)),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom( // التعديل هنا: استخدام styleFrom بدلاً من styleInner
                              backgroundColor: kPrimaryColor, // تأكد أن هذا الثابت معرف عندك
                              foregroundColor: Colors.white,
                              minimumSize: const Size(double.infinity, 60),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              elevation: 0, // يجعل التصميم "مودرن" وأكثر تسطحاً
                            ),
                            onPressed: () {
                              _addToCart();
                              Navigator.pushNamed(context, '/checkout');
                            },
                            child: const Text(
                              'BUY NOW',
                              style: TextStyle(
                                fontSize: 16, 
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2, // إضافة مسافة بسيطة بين الحروف للفخامة
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}