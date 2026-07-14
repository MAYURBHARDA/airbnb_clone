import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../properties/property_provider.dart';
import '../properties/property_card.dart';

class WishlistsScreen extends ConsumerWidget {
  const WishlistsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Read the properties and filter only the favorited ones
    final properties = ref.watch(propertiesProvider);
    final favoriteProperties = properties.where((p) => p.isFavorite).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Wishlists',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: favoriteProperties.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  const Text('No wishlists yet', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(
                    'As you search, tap the heart icon to save your favorite places.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(24.0),
              itemCount: favoriteProperties.length,
              itemBuilder: (context, index) {
                return PropertyCard(property: favoriteProperties[index]);
              },
            ),
    );
  }
}
