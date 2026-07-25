import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:flutter/material.dart';

class MatrimonialDatePicker extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;

  const MatrimonialDatePicker({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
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

        InkWell(
          onTap: onTap,
          child: Container(
            height: 58,
            padding:
            const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius:
              BorderRadius.circular(18),
              border: Border.all(
                color: AppColors.primaryGold
                    .withOpacity(.15),
              ),
            ),
            child: Row(
              children: [

                Expanded(
                  child: Text(
                    value.isEmpty
                        ? "Select Date"
                        : value,
                    style: TextStyle(
                      color: value.isEmpty
                          ? Colors.grey
                          : Colors.white,
                    ),
                  ),
                ),

                const Icon(
                  Icons.calendar_month,
                  color:
                  AppColors.primaryGold,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),
      ],
    );
  }
}