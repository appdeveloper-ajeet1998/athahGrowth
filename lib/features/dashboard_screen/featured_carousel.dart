import 'dart:async';
import 'package:flutter/material.dart';

import 'appColors.dart';


class FeaturedCarousel extends StatefulWidget {
  const FeaturedCarousel({super.key});

  @override
  State<FeaturedCarousel> createState() =>
      _FeaturedCarouselState();
}

class _FeaturedCarouselState
    extends State<FeaturedCarousel> {

  final PageController _controller =
  PageController(viewportFraction: .90);

  int currentIndex = 0;

  Timer? timer;

  final List<Map<String, String>> banners = [
    {
      "title": "Premium Matrimonial",
      "subtitle":
      "Find verified profiles with confidence",
    },
    {
      "title": "Career Opportunities",
      "subtitle":
      "Explore jobs that match your skills",
    },
    {
      "title": "Marketplace",
      "subtitle":
      "Buy & Sell with trusted members",
    },
  ];

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(
      const Duration(seconds: 4),
          (_) {
        if (!mounted) return;

        currentIndex++;

        if (currentIndex >= banners.length) {
          currentIndex = 0;
        }

        _controller.animateToPage(
          currentIndex,
          duration:
          const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        SizedBox(
          height: 210,
          child: PageView.builder(
            controller: _controller,

            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
            },

            itemCount: banners.length,

            itemBuilder: (context, index) {

              final item = banners[index];

              return Container(
                margin:
                const EdgeInsets.symmetric(
                  horizontal: 8,
                ),
                decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(26),
                  gradient:
                  AppColors.headerGradient,
                  border: Border.all(
                    color: AppColors.primaryGold
                        .withOpacity(.20),
                  ),
                  boxShadow:
                  AppColors.goldShadow,
                ),
                child: Stack(
                  children: [

                    Positioned(
                      right: -30,
                      top: -20,
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape:
                          BoxShape.circle,
                          color: AppColors
                              .primaryGold
                              .withOpacity(.08),
                        ),
                      ),
                    ),

                    Padding(
                      padding:
                      const EdgeInsets.all(
                        22,
                      ),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [

                          Container(
                            padding:
                            const EdgeInsets
                                .symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration:
                            BoxDecoration(
                              color: AppColors
                                  .primaryGold
                                  .withOpacity(
                                  .15),
                              borderRadius:
                              BorderRadius
                                  .circular(
                                  20),
                            ),
                            child: const Text(
                              "FEATURED",
                              style:
                              TextStyle(
                                color:
                                AppColors
                                    .primaryGold,
                                fontWeight:
                                FontWeight
                                    .bold,
                                fontSize:
                                11,
                              ),
                            ),
                          ),

                          const Spacer(),

                          Text(
                            item["title"]!,
                            style:
                            const TextStyle(
                              color:
                              Colors.white,
                              fontSize: 24,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),

                          const SizedBox(
                              height: 8),

                          Text(
                            item["subtitle"]!,
                            style:
                            const TextStyle(
                              color:
                              Colors.white70,
                            ),
                          ),

                          const SizedBox(
                              height: 18),

                          ElevatedButton(
                            onPressed: () {},
                            style:
                            ElevatedButton
                                .styleFrom(
                              backgroundColor:
                              AppColors
                                  .primaryGold,
                              foregroundColor:
                              Colors.black,
                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius
                                    .circular(
                                    14),
                              ),
                            ),
                            child: const Text(
                              "Explore Now",
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 16),

        Row(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: List.generate(
            banners.length,
                (index) {
              return AnimatedContainer(
                duration:
                const Duration(
                  milliseconds: 300,
                ),
                margin:
                const EdgeInsets.symmetric(
                  horizontal: 4,
                ),
                height: 8,
                width:
                currentIndex == index
                    ? 28
                    : 8,
                decoration: BoxDecoration(
                  color:
                  currentIndex == index
                      ? AppColors
                      .primaryGold
                      : Colors.grey,
                  borderRadius:
                  BorderRadius.circular(
                      20),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}