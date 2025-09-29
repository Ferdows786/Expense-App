import 'package:app/controllers/expense_controller.dart';
import 'package:app/screens/info_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ExpensesPage extends StatelessWidget {
  ExpensesPage({super.key});

  ExpenseController expenseController = Get.find();

  @override
  Widget build(BuildContext context) {
    void showAddBottomSheet() {
      TextEditingController titleController = TextEditingController();
      TextEditingController amountController = TextEditingController();
      String category = 'Food';
      showModalBottomSheet(
        context: context,
        builder: (context) {
          return Padding(
            padding: const EdgeInsets.
            symmetric(horizontal: 15, vertical: 5),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    labelText: 'Enter the title',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: amountController,
                  decoration: InputDecoration(
                    labelText: 'Enter the amount',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: 250,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      expenseController.addExpense(
                        titleController.text,
                        int.parse(amountController.text),
                        category,
                      );
                      Navigator.pop(context);
                    },
                    child: Text('Add'),
                  ),
                ),
              ],
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Expense page'),
        actions: [
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 15, 0),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => InfoPage()),
                );
              },
              icon: Icon(Icons.info_outline),
            ),
          ),
        ],
      ),
      body: Obx(
        () => ListView.builder(
          itemCount: expenseController.expenses.length,
          itemBuilder: (context, index) {
            var exp = expenseController.expenses[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
              child: Card(
                elevation: 5,
                child: ListTile(
                  title: Text(exp['title']),
                  subtitle: Text('${exp['category']} - ${exp['date']}'),
                  trailing: Text('${exp['amount']} Afghani'),
                  onLongPress: () => expenseController.deleteExpense(index),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddBottomSheet,
        child: Icon(Icons.add),
      ),
    );
  }
}
