import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di.dart';
import '../../../Coffees/presentation/manager/coffee_cubit.dart';
import '../manager/favorites_cubit.dart';
class FavouritesView extends StatefulWidget {
  const FavouritesView({super.key});
  @override
  State<FavouritesView> createState() => _FavouritesViewState();
}
class _FavouritesViewState extends State<FavouritesView> {
  @override
  void initState() {
    super.initState();
    getIt<CoffeeCubit>().getCoffee();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5ECE0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5ECE0),
        elevation: 0,
        title: const Text('Favourites', style: TextStyle(color: Color(0xff302017))),
      ),
      body: BlocBuilder<CoffeeCubit, CoffeeState>(
        bloc: getIt<CoffeeCubit>(),
        builder: (context, state) {
          if (state is CoffeeFailure) {
            return Center(child: Text(state.errMessage));
          }
          if (state is! CoffeeSuccess) {
            return const Center(child: CircularProgressIndicator());
          }
          return BlocBuilder<FavoritesCubit, List<String>>(
            bloc: getIt<FavoritesCubit>(),
            builder: (context, ids) {
              final favs = state.data.where((e) => ids.contains(e.id)).toList();
              if (favs.isEmpty) {
                return const Center(
                  child:
                      Text('No favourites yet',
                          style: TextStyle(fontSize: 16, color: Colors.brown),),

                    
                  
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: favs.length,
                itemBuilder: (context, index) {
                  final coffee = favs[index];
                  return Dismissible(
                    key: ValueKey(coffee.id),
                    onDismissed: ((direction) {
                      getIt<FavoritesCubit>().fav(id: coffee.id??"");
                    }),
                    child: Container(margin: const EdgeInsets.symmetric(vertical: 6), padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),),
                      child: Row(
                        children: [
                          ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.network(coffee.imageUrl ?? '', width: 60, height: 60, fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              coffee.name ?? '',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xff302017)),
                            ),
                          ),
                          Text('${coffee.price ?? 0} EGP',
                              style: const TextStyle(color: Color(0xff6f4e37))),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
