import 'package:get/get.dart';

import '../../../../utils/mypreferences.dart';
import '../../model/matchDetailsResponse/matchDetailsResponse.dart';
import '../../network/apiservices.dart';

class MatchDetailsController extends GetxController{
  final ApiService apiService=ApiService();
  final userDetails = Rxn<Data>();
  final isLoading = false.obs;



  Future<void> matchApi(String matchId) async {
    try {
      isLoading.value=true;
      Map<String, String?> user = await MyPreferences.getUserDetails();
      MatchDetailsResponse response = await apiService.matchDetailsApi(matchId,user['token'].toString());
      print("matches_response: ${response.toJson()}");

      if (response.success == true) {
        userDetails.value = response.data!;
      } else {

      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{
      isLoading.value=false;
    }
  }
}