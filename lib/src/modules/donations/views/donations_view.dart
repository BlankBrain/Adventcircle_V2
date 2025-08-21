import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/colors.dart';
import '../controllers/donations_controller.dart';

class DonationsView extends GetView<DonationsController> {
  const DonationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Donations'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.volunteer_activism, color: AppColors.primary),
                title: const Text('Tithe & Offerings'),
                subtitle: const Text('Return your tithes and offerings'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Get.toNamed('/donation-form');
                },
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Active Campaigns',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            if (controller.campaigns.isEmpty)
              const Center(
                child: Text('No active campaigns'),
              )
            else
              ...controller.campaigns.map((campaign) => Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const Icon(Icons.campaign, color: AppColors.secondary),
                  title: const Text('Campaign Name'),
                  subtitle: const Text('Campaign description'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Get.toNamed('/campaign-detail');
                  },
                ),
              )),
          ],
        );
      }),
    );
  }
}