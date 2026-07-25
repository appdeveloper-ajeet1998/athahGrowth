import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:flutter/material.dart';

class ProfileSectionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool completed;
  final VoidCallback onTap;

  const ProfileSectionTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.completed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: completed
                ? Colors.green.withOpacity(.3)
                : AppColors.primaryGold
                .withOpacity(.12),
          ),
        ),
        child: Row(
          children: [

            Container(
              height: 52,
              width: 52,
              decoration: BoxDecoration(
                color: AppColors.primaryGold
                    .withOpacity(.12),
                borderRadius:
                BorderRadius.circular(14),
              ),
              child: Icon(
                icon,
                color: AppColors.primaryGold,
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight:
                      FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white
                          .withOpacity(.65),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            completed
                ? Container(
              padding:
              const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color:
                Colors.green.withOpacity(
                  .15,
                ),
                borderRadius:
                BorderRadius.circular(
                    20),
              ),
              child: const Text(
                "Completed",
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 12,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            )
                : const Icon(
              Icons.arrow_forward_ios,
              color:
              AppColors.primaryGold,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}