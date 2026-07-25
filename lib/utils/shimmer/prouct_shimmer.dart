import 'package:athah_growth/utils/shimmer/shimmer_box.dart';
import 'package:flutter/cupertino.dart';

class ProductShimmer
    extends StatelessWidget {

  const ProductShimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return GridView.builder(
      padding:
      const EdgeInsets.all(16),

      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),

      itemCount: 6,

      itemBuilder: (_, index) {

        return Column(
          children: [

            const Expanded(
              child: ShimmerBox(
                height: double.infinity,
                width: double.infinity,
              ),
            ),

            const SizedBox(height: 10),

            const ShimmerBox(
              height: 14,
              width: 100,
            ),
          ],
        );
      },
    );
  }
}