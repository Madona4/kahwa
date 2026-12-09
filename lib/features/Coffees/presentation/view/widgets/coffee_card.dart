import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kahwa/core/di.dart';
import 'package:kahwa/features/Coffees/domain/entities/coffee_entity.dart';
import 'package:kahwa/features/Coffees/presentation/manager/coffee_cubit.dart';
import 'package:kahwa/features/Coffees/presentation/view/widgets/favorite_button.dart';
import 'package:kahwa/features/favourites/presentation/manager/favorites_cubit.dart';
import 'package:kahwa/features/orders/presentation/manager/cart_cubit.dart';
class CoffeeCard extends StatelessWidget {
  final String name;final double price;final String category;final String id;final String imageUrl;final VoidCallback onAdd;final bool isOwner;
  const CoffeeCard({
    super.key, required this.name, required this.price, required this.category, required this.id,
    required this.imageUrl, required this.onAdd, this.isOwner=false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                Container(width: double.infinity, decoration: BoxDecoration(color: const Color(0xffe9d8c8), borderRadius: BorderRadius.circular(18),),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: CachedNetworkImage(imageUrl: imageUrl, width: double.infinity, height: double.infinity, fit: BoxFit.cover,
                      placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                      errorWidget: (context, url, error) =>
                      const Icon(Icons.coffee, size: 56, color: Color(0xff6f4e37)),),)),
                FavoriteButton(id: id),
        if (isOwner)
    Positioned(top: 8, right: 8,
      child: GestureDetector(
          onTap: () =>getIt<CoffeeCubit>().deleteCoffee(id),
      child: Container(padding: const EdgeInsets.all(4), decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle,),
        child: const Icon(
          Icons.delete_outline, color: Color(0xff6f4e37), size: 20,),),),),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xff302017))),
          Text(category, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: Colors.brown.shade400)),
          const SizedBox(height: 6),
          Row(
            children: [
              Text('${price.toStringAsFixed(0)} EGP', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xff302017))),
              const Spacer(),
              GestureDetector(
                onTap: (){
                 onAdd();
                },
                child: Container(padding: const EdgeInsets.all(4), decoration: BoxDecoration(color: const Color(0xff302017), borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 18),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

