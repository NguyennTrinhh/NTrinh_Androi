import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'profile_emilys.dart';

class LoginApiScreen extends StatefulWidget {
  final Function(String) onLoginSuccess;

  const LoginApiScreen({super.key, required this.onLoginSuccess});

  @override
  _LoginApiScreenState createState() => _LoginApiScreenState();
}

class _LoginApiScreenState extends State<LoginApiScreen> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  bool isLoading = false;

  Future<void> login() async {
    // Validate input
    if (_userController.text.isEmpty || _passController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vui lòng nhập đầy đủ tài khoản và mật khẩu")),
      );
      return;
    }

    setState(() => isLoading = true);

    final dio = Dio();

    try {
      final response = await dio.post(
        "https://dummyjson.com/auth/login",
        data: {
          "username": _userController.text.trim(),
          "password": _passController.text.trim(),
          "expiresInMins": 30
        },
        options: Options(
          headers: {"Content-Type": "application/json"},
        ),
      );

      final data = response.data;
      final String token = data["accessToken"];

      debugPrint("Login token: $token");

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Đăng nhập thành công!")),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProfileEmilys(userData: data),
        ),
      );
    } on DioException catch (e) {
      // ❗ BẮT LỖI API
      String message = "Đăng nhập thất bại";

      if (e.response?.statusCode == 401 || e.response?.statusCode == 400 ) {
        message = "Sai tên đăng nhập hoặc mật khẩu";
      } else if (e.type == DioExceptionType.connectionTimeout) {
        message = "Kết nối mạng quá chậm";
      } else if (e.type == DioExceptionType.connectionError) {
        message = "Không có kết nối Internet";
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Có lỗi không xác định xảy ra")),
      );
    } finally {
      // ✅ LUÔN luôn chạy → KHÔNG BAO GIỜ ĐƠ
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Đăng Nhập"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade50, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: SingleChildScrollView(
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.account_circle,
                        size: 80,
                        color: Colors.blueAccent,
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "Chào mừng trở lại!",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Đăng nhập để tiếp tục",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 32),
                      TextField(
                        controller: _userController,
                        decoration: InputDecoration(
                          labelText: "Tên đăng nhập",
                          prefixIcon: const Icon(Icons.person),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _passController,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: "Mật khẩu",
                          prefixIcon: const Icon(Icons.lock),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                        ),
                      ),
                      const SizedBox(height: 24),
                      isLoading
                          ? const CircularProgressIndicator()
                          : SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: isLoading ? null : login,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blueAccent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  "Đăng Nhập",
                                  style: TextStyle(fontSize: 18),
                                ),
                              ),
                            ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          "Quên mật khẩu?",
                          style: TextStyle(color: Colors.blueAccent),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
