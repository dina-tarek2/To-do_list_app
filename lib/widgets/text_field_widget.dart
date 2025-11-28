import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.controller,
    this.textAlignVertical,
    this.expand,
    this.maxLines = 1,
    this.readOnly,
    this.onTap,
    this.suffix,
    required this.label,
    this.isRequired = true,
  });

  final TextEditingController controller;
  final String label; // النص اللي هيطلع فوق
  final bool? expand;
  final TextAlignVertical? textAlignVertical;
  final int? maxLines;
  final bool? readOnly;
  final VoidCallback? onTap;
  final Widget? suffix;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      textAlignVertical: textAlignVertical,
      expands: expand ?? false,
      readOnly: readOnly ?? false,
      onTap: onTap,
      validator: (value) {
        //if field is required
        if (isRequired && (value == null || value.trim().isEmpty)) {
          return '$label is required';
        }
        return null; // this line is important
      },
      style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w900),

      decoration: InputDecoration(
        labelText: isRequired ? '$label *' : label, 
        suffix: suffix,

      //this that makes label jump up on box
        floatingLabelBehavior: FloatingLabelBehavior.auto,

        labelStyle: const TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.w600,
        ),
        floatingLabelStyle: const TextStyle(
          color: Colors.grey,  
          fontWeight: FontWeight.bold,
        ),

        border: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ), // adds a visible border
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
      ),
    );
  }
}
