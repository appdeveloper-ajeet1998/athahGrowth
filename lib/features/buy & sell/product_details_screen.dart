import 'package:athah_growth/features/buy%20&%20sell/productVideoPlayer.dart';
import 'package:athah_growth/features/buy%20&%20sell/videoPlayerPopup.dart';
import 'package:athah_growth/features/core/controller/marketPlaceControler/marketPlaceController.dart';
import 'package:athah_growth/utils/app_dialogs.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../core/model/category_wise_productResponse/productResponse.dart';
import '../matrimonial/partner_dashboard/partner_profile_screen.dart';

class ProductDetailsScreen extends StatefulWidget {




  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {

  MarketplaceController controller=Get.put(MarketplaceController());
  String from="";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final args = Get.arguments;
    from=args["from"];

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getProductDetails(args["productId"]);
    });
  }


  @override
  Widget build(BuildContext context) {
    return Obx((){
      final product=controller.productDetails.value?.product;

      if (controller.isProductLoading.value) {
        return const Center(
          child: CircularProgressIndicator(),
        );

      }

      return Scaffold(
        backgroundColor: const Color(0xff121212),

        bottomNavigationBar: Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Color(0xff1E1F25),
          ),
          child: SafeArea(
            child: Row(
              children: [

                if(from == "product")
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Utils.openWhatsApp(product!.seller!.mobile.toString());
                    },
                    icon: const Icon(Icons.chat_bubble_outline),
                    label:  Text("chat".tr),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(
                        color: Color(0xffD4AF37),
                      ),
                      minimumSize: const Size(
                        double.infinity,
                        55,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                if(from == "product")
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Utils.makeCall(product!.seller!.mobile.toString());
                    },
                    icon: const Icon(Icons.call),
                    label:  Text("call".tr),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(0xffD4AF37),
                      foregroundColor: Colors.black,
                      minimumSize: const Size(
                        double.infinity,
                        55,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        body: CustomScrollView(
          slivers: [
            /// APP BAR
            SliverAppBar(
              expandedHeight: 320,
              pinned: true,
              backgroundColor:
              const Color(0xff121212),
/*
            actions: [
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.favorite_border,
                ),
              ),

              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.share,
                ),
              ),
            ],*/

              flexibleSpace: FlexibleSpaceBar(
                background: PageView.builder(
                  itemCount: product!.images?.length,
                  itemBuilder: (_, index) {
                    String image =
                    product.images != null &&
                        product.images!.isNotEmpty
                        ? product.images![0]
                        : "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9";

                    return Image.network(
                      image,
                      fit: BoxFit.cover,
                    );
                  },
                ),
              ),
            ),

            /// BODY
            SliverToBoxAdapter(
              child: Padding(
                padding:
                const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                    /// TITLE
                    Text(
                      product.title ?? "",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Text(
                          product.price ?? "",
                          style: const TextStyle(
                            color: Color(0xffD4AF37),
                            fontSize: 24,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                        Text(" / "+product.short_description.toString(),style: TextStyle(color: Colors.grey,fontSize: 20),)

                      ],
                    ),

                    const SizedBox(height: 20),

                    /// LOCATION
                    _infoCard(
                      icon: Icons.location_on,
                      title: "location".tr,
                      value:
                      product.city.toString() +", "+product.state.toString() ??
                          "-",
                    ),

                    const SizedBox(height: 12),

                    /// CATEGORY
                    _infoCard(
                      icon: Icons.category,
                      title: "category".tr,
                      value:
                      product.title ??
                          "Electronics",
                    ),

                    const SizedBox(height: 25),

                    /// DESCRIPTION
                     Text(
                      "description".tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      product.description ??
                          "",
                      style:
                      const TextStyle(
                        color:
                        Colors.white70,
                        height: 1.7,
                      ),
                    ),



                    const SizedBox(height: 20),

                    _sectionTitle("images".tr),

                    const SizedBox(height: 10),

                    SizedBox(
                      height: 120,
                      child: ListView.builder(
                        scrollDirection:
                        Axis.horizontal,
                        itemCount: product.images?.length,
                        itemBuilder:
                            (context, index) {
                          var item=product.images?[index];
                          return GestureDetector(
                            onTap: (){
                              Utils.showImagePreview(context,  item !=null
                                  ? item
                                  : "https://images.unsplash.com/photo-1494790108377-be9c29b29330", );
                            },
                            child: Container(
                              width: 100,
                              margin:
                              EdgeInsets.only(
                                right: 10,
                              ),
                              decoration:
                              BoxDecoration(
                                borderRadius:
                                BorderRadius
                                    .circular(
                                    16),
                                image: DecorationImage(
                                  image: NetworkImage(
                                    item !=null
                                        ? item
                                        : "https://images.unsplash.com/photo-1494790108377-be9c29b29330",                              ),
                                  fit:
                                  BoxFit.cover,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 20),

                    _sectionTitle("product_video".tr),
                    ProductVideoCard(
                      videoUrl: product.videoUrl ?? " ",
                      thumbnail: product.images![0],

                      onTap: () {
                        print("video Url: ${product.videoUrl}");
                        if(product.videoUrl !=null || product.videoUrl!.isNotEmpty){
                          showVideoPopup(
                              context,
                              product.videoUrl!.trim()

                          );
                        }else{
                          AppDialogs.showErrorDialog(context: context, message: "No Video Available !");
                        }


                      },

                    ),

                    const SizedBox(height: 25),

                    /// SELLER INFO
                    if(from=="product")
                     Text(
                      "seller_info".tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    if(from=="product")
                    Container(
                      padding:
                      const EdgeInsets.all(16),
                      decoration:
                      BoxDecoration(
                        color:
                        const Color(
                            0xff1E1F25),
                        borderRadius:
                        BorderRadius
                            .circular(
                            18),
                      ),
                      child: Row(
                        children: [

                          CircleAvatar(
                            radius: 28,
                            backgroundColor:
                            const Color(
                              0xffD4AF37,
                            ),
                            child:
                            Text(
                              (product.seller?.fullName ??
                                  "S")
                                  .toString()
                                  .substring(
                                  0,
                                  1)
                                  .toUpperCase(),
                              style:
                              const TextStyle(
                                color:
                                Colors.black,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(
                              width: 15),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                              children: [

                                Text(
                                  product.seller?.fullName??
                                      "",
                                  style:
                                  const TextStyle(
                                    color:
                                    Colors.white,
                                    fontSize:
                                    16,
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(
                                    height:
                                    4),

                                Text(
                                  product.seller?.mobile ??
                                      "",
                                  style:
                                  const TextStyle(
                                    color:
                                    Colors.white60,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Container(
                            padding:
                            const EdgeInsets.symmetric(
                              horizontal:
                              12,
                              vertical:
                              6,
                            ),
                            decoration:
                            BoxDecoration(
                              color:
                              Colors.green
                                  .withOpacity(
                                  .15),
                              borderRadius:
                              BorderRadius.circular(
                                  20),
                            ),
                            child:
                            const Text(
                              "Verified",
                              style:
                              TextStyle(
                                color:
                                Colors.green,
                                fontWeight:
                                FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),


                    /// SAFETY TIPS
                   /* if(from=="product")
                    Container(
                      padding:
                      const EdgeInsets.all(
                          16),
                      decoration:
                      BoxDecoration(
                        color:
                        Colors.orange
                            .withOpacity(
                            .08),
                        borderRadius:
                        BorderRadius
                            .circular(
                            18),
                        border:
                        Border.all(
                          color:
                          Colors.orange
                              .withOpacity(
                              .25),
                        ),
                      ),
                      child: const Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [

                          Text(
                            "Safety Tips",
                            style:
                            TextStyle(
                              color:
                              Colors.orange,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          SizedBox(
                              height: 10),

                          Text(
                            "• Meet seller in a public place\n"
                                "• Verify product before payment\n"
                                "• Avoid advance payment",
                            style:
                            TextStyle(
                              color:
                              Colors.white70,
                              height:
                              1.6,
                            ),
                          ),
                        ],
                      ),
                    ),*/

                    if(from=="product")
                    const SizedBox(height: 20),

                    if(from=="product")
                    Center(
                      child: TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.flag_outlined,
                          color: Colors.red,
                        ),
                        label: Text(
                          "report_product".tr,
                          style: TextStyle(
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff1E1F25),
        borderRadius:
        BorderRadius.circular(18),
      ),
      child: Row(
        children: [

          Icon(
            icon,
            color:
            const Color(0xffD4AF37),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white60,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  static Widget _sectionTitle(
      String title,
      ) {
    return Padding(
      padding:
      const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight:
          FontWeight.bold,
        ),
      ),
    );
  }




}