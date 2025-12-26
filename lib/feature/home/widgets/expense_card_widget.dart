import 'package:bloc_with_supabase/feature/home/bloc/home_bloc.dart';
import 'package:bloc_with_supabase/feature/home/widgets/delete_expense_confirmation_widget.dart';
import 'package:bloc_with_supabase/feature/home/widgets/edit_expense_dialog_widget.dart';
import 'package:bloc_with_supabase/models/expense_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ExpenseCard extends StatelessWidget {
  final ExpenseModel expense;

  const ExpenseCard({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
    // Capture the Bloc reference
    final homeBloc = context.read<HomeBloc>();

    return Slidable(
      key: ValueKey(expense.id),
      endActionPane: ActionPane(
        motion: const DrawerMotion(),
        children: [
          SlidableAction(
            onPressed: (context) {
              EditExpenseDialogWidget.show(context, expense, homeBloc);
            },
            backgroundColor: Color.fromRGBO(197, 199, 188, 1),
            foregroundColor: Colors.white,
            icon: Icons.edit,
            label: 'Edit',
          ),
          SlidableAction(
            onPressed: (context) {
              DeleteExpenseConfirmationWidget.show(context, expense, homeBloc);
            },
            backgroundColor: Color.fromRGBO(182, 174, 159, 1),
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Delete',
          ),
        ],
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getCategoryColor(expense.category),
          radius: 25,
          child: Icon(
            _getCategoryIcon(expense.category),
            color: Colors.white,
            size: 24,
          ),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              'assets/images/Saudi_Riyal_Symbol.svg',
              width: 16,
              height: 16,
            ),
            const SizedBox(width: 4),
            Text(
              expense.amount.toStringAsFixed(2),
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
          ],
        ),
        subtitle: Text(
          expense.description != null && expense.description!.isNotEmpty
              ? '${expense.category} • ${expense.description}'
              : expense.category,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 13),
        ),
        onTap: () => EditExpenseDialogWidget.show(context, expense, homeBloc),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Food':
        return Color.fromRGBO(182, 174, 159, 1);
      case 'Transportation':
        return Color.fromRGBO(197, 199, 188, 1);
      case 'Bills':
        return Color.fromRGBO(182, 174, 159, 1);
      case 'Entertainment':
        return Color.fromRGBO(197, 199, 188, 1);
      case 'Health':
        return Color.fromRGBO(182, 174, 159, 1);
      default:
        return Color.fromRGBO(197, 199, 188, 1);
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Food':
        return Icons.restaurant;
      case 'Transportation':
        return Icons.directions_car;
      case 'Bills':
        return Icons.receipt;
      case 'Entertainment':
        return Icons.movie;
      case 'Health':
        return Icons.health_and_safety;
      default:
        return Icons.attach_money;
    }
  }
}
