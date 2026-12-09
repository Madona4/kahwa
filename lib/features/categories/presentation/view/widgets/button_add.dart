import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../core/di.dart';
import '../../manager/category_cubit.dart';
import '../add_category_dialog.dart';

class ButtonAdd extends StatelessWidget {
  const ButtonAdd({
    super.key, required this.icon,
  });
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (btnContext) {
        return FloatingActionButton(
          backgroundColor: Colors.brown,
          foregroundColor: Colors.white,
          onPressed: () {
            final cubit = getIt<CategoryCubit>();
            showDialog(
              context: btnContext,
              builder: (BuildContext context) {
                return AddCategoryDialog(cubit: cubit);
              },
            );
          },
          child:  Icon(icon, size: 32),
        );
      },
    );
  }
}

