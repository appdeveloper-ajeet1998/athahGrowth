import 'package:athah_growth/features/core/controller/marketPlaceControler/marketPlaceController.dart';
import 'package:athah_growth/features/core/model/myProductResponse/myProductResponse.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../utils/route_name.dart';

class MyProductListingScreen extends StatefulWidget {
  const MyProductListingScreen({super.key});

  @override
  State<MyProductListingScreen> createState() =>
      _MyProductListingScreenState();
}

class _MyProductListingScreenState
    extends State<MyProductListingScreen> {
  MarketplaceController controller=Get.put(MarketplaceController());



  void showDeleteDialog(MyProducts product) {

    showDialog(

      context: context,

      builder: (_) {

        return AlertDialog(

          backgroundColor: const Color(0xff1E1F25),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          title:  Text(

            "delete_product".tr,

            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),

          ),

          content: Text(

            "Are you sure you want to delete\n\n${product.title} ?",

            style: const TextStyle(
              color: Colors.white70,
            ),

          ),

          actions: [

            TextButton(

              onPressed: (){

                Navigator.pop(context);

              },

              child:  Text(

                "no".tr,

                style: TextStyle(
                  color: Colors.white70,
                ),

              ),

            ),

            ElevatedButton(

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),

              onPressed: (){

                Navigator.pop(context);
                controller.deleteProductApi(product.id.toString());

                /// API
                /// controller.deleteProduct(product.id);

              },

              child:  Text(

                "ye".tr,

                style: TextStyle(
                  color: Colors.white,
                ),

              ),

            ),

          ],

        );

      },

    );

  }


  void showMarkSoldDialog(MyProducts product) {

    showDialog(

      context: context,

      builder: (_) {

        return AlertDialog(

          backgroundColor: const Color(0xff1E1F25),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          title:  Text(

            "mark_sold".tr,

            style: TextStyle(

              color: Colors.white,

              fontWeight: FontWeight.bold,

            ),

          ),

          content: Text(

            "Mark '${product.title}' as sold?",

            style: const TextStyle(
              color: Colors.white70,
            ),

          ),

          actions: [

            TextButton(

              onPressed: (){

                Navigator.pop(context);

              },

              child:  Text(

                "no".tr,

                style: TextStyle(
                  color: Colors.white70,
                ),

              ),

            ),

            ElevatedButton(

              style: ElevatedButton.styleFrom(

                backgroundColor: Colors.green,

              ),

              onPressed: (){
                /// API
                /// controller.markProductSold(product.id);
                Navigator.pop(context);
                controller.markSoldApi(product.id.toString());
              },

              child:  Text(

                "yes".tr,

                style: TextStyle(
                  color: Colors.white,
                ),

              ),

            ),

          ],

        );

      },

    );

  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();


    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getMyProduct();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xff121212),

      appBar: AppBar(

        backgroundColor: const Color(0xff121212),

        elevation: 0,

        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),

        title:  Text(

          "my_product".tr,

          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),



      body: Obx((){

        if (controller.isProductLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return controller.myProducts.isEmpty

            ? emptyWidget()

            : RefreshIndicator(

          onRefresh: () async {
        controller.getMyProduct();
            await Future.delayed(
                const Duration(seconds: 1));

          },

          child: ListView.builder(

            padding: const EdgeInsets.all(16),

            itemCount: controller.myProducts.length,

            itemBuilder: (_, index) {

              return productCard(controller.myProducts[index]);

            },

          ),
        );
      })
    );
  }

  Widget productCard(MyProducts product) {

    Color statusColor=Colors.grey;
    switch (product.status?.toLowerCase()) {

      case "pending":
        statusColor = Colors.yellow;
        break;

      case "sold":
        statusColor = Colors.blue;
        break;

      case "active":
        statusColor = Colors.orange;
        break;

      case "rejected":
        statusColor = Colors.red;
        break;
      case "approved":
        statusColor = Colors.green;
        break;
    }

    return Container(

      margin: const EdgeInsets.only(bottom: 20),

      decoration: BoxDecoration(

        color: const Color(0xff1E1F25),

        borderRadius: BorderRadius.circular(20),

        boxShadow: [

          BoxShadow(

            color: Colors.black.withOpacity(.25),

            blurRadius: 10,

            offset: const Offset(0,5),

          )

        ],

      ),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          /// Product Image
          Stack(

            children: [

              ClipRRect(

                borderRadius: const BorderRadius.only(

                  topLeft: Radius.circular(20),

                  topRight: Radius.circular(20),

                ),

                child: Image.network(

                  product.images![0].toString(),

                  height: 220,

                  width: double.infinity,

                  fit: BoxFit.cover,

                  errorBuilder: (_,__,___){

                    return Container(

                      height: 220,

                      color: Colors.grey.shade800,

                      child: const Center(

                        child: Icon(

                          Icons.image,

                          size: 60,

                          color: Colors.white54,

                        ),

                      ),

                    );

                  },

                ),

              ),

              Positioned(

                top: 12,

                right: 12,

                child: Container(

                  padding: const EdgeInsets.symmetric(

                    horizontal: 12,

                    vertical: 6,

                  ),

                  decoration: BoxDecoration(

                    color: statusColor.withOpacity(.15),

                    borderRadius: BorderRadius.circular(20),

                  ),

                  child: Text(

                    product.status.toString(),

                    style: TextStyle(

                      color: statusColor,

                      fontWeight: FontWeight.bold,

                    ),

                  ),

                ),

              )

            ],

          ),

          Padding(

            padding: const EdgeInsets.all(16),

            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(

                  product.title.toString(),

                  style: const TextStyle(

                    color: Colors.white,

                    fontWeight: FontWeight.bold,

                    fontSize: 20,

                  ),

                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    Text(

                      "₹"+product.price.toString(),

                      style: const TextStyle(

                        color: Color(0xffD4AF37),

                        fontSize: 24,

                        fontWeight: FontWeight.bold,

                      ),

                    ),
                    Text(" / "+product.short_description.toString(),style: TextStyle(color: Colors.grey,fontSize: 20),)

                  ],
                ),

                const SizedBox(height: 15),

                Row(

                  children: [

                    const Icon(

                      Icons.location_on,

                      color: Color(0xffD4AF37),

                      size: 18,

                    ),

                    const SizedBox(width: 6),

                    Expanded(

                      child: Text(

                        product.city.toString() +" , "+product.state.toString(),

                        style: const TextStyle(

                          color: Colors.white70,

                        ),

                      ),

                    ),

                  ],

                ),


                const SizedBox(height: 10),

                Row(

                  children: [

                    const Icon(

                      Icons.calendar_today,

                      color: Colors.orange,

                      size: 18,

                    ),

                    const SizedBox(width: 6),

                    Text(

                      Utils.formatDate(product.createdAt),

                      style: const TextStyle(

                        color: Colors.white70,

                      ),

                    ),

                  ],

                ),

                const SizedBox(height: 20),




                Row(

                  children: [


                    Expanded(

                      child: OutlinedButton.icon(

                        onPressed: () {

                          /// View Details
                          Get.toNamed(
                            RouteName.ProductDetailScreen,
                            arguments: {
                              "from": "myProduct",
                              "productId": product.id,
                            },
                          );

                        },

                        icon: const Icon(Icons.visibility),

                        label:  Text("view_details".tr),

                        style: OutlinedButton.styleFrom(

                          foregroundColor: const Color(0xffD4AF37),

                          side: const BorderSide(

                            color: Color(0xffD4AF37),

                          ),

                        ),

                      ),

                    ),
                    const SizedBox(width: 10),

                    Expanded(

                      child: ElevatedButton.icon(

                        onPressed: () {

                          showDeleteDialog(product);

                        },

                        icon: const Icon(Icons.delete),

                        label:  Text("delete".tr),

                        style: ElevatedButton.styleFrom(

                          backgroundColor: Colors.red,

                          foregroundColor: Colors.white,

                        ),

                      ),

                    ),

                  ],

                ),

                if(product.status!.toLowerCase() != "sold")...[

                  const SizedBox(height: 10),

                  SizedBox(

                    width: double.infinity,

                    child: ElevatedButton.icon(

                      onPressed: (){

                        showMarkSoldDialog(product);

                      },

                      icon: const Icon(Icons.check_circle),

                      label:  Text("mark_sold".tr),

                      style: ElevatedButton.styleFrom(

                        backgroundColor: const Color(0xffD4AF37),

                        foregroundColor: Colors.black,

                      ),

                    ),

                  )

                ]

              ],

            ),

          )

        ],

      ),

    );

  }

  Widget emptyWidget() {

    return Center(

      child: Padding(

        padding: const EdgeInsets.all(25),

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Icon(

              Icons.inventory_2_outlined,

              size: 95,

              color: Colors.grey.shade700,

            ),

            const SizedBox(height: 20),

             Text(

              "no_produt_found".tr,

              style: TextStyle(

                color: Colors.white,

                fontSize: 24,

                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height: 10),

             Text(

              "star_selling".tr,

              textAlign: TextAlign.center,

              style: TextStyle(

                color: Colors.white60,

                fontSize: 15,

              ),

            ),



          ],

        ),

      ),

    );

  }

}
