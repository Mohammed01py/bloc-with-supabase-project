import 'package:bloc/bloc.dart';
import 'package:bloc_with_supabase/feature/services/expense_service.dart';
import 'package:bloc_with_supabase/models/expense_model.dart';
import 'package:meta/meta.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final ExpenseService expenseService;
  String _currentCategory = 'All';

  HomeBloc({required this.expenseService}) : super(HomeInitial()) {
    on<LoadExpenses>(_onLoadExpenses);
    on<AddExpense>(_onAddExpense);
    on<UpdateExpense>(_onUpdateExpense);
    on<DeleteExpense>(_onDeleteExpense);
    on<FilterByCategory>(_onFilterByCategory);
  }

  Future<void> _onLoadExpenses(
    LoadExpenses event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      final expenses = await expenseService.getExpenses();
      emit(ExpensesLoaded(expenses, selectedCategory: _currentCategory));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _onAddExpense(AddExpense event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      await expenseService.addExpense(
        amount: event.amount,
        description: event.description,
        category: event.category,
      );
      final expenses = await expenseService.getExpenses();
      emit(ExpensesLoaded(expenses, selectedCategory: _currentCategory));
    } catch (e) {
      emit(HomeError('Failed to add expense: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateExpense(
    UpdateExpense event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      await expenseService.updateExpense(
        expenseId: event.expenseId,
        amount: event.amount,
        description: event.description,
        category: event.category,
      );
      final expenses = await expenseService.getExpenses();
      emit(ExpensesLoaded(expenses, selectedCategory: _currentCategory));
    } catch (e) {
      emit(HomeError('Failed to update expense: ${e.toString()}'));
    }
  }

  Future<void> _onDeleteExpense(
    DeleteExpense event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      await expenseService.deleteExpense(event.expenseId);
      final expenses = await expenseService.getExpenses();
      emit(ExpensesLoaded(expenses, selectedCategory: _currentCategory));
    } catch (e) {
      emit(HomeError('Failed to delete expense: ${e.toString()}'));
    }
  }

  Future<void> _onFilterByCategory(
    FilterByCategory event,
    Emitter<HomeState> emit,
  ) async {
    final currentState = state;
    if (currentState is ExpensesLoaded) {
      _currentCategory = event.category;
      emit(
        ExpensesLoaded(currentState.expenses, selectedCategory: event.category),
      );
    }
  }
}
