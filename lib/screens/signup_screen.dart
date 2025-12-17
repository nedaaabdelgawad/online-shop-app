import 'package:flutter/material.dart';
import 'package:my_fashion_app/constants/colors.dart';

// تم تحويله إلى StatefulWidget لتتبع حالة رؤية كلمات المرور
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  // متغيران لتتبع حالة رؤية كلمات المرور
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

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
              // 1. العنوان والشعار
              Icon(
                Icons.person_add_alt_1_outlined,
                size: 80,
                color: kPrimaryColor,
              ),
              const SizedBox(height: 10),
              Text(
                'Create Account',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: kPrimaryColor,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Register now and start shopping!',
                style: TextStyle(
                  fontSize: 16,
                  color: kTextColor.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 40),

              // 2. حقل اسم المستخدم (User Name)
              const TextField(
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  hintText: 'User Name',
                  prefixIcon: Icon(Icons.person_outline, color: kTextColor),
                ),
              ),
              const SizedBox(height: 20),

              // 3. حقل البريد الإلكتروني (Email Field)
              const TextField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'Email Address',
                  prefixIcon: Icon(Icons.email_outlined, color: kTextColor),
                ),
              ),
              const SizedBox(height: 20),

              // 4. حقل كلمة المرور (Password Field) - تم التعديل هنا
              TextField(
                obscureText: !_isPasswordVisible,
                decoration: InputDecoration(
                  hintText: 'Password',
                  prefixIcon: const Icon(Icons.lock_outline, color: kTextColor),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                      color: kTextColor,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              // 5. حقل تأكيد كلمة المرور (Confirm Password) - تم التعديل هنا
              TextField(
                obscureText: !_isConfirmPasswordVisible,
                decoration: InputDecoration(
                  hintText: 'Confirm Password',
                  prefixIcon: const Icon(Icons.lock_reset_outlined, color: kTextColor),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                      color: kTextColor,
                    ),
                    onPressed: () {
                      setState(() {
                        _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // 6. زر إنشاء حساب (Sign Up Button)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // بعد التسجيل بنجاح، ننتقل مباشرة إلى شاشة الـHome
                    Navigator.pushReplacementNamed(context, '/home');
                  },
                  child: const Text('SIGN UP'),
                ),
              ),
              const SizedBox(height: 40),

              // 7. التحويل لصفحة تسجيل الدخول (Login Link)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already have an account? ",
                    style: TextStyle(color: kTextColor),
                  ),
                  GestureDetector(
                    onTap: () {
                      // العودة لشاشة تسجيل الدخول
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Login',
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