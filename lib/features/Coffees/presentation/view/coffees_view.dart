import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kahwa/core/di.dart';
import 'package:kahwa/features/Coffees/presentation/manager/coffee_cubit.dart';
import 'package:kahwa/features/Coffees/presentation/view/widgets/add_coffee_dialog.dart';
import 'package:kahwa/features/Coffees/presentation/view/widgets/category_chips.dart';
import 'package:kahwa/features/Coffees/presentation/view/widgets/coffee_list.dart';
import 'package:kahwa/features/Coffees/presentation/view/widgets/search_field.dart';

import '../../../categories/presentation/manager/category_cubit.dart';
import '../../../favourites/presentation/view/favourites_view.dart';
import '../../../orders/domain/entities/cart_entity.dart';
import '../../../orders/presentation/manager/cart_cubit.dart';
import '../../../orders/presentation/view/order_view.dart';

class CoffeesView extends StatelessWidget {
  const CoffeesView({super.key,this.isOwner=false});
  final bool isOwner;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<CoffeeCubit>()..getCoffee()),
        BlocProvider.value(value: getIt<CategoryCubit>()..getCategory()),
      ],
      child: Scaffold(
        floatingActionButton: isOwner
            ? FloatingActionButton(
          backgroundColor: Colors.brown,
          foregroundColor: Colors.white,
          onPressed: () {
            showDialog(
              context: context,
              builder: (_) => const AddCoffeeDialog(),
            );
          },
          child: const Icon(Icons.add, size: 32),
        )
            : null,

        backgroundColor: const Color(0xFFF5ECE0),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children:  [
                BlocBuilder<CartCubit, List<CartEntity>>(
                  bloc: getIt<CartCubit>(),
                  builder: (context, items) => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) =>  OrderView())),
                        child: Row(children: [const Icon(Icons.shopping_cart_outlined), Text(items.length.toString())]),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FavouritesView())),
                        child: const Icon(Icons.favorite_border, color: Color(0xff6f4e37)),
                      ),
                    ],
                  ),
                ),

                Text('Good Morning', style: TextStyle(color: Colors.brown)),
                SizedBox(height: 4),
                Text('Find your perfect coffee',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xff302017))),
                SizedBox(height: 16),
                SearchField(),
                SizedBox(height: 16),
                CategoryChips(),
                SizedBox(height: 16),
                Text('Popular Coffee',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xff302017))),
                SizedBox(height: 12),
                Expanded(child: CoffeeList(isOwner: isOwner,)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}