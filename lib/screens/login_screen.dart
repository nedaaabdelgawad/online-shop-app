import 'package:flutter/material.dart';
import 'package:my_fashion_app/constants/colors.dart';

// تم تحويله إلى StatefulWidget لتتبع حالة رؤية كلمة المرور
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // متغير لتتبع حالة رؤية كلمة المرور (افتراضياً: إخفاء)
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // 1. الشعار (Logo Placeholder)
              Icon(
                Icons.shopping_bag_outlined,
                size: 80,
                color: kPrimaryColor,
              ),
              const SizedBox(height: 10),
              Text(
                'Welcome Back',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: kPrimaryColor,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Sign in to continue to your account',
                style: TextStyle(
                  fontSize: 16,
                  color: kTextColor.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 40),

              // 2. حقل البريد الإلكتروني (Email Field)
              const TextField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'Email Address',
                  prefixIcon: Icon(Icons.email_outlined, color: kTextColor),
                ),
              ),
              const SizedBox(height: 20),

              // 3. حقل كلمة المرور (Password Field) - تم التعديل هنا
              TextField(
                // استخدام المتغير الجديد لتحديد ما إذا كانت كلمة المرور مخفية
                obscureText: !_isPasswordVisible, 
                decoration: InputDecoration(
                  hintText: 'Password',
                  prefixIcon: const Icon(Icons.lock_outline, color: kTextColor),
                  // إضافة زر التبديل (Toggle Button)
                  suffixIcon: IconButton(
                    icon: Icon(
                      // تبديل الأيقونة
                      _isPasswordVisible ? Icons.visibility : Icons.visibility_off, 
                      color: kTextColor,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible; // عكس الحالة عند الضغط
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // 4. نسيان كلمة المرور (Forgot Password)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Forgot Password?',
                    style: TextStyle(color: kSecondaryColor, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // 5. زر تسجيل الدخول (Login Button)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // الانتقال إلى شاشة الـHome عند الضغط
                    Navigator.pushReplacementNamed(context, '/home');
                  },
                  child: const Text('LOGIN'),
                ),
              ),
              const SizedBox(height: 40),

              // 6. التحويل لصفحة إنشاء حساب (Sign Up Link)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(color: kTextColor),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/signup');
                    },
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                        color: kSecondaryColor,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}