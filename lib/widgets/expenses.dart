import 'package:expenses_tracker/data/expenses_data.dart';
import 'package:expenses_tracker/model/expense.dart';
import 'package:expenses_tracker/widgets/add_expenses.dart';
import 'package:expenses_tracker/widgets/chart/chart.dart';
import 'package:expenses_tracker/widgets/expenses_list/expenses_list.dart';
import 'package:flutter/material.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() => _ExpensesState();
}

class _ExpensesState extends State<Expenses> {
  void _addNewExpense() async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height,
      ),
      builder: (context) => const AddExpenses(),
    );
    setState(() {});
  }

  void _removeExpense(Expense expense) {
    int expenseIndex = expenses.indexOf(expense);
    setState(() {
      expenses.remove(expense);
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Expanse was deleted!'),
        duration: Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              expenses.insert(expenseIndex, expense);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text("Expenses Tracker"),
        actions: [
          IconButton(
            onPressed: _addNewExpense,
            icon: Icon(Icons.add_box_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: width < 600
              ? Column(
                  children: [
                    Chart(expenses: expenses),
                    SizedBox(height: 8),
                    Expanded(
                      child: expenses.isEmpty
                          ? Center(
                              child: Text(
                                'There are no expenses, try to add some!',
                              ),
                            )
                          : ExpensesList(
                              expenses: expenses,
                              onRemoveExpense: _removeExpense,
                            ),
                    ),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: Chart(expenses: expenses)),
                    SizedBox(width: 8),
                    Expanded(
                      child: expenses.isEmpty
                          ? Center(
                              child: Text(
                                'There are no expenses, try to add some!',
                              ),
                            )
                          : ExpensesList(
                              expenses: expenses,
                              onRemoveExpense: _removeExpense,
                            ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
