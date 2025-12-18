import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  bool showPassword = false;
  bool showConfirmPassword = false;

  String nameError = "";
  String emailError = "";
  String passwordError = "";
  String confirmError = "";

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  // Kiểm tra email đơn giản
  bool isValidEmail(String email) {
    return RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(email);
  }

  void register() {
    setState(() {
      nameError = "";
      emailError = "";
      passwordError = "";
      confirmError = "";
    });

    bool hasError = false;

    if (nameController.text.isEmpty) {
      nameError = "Vui lòng nhập họ tên!";
      hasError = true;
    }

    if (emailController.text.isEmpty) {
      emailError = "Vui lòng nhập email!";
      hasError = true;
    } else if (!isValidEmail(emailController.text)) {
      emailError = "Email không hợp lệ!";
      hasError = true;
    }

    if (passwordController.text.isEmpty) {
      passwordError = "Vui lòng nhập mật khẩu!";
      hasError = true;
    }

    if (confirmController.text.isEmpty) {
      confirmError = "Vui lòng xác nhận mật khẩu!";
      hasError = true;
    } else if (confirmController.text != passwordController.text) {
      confirmError = "Mật khẩu xác nhận không trùng!";
      hasError = true;
    }

    if (hasError) {
      setState(() {});
      return;
    }

    // Nếu hợp lệ
    debugPrint("Đăng ký thành công!");
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Đăng ký thành công!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Đăng ký tài khoản"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Họ tên
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Họ tên",
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
              ),
              if (nameError.isNotEmpty)
                Text(nameError, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 20),

              // Email
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
              ),
              if (emailError.isNotEmpty)
                Text(emailError, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 20),

              // Mật khẩu
              TextField(
                controller: passwordController,
                obscureText: !showPassword,
                decoration: InputDecoration(
                  labelText: "Mật khẩu",
                  prefixIcon: const Icon(Icons.lock),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      showPassword ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() => showPassword = !showPassword);
                    },
                  ),
                ),
              ),
              if (passwordError.isNotEmpty)
                Text(passwordError, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 20),

              // Xác nhận mật khẩu
              TextField(
                controller: confirmController,
                obscureText: !showConfirmPassword,
                decoration: InputDecoration(
                  labelText: "Xác nhận mật khẩu",
                  prefixIcon: const Icon(Icons.lock_outline),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      showConfirmPassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() => showConfirmPassword = !showConfirmPassword);
                    },
                  ),
                ),
              ),
              if (confirmError.isNotEmpty)
                Text(confirmError,
                    style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 30),

              // Nút đăng ký
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: register,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white),
                  child: const Text(
                    "Đăng ký",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
