import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/colors.dart';
import '../controllers/events_controller.dart';

class EventsListView extends GetView<EventsController> {
  const EventsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Events'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Get.toNamed('/create-event');
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: controller.refreshEvents,
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          
          if (controller.events.isEmpty) {
            return const Center(
              child: Text('No events found'),
            );
          }
          
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.events.length,
            itemBuilder: (context, index) {
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const Icon(Icons.event, color: AppColors.primary),
                  title: Text('Event ${index + 1}'),
                  subtitle: const Text('Event description'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Get.toNamed('/event-detail');
                  },
                ),
              );
            },
          );
        }),
      ),
    );
  }
}