import 'package:expenses_tracker/model/expense.dart';

List<Expense> expenses = [
  Expense(
    title: "Course",
    amount: 100,
    date: DateTime.now(),
    category: Category.study,
  ),
  Expense(
    title: "Cinema",
    amount: 25,
    date: DateTime.now(),
    category: Category.entertainment,
  ),
];
