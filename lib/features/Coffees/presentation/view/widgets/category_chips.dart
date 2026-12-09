import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kahwa/features/Coffees/presentation/manager/coffee_cubit.dart';
import '../../../../categories/presentation/manager/category_cubit.dart';
class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryCubit, CategoryState>(
      builder: (context, state) {
        if (state is CategorySuccess) {
          return SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: state.data.length,
              itemBuilder: (context, index) => GestureDetector(
                onTap: () {
                  context.read<CoffeeCubit>().filterByCategory(state.data[index].name??'');
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xff6f4e37),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Text(
                    state.data[index].name ?? '',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),),),),
          );
        }
        return const SizedBox(height: 50);
      },
    );
  }
}