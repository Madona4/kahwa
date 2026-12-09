import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kahwa/features/Coffees/presentation/view/widgets/buttons_dialog_widget.dart';
import 'package:kahwa/features/Coffees/presentation/view/widgets/text_form_field_widget.dart';
import '../../../../../core/di.dart';
import '../../../domain/entities/coffee_entity.dart';
import '../../manager/coffee_cubit.dart';

class AddCoffeeDialog extends StatefulWidget {
  const AddCoffeeDialog({super.key});

  @override
  State<AddCoffeeDialog> createState() => _AddCoffeeDialogState();
}
class _AddCoffeeDialogState extends State<AddCoffeeDialog> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final categoryController = TextEditingController();
  final priceController = TextEditingController();
  final ratingController = TextEditingController();
  final imageController = TextEditingController();
  static const _brown = Color(0xFF6F4E37);
  static const _cream = Color(0xFFFDF8F3);
  @override
  void dispose() {
    nameController.dispose();
    categoryController.dispose();
    ratingController.dispose();
    priceController.dispose();
    imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 32),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 430),
        decoration: BoxDecoration(
          color: _cream,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.10), blurRadius: 30, offset: const Offset(0, 14),),],),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 26, 24, 20),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(height: 58, width: 58, decoration: BoxDecoration(color: _brown.withOpacity(0.08), shape: BoxShape.circle,),
                    child: const Icon(Icons.coffee_rounded, color: _brown, size: 28),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Add New Coffee',textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, letterSpacing: -0.2, color: Color(0xFF2B2118),
                  ),
                ),
                const SizedBox(height: 6),
                Text('Enter the product details', textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: _brown.withOpacity(0.55)),),
                const SizedBox(height: 22),
                TextFormFieldWidget(controller: nameController, hintText: 'Coffee Name', icon: Icons.coffee_rounded,),
                const SizedBox(height: 14),
                TextFormFieldWidget(controller: categoryController, hintText: 'Category', icon: Icons.sell_outlined,),
                const SizedBox(height: 14),
                TextFormFieldWidget(controller: priceController, hintText: 'Price', icon: Icons.attach_money_rounded,),
                const SizedBox(height: 14),
                TextFormFieldWidget(controller: ratingController, hintText: 'Rating (e.g. 4.8)', icon: Icons.star_outline_rounded,),
                const SizedBox(height: 14),
                TextFormFieldWidget(controller: imageController, hintText: 'Image URL', icon: Icons.image_outlined,),
                const SizedBox(height: 24),
                ButtonsDialogWidget(brown: _brown, formKey: formKey, nameController: nameController, categoryController: categoryController, priceController: priceController, ratingController: ratingController, imageController: imageController, cancelBtn: 'Cancel', addBtn: '+Add',),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

