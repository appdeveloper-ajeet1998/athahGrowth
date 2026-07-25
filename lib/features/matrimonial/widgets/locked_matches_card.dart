import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:flutter/material.dart';

class LockedMatchesCard extends StatelessWidget {
  final int requiredPercentage;
  final VoidCallback onTap;

  const LockedMatchesCard({
    super.key,
    required this.requiredPercentage,
    required this.onTap,
  });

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
            children: [

              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: AppColors.primaryGold
                      .withOpacity(.12),
                  borderRadius:
                  BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.lock_outline,
                  color: AppColors.primaryGold,
                ),
              ),

              const SizedBox(width: 14),

              const Expanded(
                child: Text(
                  "Recommended Matches",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Text(
            "Complete at least $requiredPercentage% of your profile to unlock personalized match recommendations.",
            style: TextStyle(
              color: Colors.white
                  .withOpacity(.75),
              height: 1.5,
            ),
          ),

          const SizedBox(height: 18),

          Container(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: Colors.orange
                  .withOpacity(.12),
              borderRadius:
              BorderRadius.circular(12),
            ),
            child: const Row(
              children: [

                Icon(
                  Icons.info_outline,
                  color: Colors.orange,
                  size: 18,
                ),

                SizedBox(width: 8),

                Expanded(
                  child: Text(
                    "Profiles become visible after reaching 60% completion.",
                    style: TextStyle(
                      color: Colors.orange,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton(
              onPressed: onTap,
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color:
                  AppColors.primaryGold,
                ),
                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(
                      12),
                ),
              ),
              child: const Text(
                "View Requirements",
                style: TextStyle(
                  color:
                  AppColors.primaryGold,
                  fontWeight:
                  FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}