import 'package:bloc_with_supabase/feature/home/bloc/home_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryFilterChipsWidget extends StatelessWidget {
  final String selectedCategory;

  const CategoryFilterChipsWidget({super.key, required this.selectedCategory});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children:
              [
                'All',
                'Food',
                'Transportation',
                'Bills',
                'Entertainment',
                'Health',
              ].map((category) {
                final isSelected = selectedCategory == category;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (selected) {
                      context.read<HomeBloc>().add(FilterByCategory(category));
                    },
                    backgroundColor: Color.fromRGBO(251, 243, 209, 1),
                    selectedColor: Color.fromRGBO(182, 174, 159, 1),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                    checkmarkColor: Colors.white,
                    side: BorderSide(
                      color: Color.fromRGBO(182, 174, 159, 1),
                      width: 1,
                    ),
                  ),
                );
              }).toList(),
        ),
      ),
    );
  }
}
