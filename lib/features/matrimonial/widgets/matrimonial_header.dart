import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MatrimonialHeader extends StatelessWidget {
  const MatrimonialHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xff1A1D24),
            Color(0xff262B35),
          ],
        ),
        border: Border.all(
          color: AppColors.primaryGold.withOpacity(.15),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: AppColors.primaryGold
                  .withOpacity(.15),
              borderRadius:
              BorderRadius.circular(30),
            ),
            child: const Text(
              "ATHAH MATRIMONY",
              style: TextStyle(
                color: AppColors.primaryGold,
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),

          const SizedBox(height: 18),

           Text(
            "welcome_back".tr,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 8),

           Text(
            "find_your_perfect".tr,
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              height: 1.2,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            "complete_your_profile".tr,
            style: TextStyle(
              color: Colors.white.withOpacity(.75),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}