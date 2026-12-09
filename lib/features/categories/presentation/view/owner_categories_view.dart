import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kahwa/features/categories/domain/entities/category_entity.dart';
import 'package:kahwa/features/categories/presentation/manager/category_cubit.dart';
import 'package:kahwa/features/categories/presentation/view/widgets/button_add.dart';
import 'package:kahwa/features/categories/presentation/view/widgets/category_card_widget.dart';
import '../../../../core/di.dart';
import '../../../orders/presentation/manager/order_cubit.dart';
import 'add_category_dialog.dart';
class OwnerCategoriesView extends StatefulWidget {
  const OwnerCategoriesView({super.key});
  @override
  State<OwnerCategoriesView> createState() => _OwnerCategoriesViewState();
}
class _OwnerCategoriesViewState extends State<OwnerCategoriesView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/images.png'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Color(0xB3F5ECE0), BlendMode.srcOver),
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            'Categories',
            style: TextStyle(
              color: Color(0xff302017),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: BlocProvider(
          create: (context) => getIt<CategoryCubit>()..getCategory(),
          child: BlocBuilder<CategoryCubit, CategoryState>(
            builder: (context, state) {
              if (state is CategoryFailure) {
                return Center(child: Text(state.errMessage));
              }

              if (state is! CategorySuccess) {
                return const Center(child: CircularProgressIndicator());
              }
              final orders = state.data;
              if (orders.isEmpty) {
                return const Center(
                  child: Text('No categories yet',
                      style: TextStyle(fontSize: 16, color: Colors.black54)),
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: orders.length,
                itemBuilder: (context, index) {
                  final coffee = orders[index];
                  return CategoryCardWidget(coffee: coffee, onDelete:() {
                    context
                        .read<CategoryCubit>()
                        .deleteCategory(coffee.id ?? '');
                  },);
                },
              );
            },
          ),
        ),
        floatingActionButton: ButtonAdd(icon: Icons.add),
      ),
    );
  }
}

