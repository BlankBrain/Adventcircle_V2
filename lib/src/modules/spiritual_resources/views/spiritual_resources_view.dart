import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spiritual_resources_controller.dart';

/// TODO: Implement Spiritual Resources View
/// Central hub for SDA faith content
/// 
/// Resources to implement:
/// - Daily Bible (readable, searchable, audio)
/// - Sabbath School Quarterly lessons
/// - Advent Hymnal with MIDI playback
/// - Ellen G. White library
/// - The 28 Fundamental Beliefs (interactive)
/// - Offline caching support
class SpiritualResourcesView extends GetView<SpiritualResourcesController> {
  const SpiritualResourcesView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Spiritual Resources'),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          _buildResourceCard('Bible', Icons.menu_book),
          _buildResourceCard('Sabbath School', Icons.school),
          _buildResourceCard('Hymnal', Icons.music_note),
          _buildResourceCard('EGW Library', Icons.library_books),
          _buildResourceCard('28 Beliefs', Icons.foundation),
          _buildResourceCard('Downloads', Icons.download),
        ],
      ),
    );
  }
  
  Widget _buildResourceCard(String title, IconData icon) {
    return Card(
      child: InkWell(
        onTap: () {
          // TODO: Navigate to resource
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48),
            const SizedBox(height: 8),
            Text(title),
          ],
        ),
      ),
    );
  }
}