import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/recipe_bloc_bloc.dart';

class SearchBarFilter extends StatelessWidget {
  final TextEditingController controller;

  const SearchBarFilter({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<RecipeBlocBloc>();
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: TextField(
        controller: controller,
        onChanged: (value) {
          bloc.add(FilterRecipesByTitleEvent(value));
        },
        decoration: InputDecoration(
          hintText: "Search recipe...",
          prefixIcon: Icon(Icons.search, color: Colors.grey),
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
        style: TextStyle(fontSize: 16, color: Colors.black87),
      ),
    );
  }
}
