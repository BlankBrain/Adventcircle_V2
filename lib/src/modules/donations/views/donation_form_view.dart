import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';

class DonationFormView extends StatelessWidget {
  const DonationFormView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Make a Donation'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text('Donation Form View - To be implemented'),
      ),
    );
  }
}