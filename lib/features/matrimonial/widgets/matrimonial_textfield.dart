import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:flutter/material.dart';

class MatrimonialTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType keyboardType;

  const MatrimonialTextField({
    super.key,
    required this.label,
    required this.controller,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [

        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 8),

        TextFormField(
          controller: controller,
          keyboardType: keyboardType,

          style: const TextStyle(
            color: Colors.white,
          ),

          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.card,

            hintText: "Enter $label",

            hintStyle: const TextStyle(
              color: Colors.grey,
            ),

            border: OutlineInputBorder(
              borderRadius:
              BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),

            enabledBorder:
            OutlineInputBorder(
              borderRadius:
              BorderRadius.circular(18),
              borderSide: BorderSide(
                color: AppColors.primaryGold
                    .withOpacity(.15),
              ),
            ),

            focusedBorder:
            OutlineInputBorder(
              borderRadius:
              BorderRadius.circular(18),
              borderSide: const BorderSide(
                color:
                AppColors.primaryGold,
                width: 1.5,
              ),
            ),
          ),
        ),

        const SizedBox(height: 16),
      ],
    );
  }
}