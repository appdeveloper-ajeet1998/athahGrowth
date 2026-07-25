import 'package:athah_growth/features/core/model/notificationResponse/notificationResponse.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/mypreferences.dart';
import '../../../../utils/route_name.dart';
import '../../network/apiservices.dart';

class NotificationController extends GetxController {

  final ApiService apiService = ApiService();

  RxBool isLoading = false.obs;

  RxList<NotificationData> notifications =
      <NotificationData>[].obs;

  RxInt unreadCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    getNotifications();
  }

  Future<void> getNotifications() async {

    try{

      isLoading.value=true;

      Map<String,String?> user =
      await MyPreferences.getUserDetails();

      NotificationResponse response =
      await apiService.notificationApi(
        user['token']!,
      );

      if(response.success==true){

        notifications.assignAll(response.data ?? []);
        unreadCount.value =
            notifications.where(
                    (e)=>e.isRead==false)
                .length;

      }

    }finally{
      isLoading.value=false;

    }

  }

  IconData getNotificationIcon(String? type) {

    switch (type) {

      case "marketplace":
        return Icons.shopping_bag;

      case "job":
        return Icons.work;

      case "expert":
        return Icons.support_agent;

      case "matrimonial":
        return Icons.favorite;

      case "admin":
        return Icons.verified_user;

      default:
        return Icons.notifications;
    }
  }
  void openNotification(NotificationData notification) {

    switch(notification.type){

      case "marketplace":

        Get.toNamed(RouteName.myProductListingScreen);

        break;

      case "job":

        Get.toNamed(RouteName.appliedJobScreen);

        break;

      case "expert":

       // Get.toNamed(RouteName.bo);

        break;

      case "matrimonial":

      //  Get.toNamed(RouteName.ma);

        break;

      case "admin":

        break;
    }

  }

}