import 'package:expenses_tracker/model/expense.dart';

class ExpenseBucket {
  final List<Expense> expenses;

  ExpenseBucket({required this.expenses});

  ExpenseBucket.forCategory(category, List<Expense> allExpenses)
    : expenses = allExpenses
          .where((expense) => expense.category == category)
          .toList();

  double get totalExpenses {
    return expenses.fold(0.0, (sum, item) => sum + item.amount);
  }
}
