import 'package:flutter/material.dart';

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  final TextEditingController heightCtrl = TextEditingController();
  final TextEditingController weightCtrl = TextEditingController();

  double? bmiValue;
  String result = "";
  String emoji = "🧍";
  Color resultColor = Colors.white;
  List<Color> gradientColors = [const Color(0xFF11998e), const Color(0xFF38ef7d)];

  @override
  void dispose() {
    heightCtrl.dispose();
    weightCtrl.dispose();
    super.dispose();
  }

  void calcBMI() {
    final h = double.tryParse(heightCtrl.text);
    final w = double.tryParse(weightCtrl.text);

    if (h == null || w == null || h <= 0 || w <= 0) {
      setState(() {
        result = "Vui lòng nhập đầy đủ chiều cao và cân nặng hợp lệ!";
        resultColor = Colors.orange;
        bmiValue = null;
      });
      return;
    }

    final bmi = w / (h * h);
    String type;

    if (bmi < 18.5) {
      type = "Thiếu cân";
      emoji = "😔";
      resultColor = const Color(0xFF00d2ff);
      gradientColors = [const Color(0xFF00d2ff), const Color(0xFF3a7bd5)];
    } else if (bmi < 25) {
      type = "Bình thường";
      emoji = "😊";
      resultColor = const Color(0xFF11998e);
      gradientColors = [const Color(0xFF11998e), const Color(0xFF38ef7d)];
    } else if (bmi < 30) {
      type = "Thừa cân";
      emoji = "😐";
      resultColor = const Color(0xFFf7971e);
      gradientColors = [const Color(0xFFf7971e), const Color(0xFFffd200)];
    } else {
      type = "Béo phì";
      emoji = "😟";
      resultColor = const Color(0xFFeb3349);
      gradientColors = [const Color(0xFFeb3349), const Color(0xFFf45c43)];
    }

    setState(() {
      bmiValue = bmi;
      result = type;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "⚖️ Tính chỉ số BMI",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // BMI Result Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 30,
                          offset: const Offset(0, 15),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Emoji
                        Text(emoji, style: const TextStyle(fontSize: 60)),
                        const SizedBox(height: 16),

                        // BMI Value
                        if (bmiValue != null) ...[
                          Text(
                            bmiValue!.toStringAsFixed(1),
                            style: TextStyle(
                              fontSize: 72,
                              fontWeight: FontWeight.bold,
                              color: resultColor,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: resultColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              result,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: resultColor,
                              ),
                            ),
                          ),
                        ] else ...[
                          Text(
                            "---",
                            style: TextStyle(
                              fontSize: 60,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[300],
                            ),
                          ),
                          Text(
                            "Nhập thông tin để tính",
                            style: TextStyle(
                              color: Colors.grey[400],
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Input Fields
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white30),
                    ),
                    child: Column(
                      children: [
                        _buildInputField(
                          controller: heightCtrl,
                          label: "Chiều cao",
                          hint: "1.75",
                          suffix: "m",
                          icon: Icons.height,
                        ),
                        const SizedBox(height: 16),
                        _buildInputField(
                          controller: weightCtrl,
                          label: "Cân nặng",
                          hint: "70",
                          suffix: "kg",
                          icon: Icons.monitor_weight_outlined,
                        ),
                        const SizedBox(height: 24),

                        // Calculate Button
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: calcBMI,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: gradientColors[0],
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 8,
                              shadowColor: Colors.black26,
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.calculate, size: 24),
                                SizedBox(width: 8),
                                Text(
                                  "Tính BMI",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // BMI Info
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "📊 Bảng phân loại BMI",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildBmiRange("< 18.5", "Thiếu cân", const Color(0xFF00d2ff)),
                        _buildBmiRange("18.5 - 24.9", "Bình thường", const Color(0xFF11998e)),
                        _buildBmiRange("25 - 29.9", "Thừa cân", const Color(0xFFf7971e)),
                        _buildBmiRange("≥ 30", "Béo phì", const Color(0xFFeb3349)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required String suffix,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: const TextStyle(color: Colors.white, fontSize: 18),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        hintText: hint,
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
        suffixText: suffix,
        suffixStyle: const TextStyle(color: Colors.white70, fontSize: 16),
        prefixIcon: Icon(icon, color: Colors.white70),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.white30),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.white, width: 2),
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
      ),
    );
  }

  Widget _buildBmiRange(String range, String label, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            range,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const Spacer(),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
