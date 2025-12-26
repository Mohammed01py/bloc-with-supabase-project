part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class ExpensesLoaded extends HomeState {
  final List<ExpenseModel> expenses;
  final String selectedCategory;

  ExpensesLoaded(this.expenses, {this.selectedCategory = 'All'});

  List<ExpenseModel> get filteredExpenses {
    if (selectedCategory == 'All') {
      return expenses;
    }
    return expenses
        .where((expense) => expense.category == selectedCategory)
        .toList();
  }
}

class HomeSuccess extends HomeState {
  final String message;
  HomeSuccess(this.message);
}

class HomeError extends HomeState {
  final String message;
  HomeError(this.message);
}
