import 'package:get/get.dart';

class ProductsController extends GetxController {
  final products = [].obs;
  final isLoading = false.obs;
  final cartItems = [].obs;
  
  @override
  void onInit() {
    super.onInit();
    loadProducts();
  }
  
  Future<void> loadProducts() async {
    try {
      isLoading.value = true;
      // TODO: Implement actual API call
      await Future.delayed(const Duration(seconds: 1));
      products.value = [];
    } catch (e) {
      Get.snackbar('Error', 'Failed to load products');
    } finally {
      isLoading.value = false;
    }
  }
  
  void addToCart(dynamic product) {
    cartItems.add(product);
    Get.snackbar('Success', 'Added to cart');
  }
}