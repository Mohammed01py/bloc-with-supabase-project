import 'package:bloc_with_supabase/models/expense_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ExpenseService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Get all expenses for current user
  Future<List<ExpenseModel>> getExpenses() async {
    final userId = _supabase.auth.currentUser!.id;

    final response = await _supabase
        .from('expenses')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    return (response as List)
        .map(
          (expense) => ExpenseModel.fromJson(expense as Map<String, dynamic>),
        )
        .toList();
  }

  // Add new expense
  Future<void> addExpense({
    required double amount,
    String? description,
    required String category,
  }) async {
    final userId = _supabase.auth.currentUser!.id;

    await _supabase.from('expenses').insert({
      'user_id': userId,
      'amount': amount,
      'description': description,
      'category': category,
    });
  }

  // Update expense
  Future<void> updateExpense({
    required String expenseId,
    required double amount,
    String? description,
    required String category,
  }) async {
    final userId = _supabase.auth.currentUser!.id;

    final response = await _supabase
        .from('expenses')
        .update({
          'amount': amount,
          'description': description,
          'category': category,
        })
        .eq('id', expenseId)
        .eq('user_id', userId)
        .select();

    // Check if any rows were actually updated
    if (response.isEmpty) {
      throw Exception(
        'Expense not found or you do not have permission to update it',
      );
    }
  }

  // Delete expense
  Future<void> deleteExpense(String expenseId) async {
    final userId = _supabase.auth.currentUser!.id;

    final response = await _supabase
        .from('expenses')
        .delete()
        .eq('id', expenseId)
        .eq('user_id', userId)
        .select();

    // Check if any rows were actually deleted
    if (response.isEmpty) {
      throw Exception(
        'Expense not found or you do not have permission to delete it',
      );
    }
  }
}
