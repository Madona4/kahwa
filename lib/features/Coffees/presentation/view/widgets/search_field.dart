import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../manager/coffee_cubit.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xffe9d8c8)),
      ),
      child: TextField(
        onChanged: (value) {
          context.read<CoffeeCubit>().searchCoffee(value);
        },
        style: const TextStyle(color: Color(0xff302017)),
        decoration: const InputDecoration(
          hintText: 'Search coffee...',
          hintStyle: TextStyle(color: Colors.brown),
          icon: Icon(Icons.search, color: Color(0xff6f4e37)),
          border: InputBorder.none,
        ),
      ),
    );
  }
}