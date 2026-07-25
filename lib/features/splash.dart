import 'dart:async';
import 'package:athah_growth/utils/route_name.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _loadingController;

  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    _loadingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: Curves.easeOutBack,
      ),
    );

    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(_logoController);

    _logoController.forward();

    Timer(const Duration(seconds: 5), () {
      _checkLoginStatus();
      // Navigate to Login/Home Screen
      // Navigator.pushReplacement(...);
    });
  }

  Future<void> _checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token'); // Check if token exists
    String? role = prefs.getString('role'); // Check if token exists


   // Get.toNamed(RouteName.welcomeScreen);// Simulate splash delay
    if (token != null && token.isNotEmpty) {
      if(role=="sales_executive"){
        Get.offAllNamed(RouteName.salesManagerScreen);
      }else{
        Get.offAllNamed(RouteName.dashboardScreen);
      }

    } else {
      // User is not logged in, navigate to LoginScreen
      Get.offAllNamed(RouteName.welcomeScreen);
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    _loadingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF000000),
              Color(0xFF121212),
              Color(0xFF2A1F0A),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(),

              /// LOGO
              AnimatedBuilder(
                animation: _logoController,
                builder: (context, child) {
                  return FadeTransition(
                    opacity: _fadeAnimation,
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFFD4AF37,
                              ).withOpacity(0.6),
                              blurRadius: 45,
                              spreadRadius: 10,
                            ),
                          ],
                        ),
                        child: Image.asset(
                          "images/logo.png",
                          width: 240,
                          height: 240,
                        ),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),

              /// APP NAME
              FadeTransition(
                opacity: _fadeAnimation,
                child: Text(
                  "ATHAH GROWTH",
                  style: GoogleFonts.poppins(
                    color: const Color(0xFFD4AF37),
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              FadeTransition(
                opacity: _fadeAnimation,
                child: Text(
                  "Connect • Grow • Prosper",
                  style: GoogleFonts.poppins(
                    color: Colors.white70,
                    fontSize: 15,
                    letterSpacing: 1,
                  ),
                ),
              ),

              const Spacer(),

              /// LOADING BAR
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 70),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    height: 5,
                    color: Colors.white12,
                    child: AnimatedBuilder(
                      animation: _loadingController,
                      builder: (context, child) {
                        return Align(
                          alignment: Alignment(
                            (_loadingController.value * 2) - 1,
                            0,
                          ),
                          child: Container(
                            width: 100,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFFF7D774),
                                  Color(0xFFD4AF37),
                                  Color(0xFFB8860B),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "Loading...",
                style: GoogleFonts.poppins(
                  color: Colors.white60,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}