import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/di.dart';
import '../../../../favourites/presentation/manager/favorites_cubit.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({
    super.key,
    required this.id,
  });

  final String id;

  @override
  Widget build(BuildContext context) {
    return Positioned(top: 8, left: 8,
      child: BlocBuilder<FavoritesCubit, List<String>>(
        bloc: getIt<FavoritesCubit>(),
        builder: (context, state) {
          bool isFav=state.contains(id);
          return GestureDetector(
            onTap:()=> getIt<FavoritesCubit>().fav(id: id),
            child: Icon(isFav==true?Icons.favorite :Icons.favorite_border,
                color:isFav?Colors.red:Colors.white,size: 20),
          );
        },
      ),);
  }
}