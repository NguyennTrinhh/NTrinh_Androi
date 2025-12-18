import 'package:flutter/material.dart';

import 'login_screen.dart';
import 'register_screen.dart';
import 'login_api_screen.dart';
import 'main_home_screen.dart';
import 'counter_app.dart';
import 'countdown_timer.dart';
import 'bmi_screen.dart';
import 'my_product.dart';
import 'news_list_screen.dart';
import 'news_detail_screen.dart';
import 'feedback_screen.dart';
import 'profile_screen.dart';
import 'myplace.dart';
import 'myclassroom.dart';
import 'myhomepage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter N3 App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 2,
        ),
        cardTheme: CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: const MainHomeScreen(),
      routes: {
        '/login': (context) => LoginApiScreen(onLoginSuccess: (_) {}),
        '/login_screen': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/counter': (context) => const CounterScreen(),
        '/timer': (context) => const CountdownTimerScreen(),
        '/bmi': (context) => const BMIScreen(),
        '/product': (context) => const MyProduct(),
        '/news_list': (context) => const NewsListScreen(),
        '/news_detail': (context) => const NewsDetailScreen(article: {}),
        '/feedback': (context) => const FeedbackScreen(),
        '/profile': (context) => const HomeScreen(),
        '/classroom': (context) => const MyClassroomPage(),
        '/homepage': (context) => const MyHomePage(),
        '/myplace': (context) => const MyPlace(),
        '/main_home': (context) => const MainHomeScreen(),
      },
    );
  }
}
