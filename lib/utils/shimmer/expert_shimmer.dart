import 'package:athah_growth/utils/shimmer/shimmer_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ExpertShimmer
    extends StatelessWidget {

  const ExpertShimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return ListView.builder(
      itemCount: 6,

      itemBuilder: (_, index) {

        return ListTile(
          leading: const ShimmerBox(
            height: 60,
            width: 60,
            borderRadius:
            BorderRadius.all(
              Radius.circular(30),
            ),
          ),

          title: const ShimmerBox(
            height: 14,
            width: 120,
          ),

          subtitle: const Padding(
            padding:
            EdgeInsets.only(top: 8),
            child: ShimmerBox(
              height: 12,
              width: 180,
            ),
          ),
        );
      },
    );
  }
}