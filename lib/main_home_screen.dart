import 'package:flutter/material.dart';

class MainHomeScreen extends StatelessWidget {
  const MainHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "🎓 Menu Bài Tập",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF667eea), Color(0xFF764ba2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 0,
      ),
      drawer: Drawer(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.white, Color(0xFFF5F7FA)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              Container(
                height: 200,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.white24,
                      child: Icon(Icons.school, size: 50, color: Colors.white),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "Flutter N3 App",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Danh sách bài tập",
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              _buildSection("🔐 Xác thực"),
              _menuItem(context, "Đăng nhập API", "/login", Icons.login, const Color(0xFF667eea)),
              _menuItem(context, "Đăng nhập", "/login_screen", Icons.person, const Color(0xFF764ba2)),
              _menuItem(context, "Đăng ký", "/register", Icons.person_add, const Color(0xFF6B8DD6)),
              
              _buildSection("🧮 Tiện ích"),
              _menuItem(context, "Đếm số", "/counter", Icons.add_circle, const Color(0xFF11998e)),
              _menuItem(context, "Hẹn giờ", "/timer", Icons.timer, const Color(0xFFf093fb)),
              _menuItem(context, "Tính BMI", "/bmi", Icons.monitor_weight, const Color(0xFF0a6847)),
              
              _buildSection("🛒 Sản phẩm & Tin tức"),
              _menuItem(context, "Sản phẩm", "/product", Icons.shopping_bag, const Color(0xFFf5af19)),
              _menuItem(context, "Tin tức", "/news_list", Icons.newspaper, const Color(0xFFeb3349)),
              _menuItem(context, "Phản hồi", "/feedback", Icons.feedback, const Color(0xFFee0979)),
              
              _buildSection("🏠 Khác"),
              _menuItem(context, "Khách sạn", "/profile", Icons.hotel, const Color(0xFF396afc)),
              _menuItem(context, "Lớp học", "/classroom", Icons.class_, const Color(0xFF7F00FF)),
              _menuItem(context, "Homepage", "/homepage", Icons.home, const Color(0xFF00b4db)),
              _menuItem(context, "Địa điểm", "/myplace", Icons.place, const Color(0xFF134E5E)),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.flutter_dash,
                  size: 100,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                "Huỳnh Nguyên Trình",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "MSSV: 22T1020480",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 40),
            
            ],
          ),
        ),
      ),
    );
  }

  static Widget _buildSection(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: Colors.grey[600],
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  static Widget _menuItem(BuildContext context, String title, String routeName, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey[400]),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        onTap: () {
          Navigator.pop(context);
          Navigator.pushNamed(context, routeName);
        },
      ),
    );
  }
}
