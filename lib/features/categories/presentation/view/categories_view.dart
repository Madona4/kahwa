import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kahwa/core/di.dart';
import 'package:kahwa/features/categories/data/data%20source/remote/firebase/category_firebase_data_source_impl.dart';
import 'package:kahwa/features/categories/data/repo/category_repo_impl.dart';
import 'package:kahwa/features/categories/domain/useCase/update_category_use_case.dart';
import 'package:kahwa/features/categories/presentation/manager/category_cubit.dart';
class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
      getIt<CategoryCubit>()
        ..getCategory(),
      child: Scaffold(
          backgroundColor: const Color(0xFFF5ECE0),
        appBar: AppBar(backgroundColor: Color(0xFFF5ECE0),scrolledUnderElevation: 0,title: const Text('Categories'),
        ),
        body: BlocBuilder<CategoryCubit, CategoryState>(
          builder: (context, state) {
            if (state is CategoryLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is CategoryFailure) {
              return Center(child: Text(state.errMessage));
            }
            if (state is CategorySuccess) {
              if (state.data.isEmpty) {
                return const Center(
                  child: Text(
                    'No categories yet',
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                );
              }
              return SizedBox(
                  height: 50,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      scrollDirection: Axis.horizontal,
                      itemCount: state.data.length,
                      itemBuilder: (context, index) =>
                          Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: const Color(0xff6f4e37),
                              borderRadius: BorderRadius.circular(22),
                            ),
                            child: Text(
                              state.data[index].name ?? '',
                              style: const TextStyle(color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                    ),
                  )
              );
            }
            return const SizedBox();
          },

        ),
      ),
    );

  }
}
