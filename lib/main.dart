import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart'; // For loading environment variables

import 'pages/splash_screen.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home_page.dart';
import 'pages/categories/skincare_page.dart';
import 'pages/categories/haircare_page.dart';
import 'pages/categories/bodycare_page.dart';
import 'pages/categories/diet_page.dart';
import 'pages/categories/water_tracker_page.dart';
import 'pages/categories/talk_to_expert.dart';
import 'pages/categories/chatbot_page.dart'; // Chatbot page
import 'package:herb_heal/skin_type_detector.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: "assets/.env"); // Make sure the .env file is inside assets/
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({Key? key}) : super(key: key);

  final ThemeData greenTheme = ThemeData(
    primarySwatch: Colors.green,
    scaffoldBackgroundColor: Colors.green[50],
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.green[700],
      foregroundColor: Colors.white,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Herb Heal',
      theme: greenTheme,
      home: SplashScreen(),
      routes: {
        '/login': (context) => LoginPage(),
        '/register': (context) => RegisterPage(),
        '/home': (context) => HomePage(),
        '/skincare': (context) => SkincarePage(),
        '/haircare': (context) => HaircarePage(),
        '/bodycare': (context) => BodycarePage(),
        '/diet': (context) => DietPage(),
        '/water_tracker': (context) => WaterTrackerPage(),
        '/talk_to_expert': (context) => TalkToExpertPage(),
        '/chatbot': (context) => ChatbotPage(), // Route for chatbot
      },
    );
  }
}
