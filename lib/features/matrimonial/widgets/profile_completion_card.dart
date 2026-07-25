import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileCompletionCard extends StatelessWidget {
  final double progress;
  final int completedSections;
  final int totalSections;
  final VoidCallback onContinue;

  const ProfileCompletionCard({
    super.key,
    required this.progress,
    required this.completedSections,
    required this.totalSections,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {

    final percentage =
    (progress ).toInt();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius:
        BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.primaryGold
              .withOpacity(.15),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              const Icon(
                Icons.trending_up,
                color:
                AppColors.primaryGold,
              ),

              const SizedBox(width: 10),

               Text(
                "profile_strength".tr,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const Spacer(),

              Text(
                "$percentage%",
                style: const TextStyle(
                  color:
                  AppColors.primaryGold,
                  fontSize: 24,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          ClipRRect(
            borderRadius:
            BorderRadius.circular(20),
            child:
            LinearProgressIndicator(
              value: progress/100,
              minHeight: 10,
              backgroundColor:
              Colors.white12,
              valueColor:
              const AlwaysStoppedAnimation(
                AppColors.primaryGold,
              ),
            ),
          ),

          const SizedBox(height: 15),

          Text(
            "$completedSections of $totalSections sections completed",
            style: TextStyle(
              color:
              Colors.white.withOpacity(
                .75,
              ),
            ),
          ),

          const SizedBox(height: 20),

          /*SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: onContinue,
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
              child:  Text(
                "Continue Setup",
                style: TextStyle(
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),
          ),*/
        ],
      ),
    );
  }
}