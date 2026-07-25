import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerificationStatusCard extends StatelessWidget {
  final bool isVerified;
  final VoidCallback onTap;

  const VerificationStatusCard({
    super.key,
    required this.isVerified,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isVerified
                ? Colors.green.withOpacity(.25)
                : Colors.orange.withOpacity(.25),
          ),
        ),
        child: Row(
          children: [

            Container(
              height: 58,
              width: 58,
              decoration: BoxDecoration(
                color: isVerified
                    ? Colors.green.withOpacity(.12)
                    : Colors.orange.withOpacity(.12),
                borderRadius:
                BorderRadius.circular(16),
              ),
              child: Icon(
                isVerified
                    ? Icons.verified
                    : Icons.warning_amber_rounded,
                color: isVerified
                    ? Colors.green
                    : Colors.orange,
                size: 28,
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  Text(
                    isVerified
                        ? "profile_verified".tr
                        : "verification_pending".tr,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    isVerified
                        ? "your_profile_is_verified_and_trusted".tr
                        : "complete_verification".tr,
                    style: TextStyle(
                      color: Colors.white
                          .withOpacity(.7),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              Icons.arrow_forward_ios,
              color: AppColors.primaryGold,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}