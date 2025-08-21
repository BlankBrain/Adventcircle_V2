import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/church_finder_controller.dart';

/// TODO: Implement Church Finder View
/// "Find a Church Near Me" feature with map integration
/// 
/// Features to implement:
/// - Map view with church pins/clustering
/// - List view toggle
/// - Church details cards showing:
///   - Address & worship times
///   - Pastor, First Elder, Clerk contacts
///   - Directions via Google Maps
/// - "Visit this Church" check-in option
/// - Filters: worship day, language, wheelchair access
class ChurchFinderView extends GetView<ChurchFinderController> {
  const ChurchFinderView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find a Church Near Me'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // TODO: Show filters
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // TODO: Add Map Widget
          const Center(
            child: Text('TODO: Implement Map View'),
          ),
          // TODO: Add bottom sheet with church list
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Toggle between map and list view
        },
        child: const Icon(Icons.list),
      ),
    );
  }
}