import 'package:app/controllers/expense_controller.dart';
import 'package:app/controllers/nav_controller.dart';
import 'package:app/screens/bottom_navigation_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main(List<String> args) {
  Get.put(NavController());
  Get.put(ExpenseController());
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});


  Color primaryColor = Colors.teal;
  Color secondaryColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: AppBarThemeData(
          backgroundColor: primaryColor,
          foregroundColor: secondaryColor,
          centerTitle: true,
          elevation: 5,
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: primaryColor,
          selectedItemColor: secondaryColor,
          elevation: 5,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: secondaryColor,
            elevation: 5,
          ),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: primaryColor,
          foregroundColor: secondaryColor,
          elevation: 5,
        ),
      ),
      home: BottomNavigationPage(),
    );
  }
}