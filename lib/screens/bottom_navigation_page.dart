import 'package:app/controllers/nav_controller.dart';
import 'package:app/screens/expenses_page.dart';
import 'package:app/screens/summary_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavigationPage extends StatelessWidget {
  BottomNavigationPage({super.key});

  NavController navController = Get.find();

  var pages = [ExpensesPage(), SummaryPage()];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: pages[navController.selectedIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.list_alt),
              label: 'Expense',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart),
              label: 'Summary',
            ),
          ],
          currentIndex: navController.selectedIndex.value,
          onTap: navController.changePage,
        ),
      ),
    );
  }
}
