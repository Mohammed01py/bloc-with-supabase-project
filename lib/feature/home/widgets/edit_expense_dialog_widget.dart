import 'package:bloc_with_supabase/feature/home/bloc/home_bloc.dart';
import 'package:bloc_with_supabase/models/expense_model.dart';
import 'package:flutter/material.dart';

class EditExpenseDialogWidget extends StatelessWidget {
  final ExpenseModel expense;
  final HomeBloc homeBloc;

  const EditExpenseDialogWidget({
    super.key,
    required this.expense,
    required this.homeBloc,
  });

  static void show(
    BuildContext context,
    ExpenseModel expense,
    HomeBloc homeBloc,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) =>
          EditExpenseDialogWidget(expense: expense, homeBloc: homeBloc),
    );
  }

  @override
  Widget build(BuildContext context) {
    final amountController = TextEditingController(
      text: expense.amount.toString(),
    );
    final descriptionController = TextEditingController(
      text: expense.description ?? '',
    );
    String selectedCategory = expense.category;

    final categories = [
      'Food',
      'Transportation',
      'Bills',
      'Entertainment',
      'Health',
    ];

    return StatefulBuilder(
      builder: (BuildContext _, StateSetter setState) {
        return AlertDialog(
          title: const Text('Edit Expense'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: amountController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Amount',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Description (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: selectedCategory,
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    border: OutlineInputBorder(),
                  ),
                  items: categories.map((String category) {
                    return DropdownMenuItem<String>(
                      value: category,
                      child: Text(category),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedCategory = newValue!;
                    });
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(
                foregroundColor: Color.fromRGBO(182, 174, 159, 1),
              ),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final amountText = amountController.text.trim();
                final description = descriptionController.text.trim();

                if (amountText.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter an amount'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                final amount = double.tryParse(amountText);
                if (amount == null || amount <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter a valid positive amount'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                Navigator.pop(context);

                // Use the captured Bloc reference instead of context.read
                homeBloc.add(
                  UpdateExpense(
                    expenseId: expense.id,
                    amount: amount,
                    description: description.isEmpty ? null : description,
                    category: selectedCategory,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromRGBO(182, 174, 159, 1),
                foregroundColor: Colors.white,
              ),
              child: const Text('Update'),
            ),
          ],
        );
      },
    );
  }
}
