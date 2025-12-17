import 'package:flutter/material.dart';

// ----------------------------------------------------
// 1. تعريف موديل (Model) المنتج
// ----------------------------------------------------

// كلاس يمثل خيار اللون للمنتج
class ProductColor {
  final String name;
  final Color color;

  ProductColor({required this.name, required this.color});
}

// كلاس يمثل المنتج الأساسي (نستخدمه في cart_manager.dart و product_detail_screen)
class Product {
  final int id;
  final String title;
  final String description;
  final String imagePath;
  final String price;
  final List<ProductColor> colors;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.price,
    required this.colors,
  });
}

// ----------------------------------------------------
// 2. قائمة المنتجات الكلية (All Products List)
// ----------------------------------------------------

// قائمة المنتجات التي سيستخدمها شريط البحث (CustomSearchDelegate)
final List<Product> allProducts = [
  Product(
    id: 1,
    title: 'Modern Leather Tote Bag',
    description: 'A stylish and spacious bag made from high-quality genuine leather, perfect for daily use and work.',
    imagePath: 'assets/images/bag1.png', // **تأكدي من وجود مجلد assets/images**
    price: r'$120.00',
    colors: [
      ProductColor(name: 'Black', color: const Color.fromARGB(255, 68, 5, 5)),
      ProductColor(name: 'Brown', color: Colors.brown),
    ],
  ),
  Product(
    id: 2,
    title: 'Sporty Crossbody Bag',
    description: 'Lightweight and durable crossbody bag, ideal for jogging and quick errands. Features a secure zipper closure.',
    imagePath: 'assets/images/bag2.png',
    price: r'$45.00',
    colors: [
      ProductColor(name: 'Blue', color: const Color.fromARGB(255, 7, 33, 59)),
    ],
  ),
  Product(
    id: 3,
    title: 'Elegant Evening Clutch',
    description: 'A small, sophisticated clutch with a metallic chain, perfect for special occasions and parties.',
    imagePath: 'assets/images/bag3.png',
    price: r'$85.00',
    colors: [
      ProductColor(name: 'Brown', color: const Color.fromARGB(255, 204, 154, 136)),
    ],
  ),
  Product(
    id: 4,
    title: 'Daily Chic Backpack',
    description: 'A comfortable and stylish women’s backpack suitable for daily activities, combining elegance and functionality.',
    imagePath: 'assets/images/bag4.png',
    price: r'$60.00',

    colors: [
      ProductColor(name: 'Brown', color: Colors.brown),
    ],
  ),
  Product(
    id: 5,
    title: 'Classic Leather Backpack',
    description: 'A stylish leather backpack perfect for work, university, or daily use. Durable design with spacious interior.',
    imagePath: 'assets/images/bag5.png',
    price: r'$85.00',

    colors: [
      ProductColor(name: 'Brown', color: const Color.fromARGB(255, 233, 223, 220)),
    ],
  ),
  Product(
    id: 6,
    title: 'Minimalist Daily Backpack',
    description: 'Simple and elegant backpack suitable for everyday use. Fits laptops, notebooks, and personal items.',
    imagePath: 'assets/images/bag6.png',
    price: r'$55.00',

    colors: [
      ProductColor(name: 'Brown', color: const Color.fromARGB(167, 153, 47, 39)),
    ],
  ),
  Product(
    id: 7,
    title: 'Soft Pink Casual Bag',
    description: 'A trendy casual backpack with a soft texture and modern design. Ideal for shopping, work, or casual walks.',
    imagePath: 'assets/images/bag7.png',
    price: r'$58.00',

    colors: [
            ProductColor(name: 'Brown', color: const Color.fromARGB(255, 173, 56, 95)),
    ],
  ),
  Product(
    id: 8,
    title: 'Stylish Everyday Backpack',
    description: 'A fashionable women’s backpack with a clean design. Perfect for daily use while keeping your essentials organized.',
    imagePath: 'assets/images/bag8.png',
    price: r'$62.00',

    colors: [
            ProductColor(name: 'Brown', color: const Color.fromARGB(255, 32, 91, 34)),
    ],
  ),
  Product(
    id: 9,
    title: 'Simple Chic Backpack',
    description: 'A modern and elegant women’s backpack designed for everyday comfort, perfect for carrying daily essentials in style.',
    imagePath: 'assets/images/bag9.png',
    price: r'$59.00',

    colors: [
            ProductColor(name: 'Brown', color: const Color.fromARGB(255, 78, 55, 46)),
    ],
  ),
];

// ----------------------------------------------------
// 3. قائمة المنتجات الأكثر مبيعاً (للعرض في الـDashboard)
// ----------------------------------------------------

// يمكنك تقسيم المنتجات لعرضها في شاشة الـDashboard
final List<Product> popularProducts = [
  allProducts[0], // Modern Leather Tote Bag
  allProducts[2], // Elegant Evening Clutch
  allProducts[3], // Casual Backpack
];

// ----------------------------------------------------
// 4. دالة لجلب منتج معين (تستخدم في Detail Screen)
// ----------------------------------------------------

// دالة لجلب تفاصيل منتج بناءً على الـID (إذا كنتِ تستخدمينها)
Product? getProductById(int id) {
  try {
    return allProducts.firstWhere((product) => product.id == id);
  } catch (e) {
    return null;
  }
}