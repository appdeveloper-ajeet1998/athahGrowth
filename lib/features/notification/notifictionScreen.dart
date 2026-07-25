import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/utils.dart';
import '../core/controller/notificationController/notificationController.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});

  final NotificationController controller =
  Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xff121212),

      appBar: AppBar(

        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),

        backgroundColor: const Color(0xff121212),

        title:  Text(
          "notifications".tr,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

      ),

      body: Obx(() {

        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return RefreshIndicator(

          onRefresh: () async {

            await controller.getNotifications();

          },

          child: controller.notifications.isEmpty

              ? ListView(

            physics:
            const AlwaysScrollableScrollPhysics(),

            children:  [

              SizedBox(height: 220),

              Center(

                child: Text(

                  "no_notifications".tr,

                  style: TextStyle(

                    color: Colors.white,

                    fontWeight: FontWeight.bold,

                    fontSize: 20,

                  ),

                ),

              ),

            ],

          )

              : ListView.builder(

            padding: const EdgeInsets.all(16),

            itemCount: controller.notifications.length,

            itemBuilder: (_, index) {

              final notification =
              controller.notifications[index];

              return InkWell(

                borderRadius: BorderRadius.circular(20),

                onTap: () {
                  controller.openNotification(notification);
                },

                child: Container(

                  margin:
                  const EdgeInsets.only(bottom: 16),

                  padding:
                  const EdgeInsets.all(16),

                  decoration: BoxDecoration(

                    color:
                    const Color(0xff1E1F25),

                    borderRadius:
                    BorderRadius.circular(20),

                    border: Border.all(

                      color: notification.isRead == false
                          ? const Color(0xffD4AF37)
                          : Colors.transparent,

                    ),

                  ),

                  child: Row(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      CircleAvatar(

                        radius: 24,

                        backgroundColor:
                        const Color(0xffD4AF37),

                        child: Icon(

                          controller.getNotificationIcon(
                              notification.type),

                          color: Colors.black,

                        ),

                      ),

                      const SizedBox(width: 16),

                      Expanded(

                        child: Column(

                          crossAxisAlignment:
                          CrossAxisAlignment.start,

                          children: [

                            Row(

                              children: [

                                Expanded(

                                  child: Text(

                                    notification.title ?? "",

                                    style: TextStyle(

                                      color: Colors.white,

                                      fontSize: 16,

                                      fontWeight:
                                      notification.isRead == false
                                          ? FontWeight.bold
                                          : FontWeight.w600,

                                    ),

                                  ),

                                ),

                                if (notification.isRead == false)

                                  Container(

                                    width: 10,

                                    height: 10,

                                    decoration:
                                    const BoxDecoration(

                                      color:
                                      Color(0xffD4AF37),

                                      shape:
                                      BoxShape.circle,

                                    ),

                                  ),

                              ],

                            ),

                            const SizedBox(height: 8),

                            Text(

                              notification.body ?? "",

                              style: const TextStyle(

                                color: Colors.white70,

                                height: 1.5,

                              ),

                            ),

                            const SizedBox(height: 10),

                            Text(

                              Utils.formatDate(notification.createdAt),

                              style: const TextStyle(

                                color: Colors.grey,

                                fontSize: 12,

                              ),

                            ),

                          ],

                        ),

                      ),

                    ],

                  ),

                ),

              );

            },

          ),

        );

      }),

    );

  }

}