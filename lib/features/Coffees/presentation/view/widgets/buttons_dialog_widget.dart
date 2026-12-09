import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../../core/di.dart';
import '../../../domain/entities/coffee_entity.dart';
import '../../manager/coffee_cubit.dart';
class ButtonsDialogWidget extends StatelessWidget {
  const ButtonsDialogWidget({
    super.key,
    required this._brown, required this.formKey, required this.nameController, required this.categoryController, required this.priceController,
    required this.ratingController, required this.imageController, required this.cancelBtn, required this.addBtn,
  });

  final Color _brown;
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController categoryController;
  final TextEditingController priceController;
  final TextEditingController ratingController;
  final TextEditingController imageController;
  final String cancelBtn;
  final String addBtn;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: OutlinedButton.styleFrom(foregroundColor: _brown, side: BorderSide(color: _brown.withOpacity(0.25)), minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14),),),
            child:  Text(cancelBtn, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              if (!formKey.currentState!.validate()) return;
              getIt<CoffeeCubit>().addCoffee(CoffeeEntity(
                name: nameController.text.trim(),
                category: categoryController.text.trim(),
                price: double.tryParse(priceController.text.trim()) ?? 0,
                rating: double.tryParse(ratingController.text.trim()) ?? 0,
                imageUrl: imageController.text.trim(),
              ));
              Navigator.of(context).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _brown,
              foregroundColor: Colors.white,
              elevation: 0,
              minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child:  Text(
              addBtn,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ],
    );
  }
}
