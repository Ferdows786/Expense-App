import 'package:app/controllers/expense_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SummaryPage extends StatelessWidget {
  SummaryPage({super.key});

  ExpenseController expenseController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: expenseController.expenses.length,
                itemBuilder: (context, index) {
                  var exp = expenseController.expenses[index];
                  return Card(
                    elevation: 5,
                    child: ListTile(
                      title: Text(exp['title']),
                      subtitle: Text('${exp['category']} - ${exp['date']}'),
                      trailing: Text('${exp['amount']} Afghani'),
                    ),
                  );
                },
              ),
            ),
            Divider(),
            Text(
              'Total: ${expenseController.totalAmount()} Afghani',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
