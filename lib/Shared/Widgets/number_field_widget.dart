import 'package:flutter/material.dart';

class NumberFieldWidget extends StatelessWidget {
  const NumberFieldWidget({super.key, required this.controller, this.onSaved});

  final TextEditingController controller;
  final void Function(String?)? onSaved;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      onSaved: onSaved,
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(
        hintText: "XXXXXXXXX",
        hintStyle: const TextStyle(color: Colors.grey),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Color(0xff004C9C)),
        ),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.asset(
                  "assets/Icons/Flag_of_Algeria.svg.png",
                  width: 24,
                  height: 16,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Text("+213"),
              const SizedBox(width: 12),
              Container(height: 24, width: 1, color: Colors.grey.shade400),
              const SizedBox(width: 12),
            ],
          ),
        ),
      ),
    );
  }
}
