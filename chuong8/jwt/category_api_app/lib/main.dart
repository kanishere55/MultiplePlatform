import 'package:category_api_app/category_page.dart';
import 'package:category_api_app/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  //Đọc file .env (chứa API_URL)
  await dotenv.load(fileName: '.env');
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => CategoryPage(title: 'Category'),
        '/login': (context) => LoginPage(title: 'Login'),
      },
    );
  }
}
