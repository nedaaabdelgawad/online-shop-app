import 'package:flutter/material.dart';
import 'package:my_fashion_app/constants/colors.dart'; // استيراد الألوان

class ProductCard extends StatelessWidget {
  final String title;
  final String price;
  final String imagePath;
  final Color accentColor; // لتحديد لون الحافة (أزرق أو برتقالي)

  const ProductCard({
    required this.title,
    required this.price,
    required this.imagePath,
    required this.accentColor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      height: 120, // ارتفاع الكارت
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, 5),
            blurRadius: 10,
          ),
        ],
        // الشريط الملون على الجانب الأيمن
        border: Border(
          right: BorderSide(
            color: accentColor,
            width: 8, // عرض الشريط
          ),
        ),
      ),
      child: Row(
        children: [
          // القسم الأول: تفاصيل المنتج
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: kTextColor,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: kPrimaryColor, // لون الشريط السعري
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      price,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // القسم الثاني: صورة المنتج
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(15),
              bottomRight: Radius.circular(15),
            ),
            child: Image.asset(
              imagePath, // ستحتاج لإضافة الصور في مجلد assets لاحقاً
              width: 120,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}