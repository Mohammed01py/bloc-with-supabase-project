import 'package:bloc_with_supabase/feature/home/bloc/home_bloc.dart';
import 'package:bloc_with_supabase/models/expense_model.dart';
import 'package:flutter/material.dart';

class DeleteExpenseConfirmationWidget extends StatelessWidget {
  final ExpenseModel expense;
  final HomeBloc homeBloc;

  const DeleteExpenseConfirmationWidget({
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
          DeleteExpenseConfirmationWidget(expense: expense, homeBloc: homeBloc),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Delete Expense'),
      content: const Text('Are you sure you want to delete this expense?'),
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
            Navigator.pop(context);
            // Use the captured Bloc reference instead of context.read
            homeBloc.add(DeleteExpense(expense.id));
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
          ),
          child: const Text('Delete'),
        ),
      ],
    );
  }
}
