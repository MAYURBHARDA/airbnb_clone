import 'package:latlong2/latlong.dart';

class Property {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final double price;
  final int totalReviews;
  final double rating;
  final LatLng location;
  final bool isFavorite;

  Property({required this.id, required this.title, required this.description, required this.imageUrl, required this.price, required this.totalReviews, required this.rating, required this.location, this.isFavorite = false});

  Property copyWith({String? id, String? title, String? description, String? imageUrl, double? price, int? totalReviews, double? rating, LatLng? location, bool? isFavorite}) {
    return Property(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      totalReviews: totalReviews ?? this.totalReviews,
      rating: rating ?? this.rating,
      location: location ?? this.location,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
