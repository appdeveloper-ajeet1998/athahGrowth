import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileBenefitsCard extends StatelessWidget {
  const ProfileBenefitsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: AppColors.primaryGold.withOpacity(.12),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [

          Row(
            children:  [

              Icon(
                Icons.workspace_premium,
                color: AppColors.primaryGold,
              ),

              SizedBox(width: 10),

              Text(
                "why_complete_profile".tr,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          _benefitItem(
            Icons.favorite,
            "get_better_match_suggesions".tr,
          ),

          _benefitItem(
            Icons.visibility,
            "higher_profile_visibility".tr,
          ),

          _benefitItem(
            Icons.verified,
            "trusted_verification_badge".tr,
          ),

          _benefitItem(
            Icons.message,
            "receive_more_intreset".tr,
          ),

          _benefitItem(
            Icons.star,
            "priority_recommendation".tr,
          ),
        ],
      ),
    );
  }

  Widget _benefitItem(
      IconData icon,
      String title,
      ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 14,
      ),
      child: Row(
        children: [

          Container(
            height: 34,
            width: 34,
            decoration: BoxDecoration(
              color: AppColors.primaryGold
                  .withOpacity(.12),
              borderRadius:
              BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              size: 18,
              color: AppColors.primaryGold,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}