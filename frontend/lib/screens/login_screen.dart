import 'package:flutter/material.dart';
import 'package:frontend/services/login_services.dart';
import 'register_screen.dart';
import 'package:frontend/screens/user/user_home_screen.dart';
import 'package:frontend/models/user_model.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  LoginPage createState() => LoginPage();
}

class LoginPage extends State<LoginScreen> {
  final TextEditingController _accountController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final loginService = LoginService();
  @override
  void dispose() {
    _accountController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() async {
    final account = _accountController.text.trim();
    final password = _passwordController.text;

    final (success, response) = await loginService.login(account, password);

    if (!mounted) return;

    if (success && response != null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('đăng nhập thành công')),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => UserHomeScreen(),
        )
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('đăng nhập thất bại')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Center(
        child: Container(
          width: screenWidth * 0.7,  // 80% chiều rộng màn hình
          height: screenHeight * 0.5, // 50% chiều cao màn hình
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                color: Colors.blue, // màu viền
                width: 2,           // độ dày viền
              ),
              borderRadius: BorderRadius.circular(12), // bo góc
            ),
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Login Page', style: TextStyle(fontSize: 24)),
              const SizedBox(height: 20),
              TextField(
                controller: _accountController,
                decoration: const InputDecoration(labelText: 'Nhập số điện thoại hoặc email'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Mật khẩu'),
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () {
                    // Xử lý quên mật khẩu ở đây
                    Navigator.push(context,  MaterialPageRoute(
                      builder: (context) => RegisterScreen(),
                    ));
                  },
                  child: const Text(
                    'Quên mật khẩu?',
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () {
                    // Xử lý đăng ký ở đây
                    Navigator.push(context,  MaterialPageRoute(
                      builder: (context) => RegisterScreen(),
                    ));
                  },
                  child: const Text(
                    'Đăng ký tài khoản',
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _login,
                child: const Text('Đăng nhập'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}