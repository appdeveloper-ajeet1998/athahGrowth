import 'package:athah_growth/utils/shimmer/shimmer_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class JobShimmer extends StatelessWidget {
  const JobShimmer({super.key});

  @override
  Widget build(BuildContext context) {

    return ListView.builder(
      itemCount: 6,

      itemBuilder: (_, index) {

        return Card(
          color: const Color(
            0xff1E1F25,
          ),

          margin:
          const EdgeInsets.all(12),

          child: Padding(
            padding:
            const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                const ShimmerBox(
                  height: 18,
                  width: 180,
                ),

                const SizedBox(height: 12),

                const ShimmerBox(
                  height: 14,
                  width: 120,
                ),

                const SizedBox(height: 12),

                const ShimmerBox(
                  height: 14,
                  width: 220,
                ),

                const SizedBox(height: 20),

                ShimmerBox(
                  height: 45,
                  width:
                  MediaQuery.of(context)
                      .size
                      .width,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}