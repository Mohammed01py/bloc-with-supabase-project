part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}

class LoadExpenses extends HomeEvent {}

class AddExpense extends HomeEvent {
  final double amount;
  final String? description;
  final String category;

  AddExpense({required this.amount, this.description, required this.category});
}

class UpdateExpense extends HomeEvent {
  final String expenseId;
  final double amount;
  final String? description;
  final String category;

  UpdateExpense({
    required this.expenseId,
    required this.amount,
    this.description,
    required this.category,
  });
}

class DeleteExpense extends HomeEvent {
  final String expenseId;
  DeleteExpense(this.expenseId);
}

class FilterByCategory extends HomeEvent {
  final String category;
  FilterByCategory(this.category);
}
