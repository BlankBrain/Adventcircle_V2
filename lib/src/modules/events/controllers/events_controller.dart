import 'package:get/get.dart';

class EventsController extends GetxController {
  final events = [].obs;
  final isLoading = false.obs;
  
  @override
  void onInit() {
    super.onInit();
    loadEvents();
  }
  
  Future<void> loadEvents() async {
    try {
      isLoading.value = true;
      // TODO: Implement actual API call
      await Future.delayed(const Duration(seconds: 1));
      events.value = [];
    } catch (e) {
      Get.snackbar('Error', 'Failed to load events');
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<void> refreshEvents() async {
    await loadEvents();
  }
}