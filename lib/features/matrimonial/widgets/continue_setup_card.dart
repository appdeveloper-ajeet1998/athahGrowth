import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:flutter/material.dart';


class ContinueSetupCard extends StatelessWidget {
  final String nextSection;
  final VoidCallback onContinue;

  const ContinueSetupCard({
    super.key,
    required this.nextSection,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.primaryGold
              .withOpacity(.15),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [

          const Text(
            "Next Step",
            style: TextStyle(
              color: AppColors.primaryGold,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            nextSection,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            "Complete this section to improve your profile strength.",
            style: TextStyle(
              color: Colors.white.withOpacity(.7),
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton.icon(
              onPressed: onContinue,
              icon: const Icon(
                Icons.arrow_forward,
              ),
              label: const Text(
                "Continue Setup",
                style: TextStyle(
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                AppColors.primaryGold,
                foregroundColor:
                Colors.black,
                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(
                      14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}