import 'package:flutter/cupertino.dart';
import 'package:lottie/lottie.dart';

class AppLoader extends StatelessWidget {
  const AppLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 110,
        width: 110,

        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: const Color(0xffD4AF37)
                  .withOpacity(.25),
              blurRadius: 35,
              spreadRadius: 5,
            ),
          ],
        ),

        child: Lottie.asset(
          "images/loader.json",
        ),
      ),
    );
  }
}