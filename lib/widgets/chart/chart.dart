import 'dart:math';

import 'package:expenses_tracker/model/expense.dart';
import 'package:expenses_tracker/model/expense_bucket.dart';
import 'package:expenses_tracker/widgets/chart/chart_bar.dart';
import 'package:flutter/material.dart';

class Chart extends StatelessWidget {
  const Chart({required this.expenses, super.key});

  final List<Expense> expenses;

  double get maxTotalExpens {
    double maxExpense = Category.values.fold(
      0,
      (total, category) => max(
        total,
        ExpenseBucket.forCategory(category, expenses).totalExpenses,
      ),
    );
    return maxExpense;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primaryContainer,
            Theme.of(
              context,
            ).colorScheme.primaryContainer.withValues(alpha: 0.5),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Row(
        children: [
          for (final category in Category.values)
            Expanded(
              child: Column(
                children: [
                  ChartBar(
                    fill:
                        ExpenseBucket.forCategory(
                          category,
                          expenses,
                        ).totalExpenses /
                        (maxTotalExpens == 0 ? 1 : maxTotalExpens),
                  ),
                  SizedBox(height: 8),
                  Icon(
                    expensesIcon[category],
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
