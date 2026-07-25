import 'package:athah_growth/features/buy%20&%20sell/marketPlaceFilter.dart';
import 'package:athah_growth/utils/route_name.dart';
import 'package:athah_growth/utils/shimmer/prouct_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../core/controller/marketPlaceControler/marketPlaceController.dart';
import '../core/model/category_wise_productResponse/productResponse.dart';
import 'product_details_screen.dart';

class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key});

  @override
  State<MarketplaceScreen> createState() =>
      _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen> {

  final MarketplaceController controller =
  Get.put(MarketplaceController());

  // final MarketplaceController controller =
  // Get.find<MarketplaceController>();




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xff121212),


      body: SafeArea(
        child: Column(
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

                       Expanded(
                        child: Text(
                          "marketplace".tr,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      /* GestureDetector(
                        onTap: (){
                          Get.toNamed(RouteName.sellProductScreen);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xffD4AF37),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.sell,
                                color: Colors.black,
                                size: 18,
                              ),
                              SizedBox(width: 6),
                              Text(
                                "Sell Product",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )*/
                    ],
                  ),


                  SizedBox(height: 15,),

                  Row(
                    children: [

                      Expanded(
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: const Color(0xff1E1F25),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: TextField(
                            controller: controller.searchController,
                            onChanged: controller.searchProducts,
                            textAlignVertical: TextAlignVertical.center,
                            style: const TextStyle(
                              color: Colors.white,
                            ),
                            decoration:  InputDecoration(
                              border: InputBorder.none,
                              prefixIcon: Icon(
                                Icons.search,
                                color: Colors.white54,
                              ),
                              hintText: "search_product".tr,
                              hintStyle: TextStyle(
                                color: Colors.white54,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      GestureDetector(
                        onTap: () {

                          Get.bottomSheet(
                            MarketplaceFilterBottomSheet(),
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                          );
                        },
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: const Color(0xff1E1F25),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.tune_rounded,
                            color: Color(0xffD4AF37),
                          ),
                        ),
                      ),

                    ],
                  )

                ],
              ),
            ),
            buildCategorySection(),

            /// Categories


            const SizedBox(height: 20),

            Expanded(
              child: Obx(() {
                final isAll =
                    controller.selectedCategoryId.value.isEmpty;

                return Row(

                  children: [


                    if (!isAll)
                    Visibility(

                      visible: !isAll,

                      maintainState: true,
                      maintainAnimation: true,

                      child: SizedBox(

                        width: 90,

                        child: buildSubCategorySection(),

                      ),

                    ),
                    // if(controller.products.isNotEmpty)
                    // Expanded(
                    //   child: buildProductGrid(),
                    //
                    // ),

                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: () async {
                          controller.getProductsByCategory(
                              controller.selectedCategoryId.value,
                              controller.selectedSubCategoryId.value,
                            "",
                            "",
                            "",
                            "",
                            ""
                          );
                        },
                        child: controller.isProductLoading.value
                            ? const Center(
                          child: CircularProgressIndicator(),
                        )
                            : controller.products.isEmpty
                            ? LayoutBuilder(
                          builder: (context, constraints) {
                            return SingleChildScrollView(
                              physics: const AlwaysScrollableScrollPhysics(),
                              child: SizedBox(
                                height: constraints.maxHeight,
                                child:  Center(
                                  child: Text(
                                    "no_product_found".tr,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        )
                            : buildProductGrid(),
                      ),
                    ),

                    // if(controller.products.isEmpty)
                    //   Padding(
                    //     padding: const EdgeInsets.only(left: 30.0),
                    //     child: Center(
                    //       child: Text("No Product Available",
                    //       style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold),),
                    //     ),
                    //   )

                  ],

                );
              }),
            ),


          ],
        ),
      ),
    );
  }

  Widget buildCategorySection() {
    return SizedBox(

      height: 105,

      child: Obx(() {
        print(
            "OBX REBUILD => ${controller.selectedCategoryId.value}");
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

                print("Clicked : ${category.id}");
                print("Selected : ${controller.selectedCategoryId.value}");



                controller.selectedCategoryId.value = category.id ?? "";

                controller.selectedSubCategoryId.value = "";

                if ((category.id ?? "").isEmpty) {

                  controller.subCategories.clear();

                  controller.getProductsByCategory("", "","","","","","");

                } else {
                /*  controller.getSubCategories(category.id!);

                  controller.getProductsByCategory(
                    category.id!,
                    "",
                  );*/
                  controller.selectCategory(
                    category.id!,
                  );
                }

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
                        category.icon == null || category.icon!.isEmpty ? "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9"
                            : category.icon.toString(),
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
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xff1E1F25),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [

                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: 4,
                      height: 75,
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xffD4AF37)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          children: [

                            CircleAvatar(
                              radius: 22,
                              backgroundColor: Colors.white,
                              child: ClipOval(
                                child: Image.network(
                                  subCategory.icon != null ? subCategory.icon
                                      .toString() :
                                  "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9",
                                  width: 44,
                                  height: 44,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              subCategory.name!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: selected
                                    ? const Color(0xffD4AF37)
                                    : Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            );
          },

        )

    );
  }

  Widget buildProductGrid() {
    return GridView.builder(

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
        Get.toNamed(
          RouteName.ProductDetailScreen,
          arguments: {
            "from": "product",
            "productId": product.id,
          },
        );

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

                  /*  Positioned(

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

                  ),*/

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

                      maxLines: 1,

                      overflow:
                      TextOverflow.ellipsis,

                      style: const TextStyle(

                        color: Colors.white,

                        fontWeight:
                        FontWeight.bold,

                        fontSize: 14,

                      ),

                    ),

                    const SizedBox(height: 5),

                    Row(
                      children: [
                        FittedBox(
                          alignment: Alignment.centerLeft,
                          fit: BoxFit.scaleDown,
                          child: Text(
                            "₹ ${product.price}",
                            maxLines: 1,
                            style: const TextStyle(
                              color: Color(0xffD4AF37),
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Text(" / " + product.short_description.toString(),
                          style: TextStyle(color: Colors.grey, fontSize: 12),)
                      ],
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