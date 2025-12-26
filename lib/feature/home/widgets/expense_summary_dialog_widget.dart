import 'package:bloc_with_supabase/models/expense_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ExpenseSummaryDialogWidget extends StatelessWidget {
  final List<ExpenseModel> expenses;

  const ExpenseSummaryDialogWidget({super.key, required this.expenses});

  static void show(BuildContext context, List<ExpenseModel> expenses) {
    showDialog(
      context: context,
      builder: (dialogContext) =>
          ExpenseSummaryDialogWidget(expenses: expenses),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Calculate totals by category
    final Map<String, double> categoryTotals = {};
    double grandTotal = 0.0;

    for (var expense in expenses) {
      categoryTotals[expense.category] =
          (categoryTotals[expense.category] ?? 0.0) + expense.amount;
      grandTotal += expense.amount;
    }

    // Sort categories by name
    final sortedCategories = categoryTotals.keys.toList()..sort();

    return AlertDialog(
      backgroundColor: Color.fromRGBO(251, 243, 209, 1),
      title: const Text(
        'Expense Summary',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Color.fromRGBO(182, 174, 159, 1),
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (expenses.isEmpty)
              const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error,
                      size: 200,
                      color: Color.fromRGBO(182, 174, 159, 1),
                    ),
                    Padding(padding: EdgeInsets.only(top: 20)),
                    Text(
                      'No expenses to summarize',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color.fromRGBO(182, 174, 159, 1),
                      ),
                    ),
                  ],
                ),
              )
            else
              ...sortedCategories.map((category) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Row(
                    children: [
                      Icon(
                        _getCategoryIcon(category),
                        color: Color.fromRGBO(182, 174, 159, 1),
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Total spending in $category category:',
                              style: const TextStyle(fontSize: 14),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/images/Saudi_Riyal_Symbol.svg',
                                  width: 14,
                                  height: 14,
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  categoryTotals[category]!.toStringAsFixed(2),
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            if (expenses.isNotEmpty) ...[
              const Divider(thickness: 2, height: 24),
              Row(
                children: [
                  const Icon(
                    Icons.receipt_long,
                    color: Color.fromRGBO(182, 174, 159, 1),
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Grand Total:',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/images/Saudi_Riyal_Symbol.svg',
                              width: 16,
                              height: 16,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              grandTotal.toStringAsFixed(2),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
      actions: [
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromRGBO(182, 174, 159, 1),
            foregroundColor: Colors.white,
          ),
          child: const Text('Close'),
        ),
      ],
    );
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
