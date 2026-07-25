import 'package:flutter/material.dart';

class ProductVideoCard extends StatelessWidget {

  final String? videoUrl;
  final String? thumbnail;
  final VoidCallback onTap;

  const ProductVideoCard({
    super.key,
    required this.videoUrl,
    required this.thumbnail,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: onTap,

      child: Container(

        height: 220,
        width: double.infinity,

        decoration: BoxDecoration(

          color: const Color(0xff1E1F25),

          borderRadius: BorderRadius.circular(20),

          border: Border.all(
            color: const Color(0xffD4AF37),
          ),

        ),

        child: Stack(

          alignment: Alignment.center,

          children: [

            ClipRRect(

              borderRadius: BorderRadius.circular(20),

              child: Image.network(

                thumbnail.toString(),

                fit: BoxFit.cover,

                width: double.infinity,

                height: double.infinity,

              ),

            ),

            Container(

              decoration: BoxDecoration(

                color: Colors.black.withOpacity(.45),

                borderRadius: BorderRadius.circular(20),

              ),

            ),

            Container(

              height: 75,
              width: 75,

              decoration: BoxDecoration(

                color: const Color(0xffD4AF37),

                shape: BoxShape.circle,

                boxShadow: [

                  BoxShadow(

                    color: const Color(0xffD4AF37).withOpacity(.45),

                    blurRadius: 20,

                  )

                ],

              ),

              child: const Icon(

                Icons.play_arrow,

                size: 45,

                color: Colors.black,

              ),

            ),

          /*  Positioned(

              bottom: 15,

              child: Text(

                videoUrl == null || videoUrl!.isEmpty
                    ? "Sample Video"
                    : videoUrl.toString(),

                style: const TextStyle(

                  color: Colors.white,

                  fontWeight: FontWeight.bold,

                  fontSize: 16,

                ),

              ),

            )*/

          ],

        ),

      ),

    );

  }

}