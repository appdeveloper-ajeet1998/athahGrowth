import 'package:athah_growth/features/core/controller/marketPlaceControler/marketPlaceController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/model/category_wise_productResponse/productResponse.dart';


class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key});

  @override
  State<MarketplaceScreen> createState() =>
      _MarketplaceScreenState();
}

class _MarketplaceScreenState
    extends State<MarketplaceScreen> {

  final MarketplaceController controller =
  Get.put(MarketplaceController());

  @override
  void initState() {
    super.initState();

    controller.getCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff121212),
      body: Column(
        children: [
          Padding(
            padding:
            const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                Row(
                  children: [

                    const Expanded(
                      child: Text(
                        "Marketplace",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                      Spacer(),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.tune,
                          color: Color(0xffD4AF37),
                        ),
                      ),


                  ],
                ),



                SizedBox(height: 15,),
                Container(
                  height: 52,

                  decoration:
                  BoxDecoration(
                    color:
                    const Color(
                        0xff1E1F25),

                    borderRadius:
                    BorderRadius.circular(
                        18),
                  ),

                  child: const TextField(
                    textAlignVertical: TextAlignVertical.center,
                    style: TextStyle(
                      color:
                      Colors.white,
                    ),

                    decoration:
                    InputDecoration(
                      border:
                      InputBorder
                          .none,

                      prefixIcon:
                      Icon(
                        Icons.search,
                        color: Colors
                            .white60,
                      ),

                      hintText:
                      "Search products...",

                      hintStyle:
                      TextStyle(
                        color: Colors
                            .white54,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          buildCategorySection(),

          const SizedBox(height: 20),

          Expanded(
            child: Obx(() {

              final isAll =
                  controller.selectedCategoryId.value.isEmpty;

              return Row(

                children: [

                  Visibility(

                    visible: !isAll,

                    maintainState: true,
                    maintainAnimation: true,

                    child: SizedBox(

                      width: 90,

                      child: buildSubCategorySection(),

                    ),

                  ),

                  Expanded(
                    child: buildProductGrid(),

                  ),

                ],

              );

            }),
          )

        ],

      ),

    );
  }

  Widget buildSearchBar() {
    return Padding(

      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),

      child: Container(

        height: 55,

        decoration: BoxDecoration(

          color: const Color(0xff1E1F25),

          borderRadius: BorderRadius.circular(18),

        ),

        child: TextField(

          style: const TextStyle(
            color: Colors.white,
          ),

          decoration: const InputDecoration(

            border: InputBorder.none,

            prefixIcon: Icon(
              Icons.search,
              color: Color(0xffD4AF37),
            ),

            hintText: "Search Products",

            hintStyle: TextStyle(
              color: Colors.white54,
            ),

          ),

        ),

      ),

    );
  }

  Widget buildCategorySection() {
    return SizedBox(

      height: 105,

      child: Obx(() {
        return ListView.builder(

          scrollDirection: Axis.horizontal,

          padding: const EdgeInsets.symmetric(
            horizontal: 15,
          ),

          itemCount: controller.categories.length,

          itemBuilder: (_, index) {
            final category =
            controller.categories[index];

            final bool selected =
                controller.selectedCategoryId.value ==
                    category.id;

            return GestureDetector(

              onTap: () {
                controller.selectCategory(
                  category.id!,
                );
              },

              child: AnimatedContainer(

                duration:
                const Duration(milliseconds: 250),

                width: 85,

                margin:
                const EdgeInsets.only(right: 12),

                decoration: BoxDecoration(

                  color: selected
                      ? const Color(0xffD4AF37)
                      : const Color(0xff1E1F25),

                  borderRadius:
                  BorderRadius.circular(18),

                  border: Border.all(

                    color: selected
                        ? const Color(0xffD4AF37)
                        : Colors.white12,

                  ),

                  boxShadow: [

                    if (selected)

                      BoxShadow(

                        color: const Color(0xffD4AF37)
                            .withOpacity(.30),

                        blurRadius: 15,

                      )

                  ],

                ),

                child: Column(

                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [

                    CircleAvatar(

                      radius: 22,

                      backgroundColor: Colors.white,

                      backgroundImage: NetworkImage(
                        category.icon!,
                      ),

                    ),

                    const SizedBox(height: 10),

                    Padding(

                      padding:
                      const EdgeInsets.symmetric(
                          horizontal: 4),

                      child: Text(

                        category.name!,

                        textAlign: TextAlign.center,

                        maxLines: 2,

                        overflow: TextOverflow.ellipsis,

                        style: TextStyle(

                          color: selected
                              ? Colors.black
                              : Colors.white,

                          fontWeight:
                          FontWeight.bold,

                          fontSize: 12,

                        ),

                      ),

                    )

                  ],

                ),

              ),

            );
          },

        );
      }),

    );
  }

  Widget buildSubCategorySection() {
    return Container(



      margin: const EdgeInsets.only(
        left: 8,
        bottom: 8,
      ),

      decoration: BoxDecoration(

        color: const Color(0xff181818),

        borderRadius: BorderRadius.circular(20),

      ),

      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(
          vertical: 10,
        ),

        itemCount: controller.subCategories.length,

        itemBuilder: (_, index) {
          final subCategory =
          controller.subCategories[index];

          final bool selected =
              controller.selectedSubCategoryId.value ==
                  subCategory.id;

          return GestureDetector(

            onTap: () {
              controller.selectSubCategory(
                subCategory.id!,
              );
            },

            child: AnimatedContainer(

              duration:
              const Duration(milliseconds: 250),

              margin: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 5,
              ),

              padding: const EdgeInsets.symmetric(
                vertical: 10,
              ),

              decoration: BoxDecoration(

                color: selected
                    ? const Color(0xffD4AF37)
                    : Colors.transparent,

                borderRadius:
                BorderRadius.circular(16),

                border: Border.all(

                  color: selected
                      ? const Color(0xffD4AF37)
                      : Colors.white10,

                ),

              ),

              child: Column(

                children: [

                  CircleAvatar(

                    radius: 22,

                    backgroundColor: Colors.white,

                    backgroundImage: NetworkImage(
                      subCategory.icon!,
                    ),

                  ),

                  const SizedBox(height: 8),

                  Padding(

                    padding:
                    const EdgeInsets.symmetric(
                        horizontal: 4),

                    child: Text(

                      subCategory.name!,

                      textAlign: TextAlign.center,

                      maxLines: 2,

                      overflow:
                      TextOverflow.ellipsis,

                      style: TextStyle(

                        color: selected
                            ? Colors.black
                            : Colors.white,

                        fontWeight:
                        FontWeight.bold,

                        fontSize: 11,

                      ),

                    ),

                  )

                ],

              ),

            ),

          );
        },

      )

    );
  }

  Widget buildProductGrid() {
    return  GridView.builder(

      padding: const EdgeInsets.only(
        left: 10,
        right: 12,
        bottom: 12,
      ),

      itemCount: controller.products.length,

      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(

        crossAxisCount: 2,

        mainAxisSpacing: 12,

        crossAxisSpacing: 12,

        childAspectRatio: .63,

      ),

      itemBuilder: (_, index) {
        final product =
        controller.products[index];

        return productCard(product);
      },

    );
  }

  Widget productCard(Product product) {
    return GestureDetector(

      onTap: () {

        /// Product Details

      },

      child: Container(

        decoration: BoxDecoration(

          color: const Color(0xff1E1F25),

          borderRadius: BorderRadius.circular(20),

          boxShadow: [

            BoxShadow(

              color: Colors.black.withOpacity(.30),

              blurRadius: 10,

              offset: const Offset(0, 5),

            )

          ],

        ),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Expanded(

              flex: 6,

              child: Stack(

                children: [

                  ClipRRect(

                    borderRadius: const BorderRadius.only(

                      topLeft: Radius.circular(20),

                      topRight: Radius.circular(20),

                    ),

                    child: Image.network(
                      product.images!.first,

                      width: double.infinity,

                      fit: BoxFit.cover,

                      errorBuilder:
                          (_, __, ___) {
                        return Container(

                          color: Colors.grey.shade800,

                          child: const Center(

                            child: Icon(

                              Icons.image,

                              color: Colors.white38,

                              size: 45,

                            ),

                          ),

                        );
                      },

                    ),

                  ),

                  Positioned(

                    top: 10,

                    right: 10,

                    child: CircleAvatar(

                      radius: 18,

                      backgroundColor:
                      Colors.black54,

                      child: IconButton(

                        padding: EdgeInsets.zero,

                        onPressed: () {

                        },

                        icon: const Icon(

                          Icons.favorite_border,

                          color: Color(0xffD4AF37),

                          size: 18,

                        ),

                      ),

                    ),

                  ),

                ],

              ),

            ),

            Expanded(

              flex: 5,

              child: Padding(

                padding: const EdgeInsets.all(10),

                child: Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Text(

                      product.title.toString(),

                      maxLines: 2,

                      overflow:
                      TextOverflow.ellipsis,

                      style: const TextStyle(

                        color: Colors.white,

                        fontWeight:
                        FontWeight.bold,

                        fontSize: 15,

                      ),

                    ),

                    const SizedBox(height: 8),

                    Text(

                      "₹ ${product.price}",

                      style: const TextStyle(

                        color: Color(0xffD4AF37),

                        fontSize: 18,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),

                    const Spacer(),

                    Row(

                      children: [

                        const Icon(

                          Icons.location_on,

                          size: 15,

                          color:
                          Color(0xffD4AF37),

                        ),

                        const SizedBox(width: 4),

                        Expanded(

                          child: Text(

                            product.city ?? "",

                            overflow:
                            TextOverflow.ellipsis,

                            style:
                            const TextStyle(

                              color:
                              Colors.white60,

                              fontSize: 12,

                            ),

                          ),

                        ),

                      ],

                    ),

                  ],

                ),

              ),

            )

          ],

        ),

      ),

    );
  }
}