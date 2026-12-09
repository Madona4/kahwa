import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TextFormFieldWidget extends StatelessWidget {
  const TextFormFieldWidget({
    super.key,
    required this.controller,
    required this.hintText,
    required this.icon,
  });

  final TextEditingController controller;
  final String hintText;
  final IconData icon;


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller:controller,
      validator: (value){
        if(value==null ||value.trim().isEmpty){
          return 'the field required';
        }
        return null;
      },
      decoration:InputDecoration(
          hintText: hintText,
          border: OutlineInputBorder(

            borderRadius: BorderRadius.circular(12),

          ),
          prefixIcon: Icon(icon,color: Colors.brown.shade400,)
      ) ,


    );
  }
}
