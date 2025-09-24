import 'package:expenses_tracker/data/expenses_data.dart';
import 'package:expenses_tracker/model/expense.dart';
import 'package:flutter/material.dart';

class AddExpenses extends StatefulWidget {
  const AddExpenses({super.key});

  @override
  State<AddExpenses> createState() => _AddExpensesState();
}

class _AddExpensesState extends State<AddExpenses> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime? _selectedDate;
  Category _selectedCategory = Category.work;

  void selectDate() async {
    _selectedDate = await showDatePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    setState(() {});
  }

  void submitData() {
    double? enteredAmount = double.tryParse(_amountController.text);
    if (_titleController.text.trim().isEmpty ||
        enteredAmount == null ||
        enteredAmount < 0 ||
        _selectedDate == null) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Invalid Input'),
          content: Text(
            'Insure that all feilds are entered and the amount is non-negative',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Ok'),
            ),
          ],
        ),
      );
      return;
    }

    expenses.add(
      Expense(
        title: _titleController.text.trim(),
        amount: enteredAmount,
        date: _selectedDate!,
        category: _selectedCategory,
      ),
    );
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  late Widget titleFeild, amountFeild, dropDownButton, dateFeild, buttons;

  @override
  void initState() {
    titleFeild = TextField(
      controller: _titleController,
      decoration: InputDecoration(label: Text('Title')),
    );

    amountFeild = TextField(
      controller: _amountController,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(label: Text('Amount'), prefix: Text('\$ ')),
    );

    dateFeild = InkWell(
      onTap: selectDate,
      child: Row(
        children: [
          Text(
            _selectedDate == null
                ? 'Select Date'
                : dateFormat.format(_selectedDate!),
          ),
          SizedBox(width: 5),
          Icon(Icons.calendar_month),
        ],
      ),
    );

    dropDownButton = DropdownButton(
      value: _selectedCategory,
      items: Category.values
          .map(
            (category) => DropdownMenuItem(
              value: category,
              child: Text(category.name.toUpperCase()),
            ),
          )
          .toList(),
      onChanged: (value) {
        _selectedCategory = value ?? Category.work;
        setState(() {});
      },
    );

    buttons = Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('cancel'),
        ),
        ElevatedButton(onPressed: submitData, child: Text('Add')),
      ],
    );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
            child: width < 600
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      titleFeild,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(child: amountFeild),
                          SizedBox(width: 80),
                          dateFeild,
                        ],
                      ),
                      SizedBox(height: 20),
                      dropDownButton,
                      buttons,
                    ],
                  )
                : Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: titleFeild),
                          SizedBox(width: 50),
                          Expanded(child: amountFeild),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          dateFeild,
                          SizedBox(width: 50),
                          dropDownButton,
                        ],
                      ),
                      buttons,
                    ],
                  ),
          ),
        );
      },
    );
  }
}
