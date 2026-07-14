import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'property_model.dart';
import 'property_provider.dart';

class PropertyDetailsScreen extends ConsumerWidget {
  final Property property;

  const PropertyDetailsScreen({super.key, required this.property});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // We watch the propertiesProvider so the UI rebuilds if the favorite status changes while on this screen
    final properties = ref.watch(propertiesProvider);
    final currentProperty = properties.firstWhere((p) => p.id == property.id);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // The Scrollable Content
          CustomScrollView(
            slivers: [
              // 1. The Hero Image App Bar
              SliverAppBar(
                expandedHeight: 300,
                pinned: true,
                backgroundColor: Colors.white,
                elevation: 0,
                leading: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: Icon(
                          currentProperty.isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: currentProperty.isFavorite ? Colors.red : Colors.black,
                        ),
                        onPressed: () {
                          ref.read(propertiesProvider.notifier).toggleFavorite(currentProperty.id);
                        },
                      ),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Hero(
                    tag: 'property_image_${property.id}',
                    child: CachedNetworkImage(imageUrl: property.imageUrl, fit: BoxFit.cover),
                  ),
                ),
              ),

              // 2. The Details Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(property.title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, height: 1.2)),
                      const SizedBox(height: 16),
                      // Rating and Reviews
                      Row(
                        children: [
                          const Icon(Icons.star, size: 18),
                          const SizedBox(width: 4),
                          Text(property.rating.toString(), style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                          const Text(' · ', style: TextStyle(fontSize: 16)),
                          Text(
                            '${property.totalReviews} reviews',
                            style: const TextStyle(decoration: TextDecoration.underline, fontWeight: FontWeight.w600, fontSize: 16),
                          ),
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 24.0),
                        child: Divider(color: Colors.black12),
                      ),
                      // Host Info
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Hosted by Superhost', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                              SizedBox(height: 4),
                              Text('Superhosts are experienced, highly rated.', style: TextStyle(color: Colors.grey)),
                            ],
                          ),
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(Icons.person, color: Colors.white, size: 32),
                          ),
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 24.0),
                        child: Divider(color: Colors.black12),
                      ),
                      // Description
                      Text(property.description, style: const TextStyle(fontSize: 16, height: 1.5)),

                      // Extra space at bottom so we can scroll past the sticky reserve bar
                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // 3. The Sticky Bottom "Reserve" Bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Colors.grey[300]!, width: 1)),
              ),
              child: SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '\$${property.price.toInt()} ',
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              const TextSpan(text: 'night', style: TextStyle(fontSize: 16)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Oct 24 - 29',
                          style: TextStyle(decoration: TextDecoration.underline, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF385C), // Airbnb Red
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Reserve', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
