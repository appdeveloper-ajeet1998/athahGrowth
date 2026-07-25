import 'package:flutter/material.dart';

import 'appColors.dart';


class EliteMembershipCard extends StatelessWidget {
  final VoidCallback onUpgrade;

  const EliteMembershipCard({
    super.key,
    required this.onUpgrade,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 270,
      margin: const EdgeInsets.symmetric(
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: AppColors.premiumGradient,
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryGold
                .withOpacity(.25),
            blurRadius: 25,
            spreadRadius: 1,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [

          /// Decorative Circle
          Positioned(
            top: -40,
            right: -30,
            child: Container(
              height: 130,
              width: 130,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white
                    .withOpacity(.08),
              ),
            ),
          ),

          Positioned(
            bottom: -50,
            left: -30,
            child: Container(
              height: 140,
              width: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black
                    .withOpacity(.08),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                /// Top Row
                Row(
                  children: [

                    Container(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black
                            .withOpacity(.15),
                        borderRadius:
                        BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize:
                        MainAxisSize.min,
                        children: [

                          Icon(
                            Icons.workspace_premium,
                            color: Colors.white,
                            size: 16,
                          ),

                          SizedBox(width: 6),

                          Text(
                            "ATHAH ELITE",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:
                              FontWeight.w700,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    const Icon(
                      Icons.star_rounded,
                      color: Colors.white,
                      size: 30,
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                const Text(
                  "Unlock Premium\nBenefits",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight:
                    FontWeight.bold,
                    height: 1.2,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Access exclusive services, priority support and advanced features.",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),

                const Spacer(),

                Row(
                  children: [

                    Expanded(
                      child: ElevatedButton(
                        onPressed: onUpgrade,
                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor:
                          Colors.black,
                          foregroundColor:
                          Colors.white,
                          elevation: 0,
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius
                                .circular(14),
                          ),
                        ),
                        child: const Text(
                          "Upgrade Now",
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: Colors.white
                            .withOpacity(.18),
                        borderRadius:
                        BorderRadius.circular(
                            14),
                      ),
                      child: const Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}