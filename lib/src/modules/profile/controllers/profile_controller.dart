import 'package:get/get.dart';

class ProfileController extends GetxController {
  final userName = 'John Doe'.obs;
  final userEmail = 'john.doe@example.com'.obs;
  final userChurch = 'Central SDA Church'.obs;
  final isLoading = false.obs;
  
  Future<void> updateProfile(String name, String email) async {
    try {
      isLoading.value = true;
      // TODO: Implement actual API call
      await Future.delayed(const Duration(seconds: 1));
      userName.value = name;
      userEmail.value = email;
      Get.snackbar('Success', 'Profile updated successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update profile');
    } finally {
      isLoading.value = false;
    }
  }
  
  void logout() {
    // TODO: Implement logout logic
    Get.offAllNamed('/login');
  }
}