import 'dart:async';
import 'package:athah_growth/features/core/controller/onBoardingController.dart';
import 'package:athah_growth/utils/approutes.dart';
import 'package:athah_growth/utils/route_name.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'core/model/onboarding_model.dart';


class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() =>
      _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {

  final PageController _controller =
  PageController();

  OnBoardingController onBoardingController=Get.put(OnBoardingController());

  int currentPage = 0;

  Timer? timer;



  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(
      const Duration(seconds: 4),
          (timer) {
        if (currentPage < onBoardingController.welcomeList.length - 1) {
          currentPage++;

          _controller.animateToPage(
            currentPage,
            duration:
            const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        }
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

    return Scaffold(
      body: Stack(
        children: [

          Obx((){

            return  PageView.builder(
              controller: _controller,

              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },

              itemCount: onBoardingController.welcomeList.length,

              itemBuilder: (context, index) {

                final item = onBoardingController.welcomeList[index];

                return Stack(
                  fit: StackFit.expand,
                  children: [

                    Image.network(
                      item.imageUrl.toString(),
                      fit: BoxFit.cover,
                    ),

                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(.2),
                            Colors.black.withOpacity(.8),
                          ],
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(24),

                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          const Spacer(),

                          Text(
                            item.title.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Text(
                            item.description.toString(),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 120),
                        ],
                      ),
                    ),
                  ],
                );
              },
            );
          }),
          /// Pages


          /// Skip
          Positioned(
            top: 60,
            right: 20,
            child: TextButton(
              onPressed: () {
                Get.toNamed(RouteName.loginScreen);
                // Navigate Login
              },
              child:  Text(
                "skip".tr,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),
          ),

          /// Bottom Controls
          Positioned(
            bottom: 50,
            left: 20,
            right: 20,

            child: Row(
              children: [

                /// Indicator
                Row(
                  children: List.generate(
                    onBoardingController.welcomeList.length,
                        (index) {
                      return AnimatedContainer(
                        duration:
                        const Duration(milliseconds: 300),
                        margin:
                        const EdgeInsets.only(right: 8),

                        height: 8,

                        width: currentPage == index
                            ? 24
                            : 8,

                        decoration: BoxDecoration(
                          color: currentPage == index
                              ? const Color(0xFFD4AF37)
                              : Colors.white38,

                          borderRadius:
                          BorderRadius.circular(20),
                        ),
                      );
                    },
                  ),
                ),

                const Spacer(),

                ElevatedButton(
                  onPressed: () {

                    if (currentPage ==
                        onBoardingController.welcomeList.length - 1) {
                      Get.toNamed(RouteName.loginScreen);

                      // Navigate Login
                    } else {

                      _controller.nextPage(
                        duration:
                        const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    }
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    const Color(0xFFD4AF37),

                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                  ),

                  child: Text(
                    currentPage ==
                        onBoardingController.welcomeList.length - 1
                        ? "get_started".tr
                        : "next".tr,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}