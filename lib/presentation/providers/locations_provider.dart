import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/location_model.dart';
import '../../data/services/mock_api_service.dart';

// Locations provider
final locationsProvider = FutureProvider<List<LocationModel>>((ref) async {
  return await MockApiService.getLocations();
});

// Available locations provider (only locations that are not full)
final availableLocationsProvider = Provider<List<LocationModel>>((ref) {
  final locationsAsync = ref.watch(locationsProvider);
  return locationsAsync.maybeWhen(
    data: (locations) => locations.where((location) => !location.isFull).toList(),
    orElse: () => [],
  );
});