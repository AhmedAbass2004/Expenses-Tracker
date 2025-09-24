import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

enum Category { work, entertainment, study, travel, food }

const Map<Category, IconData> expensesIcon = {
  Category.work: Icons.work,
  Category.entertainment: Icons.theater_comedy,
  Category.study: Icons.school,
  Category.travel: Icons.flight_takeoff,
  Category.food: Icons.fastfood,
};

const uuid = Uuid();
final dateFormat = DateFormat.yMd();

class Expense {
  Expense({
    required this.title,
    required this.amount,
    required DateTime date,
    required this.category,
  }) : id = uuid.v4(),
       _date = date;

  final String id;
  final String title;
  final double amount;
  final DateTime _date;
  final Category category;

  IconData get icon => expensesIcon[category]!;

  String get date => dateFormat.format(_date);
}
