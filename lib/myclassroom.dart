import 'package:flutter/material.dart';

/// Model cho lớp học
class ClassroomData {
  final String title;
  final String code;
  final String students;
  final List<Color> gradientColors;
  final int decorationType; // 0: book, 1: graduation cap, 2: pencil

  const ClassroomData({
    required this.title,
    required this.code,
    required this.students,
    required this.gradientColors,
    this.decorationType = 0,
  });
}

class MyClassroom extends StatelessWidget {
  final ClassroomData data;

  const MyClassroom({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: data.gradientColors[0].withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Bạn vừa chọn lớp: ${data.title}"),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            );
          },
          child: Container(
            height: 120,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: data.gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                // Decorative elements
                _buildDecorations(),

                // Content
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Title and menu button row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data.title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    height: 1.2,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  data.code,
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.8),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Menu button
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: PopupMenuButton<String>(
                              icon: const Icon(Icons.more_horiz, color: Colors.white, size: 20),
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              onSelected: (value) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("$value: ${data.title}")),
                                );
                              },
                              itemBuilder: (context) => [
                                const PopupMenuItem(value: "Xem", child: Text("Xem chi tiết")),
                                const PopupMenuItem(value: "Sửa", child: Text("Chỉnh sửa")),
                                const PopupMenuItem(value: "Xóa", child: Text("Xóa lớp")),
                              ],
                            ),
                          ),
                        ],
                      ),

                      // Students count
                      Text(
                        data.students,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDecorations() {
    return Stack(
      children: [
        // Background pattern circles
        Positioned(
          right: -20,
          top: -20,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.1),
            ),
          ),
        ),
        Positioned(
          right: 40,
          bottom: -30,
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.08),
            ),
          ),
        ),

        // Main decoration icon
        Positioned(
          right: 60,
          top: 20,
          child: _buildDecorationIcon(),
        ),

        // Secondary decorations
        Positioned(
          right: 20,
          bottom: 15,
          child: _buildSecondaryDecoration(),
        ),
      ],
    );
  }

  Widget _buildDecorationIcon() {
    switch (data.decorationType) {
      case 0: // Book
        return Transform.rotate(
          angle: -0.2,
          child: Container(
            width: 45,
            height: 55,
            decoration: BoxDecoration(
              color: const Color(0xFFE67E5A),
              borderRadius: BorderRadius.circular(4),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(2, 4),
                ),
              ],
            ),
            child: Stack(
              children: [
                // Book spine
                Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  child: Container(
                    width: 8,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD16A4A),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(4),
                        bottomLeft: Radius.circular(4),
                      ),
                    ),
                  ),
                ),
                // Book lines
                Positioned(
                  left: 15,
                  top: 15,
                  right: 8,
                  child: Column(
                    children: [
                      Container(height: 3, color: Colors.white.withOpacity(0.6)),
                      const SizedBox(height: 5),
                      Container(height: 3, color: Colors.white.withOpacity(0.6)),
                      const SizedBox(height: 5),
                      Container(height: 3, width: 20, color: Colors.white.withOpacity(0.6)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );

      case 1: // Graduation cap
        return Stack(
          children: [
            // Cap top
            Transform.rotate(
              angle: 0.1,
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF4A5568),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: CustomPaint(
                  painter: GraduationCapPainter(),
                ),
              ),
            ),
          ],
        );

      case 2: // Pencil/Ruler
        return Transform.rotate(
          angle: 0.5,
          child: Container(
            width: 12,
            height: 60,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFD54F), Color(0xFFFFA726)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Column(
              children: [
                Container(
                  height: 15,
                  decoration: const BoxDecoration(
                    color: Color(0xFF8D6E63),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(2),
                      topRight: Radius.circular(2),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );

      default:
        return const SizedBox();
    }
  }

  Widget _buildSecondaryDecoration() {
    // Stars and small decorations
    return Row(
      children: [
        Icon(Icons.star, color: Colors.amber.withOpacity(0.8), size: 16),
        const SizedBox(width: 4),
        Icon(Icons.star, color: Colors.amber.withOpacity(0.6), size: 12),
      ],
    );
  }
}

class GraduationCapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF2D3748)
      ..style = PaintingStyle.fill;

    // Draw simple graduation cap shape
    final path = Path();
    path.moveTo(size.width / 2, 10);
    path.lineTo(size.width - 5, size.height / 2);
    path.lineTo(size.width / 2, size.height / 2 + 10);
    path.lineTo(5, size.height / 2);
    path.close();
    canvas.drawPath(path, paint);

    // Tassel
    final tasselPaint = Paint()
      ..color = Colors.amber
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(size.width / 2, size.height / 2 + 10),
      Offset(size.width / 2 + 15, size.height - 5),
      tasselPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class MyClassroomPage extends StatelessWidget {
  const MyClassroomPage({super.key});

  @override
  Widget build(BuildContext context) {
    final classrooms = [
      ClassroomData(
        title: "XML và ứng dụng - Nhóm 1",
        code: "2025-2026.1.TIN4583.001",
        students: "58 học viên",
        gradientColors: [const Color(0xFF667eea), const Color(0xFF764ba2)],
        decorationType: 0,
      ),
      ClassroomData(
        title: "Lập trình ứng dụng cho các thiết bị di động",
        code: "2025-2026.1.TIN4403.006",
        students: "55 học viên",
        gradientColors: [const Color(0xFF5B86E5), const Color(0xFF36D1DC)],
        decorationType: 0,
      ),
      ClassroomData(
        title: "Lập trình ứng dụng cho các thiết bị di động",
        code: "2025-2026.1.TIN4403.005",
        students: "52 học viên",
        gradientColors: [const Color(0xFF6B8DD6), const Color(0xFF8E37D7)],
        decorationType: 0,
      ),
      ClassroomData(
        title: "Lập trình ứng dụng cho các thiết bị di động",
        code: "2025-2026.1.TIN4403.004",
        students: "50 học viên",
        gradientColors: [const Color(0xFF4FACFE), const Color(0xFF00F2FE)],
        decorationType: 1,
      ),
      ClassroomData(
        title: "Lập trình ứng dụng cho các thiết bị di động",
        code: "2025-2026.1.TIN4403.003",
        students: "52 học viên",
        gradientColors: [const Color(0xFF43E97B), const Color(0xFF38F9D7)],
        decorationType: 1,
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "📚 Lớp học của tôi",
          style: TextStyle(
            color: Color(0xFF2D3748),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xFF2D3748)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Thêm lớp học mới")),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 12),
        itemCount: classrooms.length,
        itemBuilder: (context, index) {
          return MyClassroom(data: classrooms[index]);
        },
      ),
    );
  }
}