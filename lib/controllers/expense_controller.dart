import 'package:get/get.dart';

class ExpenseController extends GetxController {
  var expenses = [].obs;

  void addExpense(String title, int amount, String category) {
    expenses.add({
      'title': title,
      'amount': amount,
      'category': category,
      'date': DateTime.now(),
    });
  }

  void deleteExpense(index) {
    expenses.removeAt(index);
  }

  int totalAmount() {
    int sum = 0;
    expenses.forEach((element) {
      sum += element['amount'] as int;
    });
    return sum;
  }
}
