import 'package:get/get.dart';

class DonationsController extends GetxController {
  final campaigns = [].obs;
  final isLoading = false.obs;
  
  @override
  void onInit() {
    super.onInit();
    loadCampaigns();
  }
  
  Future<void> loadCampaigns() async {
    try {
      isLoading.value = true;
      // TODO: Implement actual API call
      await Future.delayed(const Duration(seconds: 1));
      campaigns.value = [];
    } catch (e) {
      Get.snackbar('Error', 'Failed to load campaigns');
    } finally {
      isLoading.value = false;
    }
  }
}