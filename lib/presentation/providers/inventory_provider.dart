import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/inventory_item_model.dart';
import '../../data/models/location_model.dart';
import '../../data/services/mock_api_service.dart';

// Inventory state notifier
class InventoryNotifier extends StateNotifier<List<InventoryItemModel>> {
  InventoryNotifier() : super([]);

  Future<bool> addItem({
    required String sku,
    required String batch,
    required DateTime expiry,
    required int quantity,
    required LocationModel location,
  }) async {
    try {
      // Create item data for API call
      final itemData = {
        'sku': sku,
        'batch': batch,
        'expiry': expiry.toIso8601String(),
        'quantity': quantity,
        'location': location.id,
      };

      // Simulate API call
      await MockApiService.submitInbound(itemData);

      // Update location load
      MockApiService.updateLocationLoad(location.id, quantity);

      // Add to local state
      final newItem = InventoryItemModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        sku: sku,
        batch: batch,
        expiry: expiry,
        quantity: quantity,
        location: location.id,
        createdAt: DateTime.now(),
      );

      state = [...state, newItem];
      return true;
    } catch (error) {
      rethrow;
    }
  }

  void removeItem(String id) {
    state = state.where((item) => item.id != id).toList();
  }

  void updateItem(InventoryItemModel updatedItem) {
    state = state.map((item) {
      return item.id == updatedItem.id ? updatedItem : item;
    }).toList();
  }

  List<InventoryItemModel> searchItems(String query) {
    if (query.isEmpty) return state;
    
    final lowerQuery = query.toLowerCase();
    return state.where((item) {
      return item.sku.toLowerCase().contains(lowerQuery) ||
             item.location.toLowerCase().contains(lowerQuery) ||
             item.batch.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}

// Inventory provider
final inventoryProvider = StateNotifierProvider<InventoryNotifier, List<InventoryItemModel>>((ref) {
  return InventoryNotifier();
});

// Search query provider
final searchQueryProvider = StateProvider<String>((ref) => '');

// Filtered inventory items provider
final filteredInventoryProvider = Provider<List<InventoryItemModel>>((ref) {
  final searchQuery = ref.watch(searchQueryProvider);
  final notifier = ref.read(inventoryProvider.notifier);
  return notifier.searchItems(searchQuery);
});

// Near-expiry items provider
final nearExpiryItemsProvider = Provider<List<InventoryItemModel>>((ref) {
  final inventory = ref.watch(inventoryProvider);
  return inventory.where((item) => item.isNearExpiry).toList();
});

// Expired items provider
final expiredItemsProvider = Provider<List<InventoryItemModel>>((ref) {
  final inventory = ref.watch(inventoryProvider);
  return inventory.where((item) => item.isExpired).toList();
});