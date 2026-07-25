import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:flutter/material.dart';

class MatrimonialDropdown extends StatelessWidget {
  final String label;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const MatrimonialDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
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

        DropdownButtonFormField<String>(
          value: value,
          dropdownColor: AppColors.card,

          style: const TextStyle(
            color: Colors.white,
          ),

          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.card,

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
              ),
            ),
          ),

          items: items.map((e) {
            return DropdownMenuItem(
              value: e,
              child: Text(e),
            );
          }).toList(),

          onChanged: onChanged,
        ),

        const SizedBox(height: 16),
      ],
    );
  }
}