import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../properties/property_provider.dart';

class MapWidget extends ConsumerStatefulWidget {
  const MapWidget({super.key});

  @override
  ConsumerState<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends ConsumerState<MapWidget> {
  final MapController _mapController = MapController();

  @override
  Widget build(BuildContext context) {
    final properties = ref.watch(propertiesProvider);
    final selectedId = ref.watch(selectedPropertyIdProvider);

    // ref.listen allows us to run side-effects (like moving a map) when state changes
    ref.listen(selectedPropertyIdProvider, (previous, next) {
      if (next != null) {
        final selectedProp = properties.firstWhere((p) => p.id == next);
        _mapController.move(selectedProp.location, 13.0);
      }
    });

    return FlutterMap(
      mapController: _mapController,
      options: const MapOptions(
        initialCenter: LatLng(51.505, -0.09), // Center on London for our mock data
        initialZoom: 11.0,
      ),
      children: [
        TileLayer(
          // Using OpenStreetMap completely free tiles
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.airbnb_clone',
        ),
        MarkerLayer(
          markers: properties.map((property) {
            final isSelected = selectedId == property.id;
            return Marker(
              point: property.location,
              width: 80,
              height: 40,
              child: GestureDetector(
                onTap: () {
                  ref.read(selectedPropertyIdProvider.notifier).state = property.id;
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.black : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 6, offset: const Offset(0, 3))],
                  ),
                  child: Center(
                    child: Text(
                      '\$${property.price.toInt()}',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isSelected ? Colors.white : Colors.black),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
