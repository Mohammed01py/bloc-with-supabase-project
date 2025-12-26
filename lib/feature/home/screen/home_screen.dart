import 'package:bloc_with_supabase/feature/auth/bloc/auth_bloc.dart';
import 'package:bloc_with_supabase/feature/home/bloc/home_bloc.dart';
import 'package:bloc_with_supabase/feature/home/widgets/add_expense_dialog_widget.dart';
import 'package:bloc_with_supabase/feature/home/widgets/category_filter_chips_widget.dart';
import 'package:bloc_with_supabase/feature/home/widgets/expense_card_widget.dart';
import 'package:bloc_with_supabase/feature/home/widgets/expense_summary_dialog_widget.dart';
import 'package:bloc_with_supabase/feature/login/screen/login_screen.dart';
import 'package:bloc_with_supabase/feature/services/auth_services.dart';
import 'package:bloc_with_supabase/feature/services/expense_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              HomeBloc(expenseService: ExpenseService())..add(LoadExpenses()),
        ),
        BlocProvider(create: (context) => AuthBloc(authService: AuthService())),
      ],
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(222, 222, 209, 1),
      appBar: AppBar(
        title: const Text('My Expenses'),
        backgroundColor: Color.fromRGBO(182, 174, 159, 1),
        foregroundColor: Colors.white,
        actions: [
          BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              return IconButton(
                icon: const Icon(Icons.analytics),
                onPressed: () {
                  if (state is ExpensesLoaded) {
                    ExpenseSummaryDialogWidget.show(context, state.expenses);
                  }
                },
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthBloc>().add(SignOutEvent());
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state is HomeSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.green,
              ),
            );
          } else if (state is HomeError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is HomeLoading) {
            return Center(
              child: LoadingAnimationWidget.threeArchedCircle(
                color: Color.fromRGBO(182, 174, 159, 1),
                size: 50,
              ),
            );
          }

          if (state is ExpensesLoaded) {
            final filteredExpenses = state.filteredExpenses;

            return Column(
              children: [
                CategoryFilterChipsWidget(
                  selectedCategory: state.selectedCategory,
                ),
                Expanded(
                  child: filteredExpenses.isEmpty
                      ? const Center(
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
                                'No expenses in this category',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color.fromRGBO(182, 174, 159, 1),
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          itemCount: filteredExpenses.length,
                          itemBuilder: (context, index) {
                            final expense = filteredExpenses[index];
                            return ExpenseCard(expense: expense);
                          },
                        ),
                ),
              ],
            );
          }

          return const Center(child: Text('Something went wrong'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          AddExpenseDialogWidget.show(context);
        },
        tooltip: "Add an Expense",
        shape: CircleBorder(),
        elevation: 0,
        backgroundColor: Color.fromRGBO(182, 174, 159, 1),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
