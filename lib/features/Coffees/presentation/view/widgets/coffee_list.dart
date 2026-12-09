import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/di.dart';
import '../../../../orders/presentation/manager/cart_cubit.dart';
import '../../manager/coffee_cubit.dart';
import 'coffee_card.dart';

class CoffeeList extends StatelessWidget {
  const CoffeeList({super.key, this.isOwner=false});
  final bool isOwner;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoffeeCubit, CoffeeState>(
      builder: (context, state) {
        if (state is CoffeeSuccess) {
          if (state.data.isEmpty) {
            return const Center(
              child: Text('No coffee yet',
                  style: TextStyle(fontSize: 16, color: Colors.black54)),
            );
          }

          return GridView.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: state.data.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.78,
            ),
            itemBuilder: (context, index) {
              return CoffeeCard(
                id: state.data[index].id ?? '',
                name: state.data[index].name ?? 'No name',
                price: state.data[index].price ?? 0,
                category: state.data[index].category ?? 'No Category',
                isOwner: isOwner,
                imageUrl: state.data[index].imageUrl??'no image', onAdd: () {
                getIt<CartCubit>().addItem(
                  id: state.data[index].id ?? '',
                  name: state.data[index].name ?? '',
                  price: state.data[index].price ?? 0,
                  imageUrl: state.data[index].imageUrl ?? '',

                );
              },
              );
            },
          );
        } else if (state is CoffeeFailure) {
          return Center(child: Text(state.errMessage));
        } else {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xff6f4e37)),
          );
        }
      },
    );
  }
}