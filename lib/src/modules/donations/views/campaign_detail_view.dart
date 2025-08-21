import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';

class CampaignDetailView extends StatelessWidget {
  const CampaignDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Campaign Details'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text('Campaign Detail View - To be implemented'),
      ),
    );
  }
}