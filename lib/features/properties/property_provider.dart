import 'package:flutter_riverpod/legacy.dart';
import 'property_model.dart';
import 'mock_property_service.dart';

// This is your first Riverpod Provider!
// Think of it like a GetX Controller, but safer. It holds our list of properties.
// Since our mock data doesn't change yet, we use a simple Provider.
class PropertiesNotifier extends StateNotifier<List<Property>> {
  PropertiesNotifier() : super(MockPropertyService.getProperties());

  void toggleFavorite(String id) {
    state = [
      for (final property in state)
        if (property.id == id) property.copyWith(isFavorite: !property.isFavorite) else property,
    ];
  }
}

final propertiesProvider = StateNotifierProvider<PropertiesNotifier, List<Property>>((ref) {
  return PropertiesNotifier();
});

// A StateProvider allows us to read and write a simple value (like GetX's RxString).
// We use this to track which property is currently highlighted on the map.
final selectedPropertyIdProvider = StateProvider<String?>((ref) => null);
