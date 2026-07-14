import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'property_model.dart';
import 'property_provider.dart';
import 'property_details_screen.dart';

// Changed to ConsumerWidget so it can read and write to Riverpod
class PropertyCard extends ConsumerWidget {
  final Property property;

  const PropertyCard({super.key, required this.property});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Read the current selected ID
    final selectedId = ref.watch(selectedPropertyIdProvider);
    final isSelected = selectedId == property.id;

    return InkWell(
      onTap: () {
        // Update the global state when tapped
        ref.read(selectedPropertyIdProvider.notifier).state = property.id;

        // Navigate to the Details Screen (Slide-in animation is default in Material)
        Navigator.push(context, MaterialPageRoute(builder: (context) => PropertyDetailsScreen(property: property)));
      },
      borderRadius: BorderRadius.circular(24),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.all(isSelected ? 8.0 : 0.0),
        margin: const EdgeInsets.only(bottom: 24.0),
        decoration: BoxDecoration(color: isSelected ? Colors.grey[100] : Colors.transparent, borderRadius: BorderRadius.circular(24)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Carousel Placeholder
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16.0),
                  child: AspectRatio(
                    aspectRatio: 1.0, // Square image like Airbnb
                    child: Hero(
                      tag: 'property_image_${property.id}',
                      child: CachedNetworkImage(
                        imageUrl: property.imageUrl,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: Colors.grey[200],
                          child: const Center(child: CircularProgressIndicator()),
                        ),
                        errorWidget: (context, url, error) => const Icon(Icons.error),
                      ),
                    ),
                  ),
                ),
                // Favorite Heart Icon
                Positioned(
                  top: 16,
                  right: 16,
                  child: GestureDetector(
                    onTap: () {
                      ref.read(propertiesProvider.notifier).toggleFavorite(property.id);
                    },
                    child: Icon(property.isFavorite ? Icons.favorite : Icons.favorite_border, color: property.isFavorite ? Colors.red : Colors.white, size: 28).animate().scale(delay: 400.ms, duration: 200.ms),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Title and Rating Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    property.title,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Row(
                  children: [
                    const Icon(Icons.star, size: 16, color: Colors.black),
                    const SizedBox(width: 4),
                    Text(property.rating.toString(), style: const TextStyle(fontSize: 15)),
                    const SizedBox(width: 4),
                    Text('(${property.totalReviews} reviews)', style: const TextStyle(fontSize: 15)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 4),
            // Description
            Text(
              property.description,
              style: TextStyle(fontSize: 15, color: Colors.grey[600]),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            // Price
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '\$${property.price.toInt()} ',
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.black),
                  ),
                  const TextSpan(
                    text: 'night',
                    style: TextStyle(fontSize: 15, color: Colors.black),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fade(duration: 400.ms).slideY(begin: 0.1, end: 0, duration: 400.ms, curve: Curves.easeOut);
  }
}
