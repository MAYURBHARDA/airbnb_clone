import 'package:latlong2/latlong.dart';
import 'property_model.dart';

class MockPropertyService {
  static List<Property> getProperties() {
    return [
      Property(
        id: '1',
        title: 'Modern Apartment in City Center',
        description: 'A beautiful, modern apartment right in the heart of the city.',
        imageUrl: 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
        price: 150.0,
        rating: 4.8,
        totalReviews: 110,
        location: const LatLng(51.5074, -0.1278), // London
      ),
      Property(
        id: '2',
        title: 'Cozy Cabin in the Woods',
        description: 'Escape the city to this peaceful cabin surrounded by nature.',
        imageUrl: 'https://images.unsplash.com/photo-1449844908441-8829872d2607?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
        price: 95.0,
        rating: 4.9,
        totalReviews: 58,
        location: const LatLng(51.5154, -0.1178),
      ),
      Property(
        id: '3',
        title: 'Luxury Villa with Pool',
        description: 'Experience true luxury in this stunning villa with a private pool.',
        imageUrl: 'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
        price: 450.0,
        rating: 5.0,
        totalReviews: 430,
        location: const LatLng(51.4974, -0.1378),
      ),
      Property(
        id: '4',
        title: 'Charming Studio near the Beach',
        description: 'Just steps away from the sand, perfect for a weekend getaway.',
        imageUrl: 'https://images.unsplash.com/photo-1584132869994-873f9363a562?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
        price: 120.0,
        rating: 4.7,
        totalReviews: 20,
        location: const LatLng(51.5004, -0.1478),
      ),
    ];
  }
}
