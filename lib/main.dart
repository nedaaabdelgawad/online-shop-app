import 'package:flutter/material.dart';
import 'package:my_fashion_app/constants/colors.dart'; // استيراد ملف الألوان
import 'package:my_fashion_app/screens/login_screen.dart'; // سننشئ هذه لاحقاً
import 'package:my_fashion_app/screens/signup_screen.dart'; // سننشئ هذه لاحقاً
import 'package:my_fashion_app/screens/home_screen.dart'; // تم تصميمها
import 'package:my_fashion_app/screens/favorite_screen.dart';
import 'package:my_fashion_app/screens/cart_screen.dart';
import 'package:my_fashion_app/screens/product_detail_screen.dart';
import 'package:my_fashion_app/screens/checkout_screen.dart';
import 'package:my_fashion_app/screens/order_success_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Fashion App',
      debugShowCheckedModeBanner: false, // لإزالة شريط Debug
      theme: ThemeData(
        // تعريف نظام الألوان (Color Scheme) بناءً على ملف الثوابت
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: kPrimaryColor, // أخضر داكن (#1A3C40)
          secondary: kSecondaryColor, // الذهبي (#F9AA33)
        ),
        
        // لون الخلفية الأساسي لمعظم الشاشات (Scaffold Background)
        scaffoldBackgroundColor: kBackgroundColor, // خلفية فاتحة جداً (#F8F8F8)
        
        // شكل الخطوط
        fontFamily: 'Montserrat', // يمكن استخدام خط Google Fonts أو الخط الافتراضي

        // شكل الأزرار المرتفعة (Elevated Buttons)
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kPrimaryColor, 
            foregroundColor: Colors.white, 
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10), 
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          ),
        ),
        
        // شكل حقول الإدخال (Text Fields)
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: Colors.transparent), // Border شفاف عادةً
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: kBlueAccent, width: 1.5), // التركيز باللون الأزرق
          ),
        ),
      ),
      
      // تعريف مسارات الصفحات (Routing)
      initialRoute: '/login', // نبدأ بصفحة تسجيل الدخول
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/home': (context) => const HomeScreen(),
        '/detail': (context) => const ProductDetailScreen(), // الشاشة الجديدة
        '/cart': (context) => const CartScreen(), // الشاشة الجديدة
        '/favorite': (context) => const FavoriteScreen(),
        '/checkout': (context) => const CheckoutScreen(),
        '/success': (context) => const OrderSuccessScreen(),

      },
    );
  }
}
