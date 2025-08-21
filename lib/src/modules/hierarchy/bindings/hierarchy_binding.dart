import 'package:get/get.dart';
import '../controllers/hierarchy_controller.dart';

/// TODO: Implement Hierarchy Binding
/// Dependency injection for hierarchy module
class HierarchyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HierarchyController>(
      () => HierarchyController(),
    );
  }
}