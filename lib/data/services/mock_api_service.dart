import 'dart:math';
import '../models/temperature_model.dart';
import '../models/location_model.dart';

class MockApiService {
  static const List<String> _roomIds = ['COLD-01', 'COLD-02', 'COLD-03'];
  static final Random _random = Random();

  // Mock locations data
  static final List<Map<String, dynamic>> _locationsData = [
    {
      "id": "A1-01",
      "label": "Zone A / Rack 1 / Slot 01",
      "capacity": 100,
      "current_load": 72
    },
    {
      "id": "A1-02",
      "label": "Zone A / Rack 1 / Slot 02",
      "capacity": 120,
      "current_load": 120
    },
    {
      "id": "A1-03",
      "label": "Zone A / Rack 1 / Slot 03",
      "capacity": 80,
      "current_load": 30
    },
    {
      "id": "B2-01",
      "label": "Zone B / Rack 2 / Slot 01",
      "capacity": 90,
      "current_load": 45
    },
    {
      "id": "B2-02",
      "label": "Zone B / Rack 2 / Slot 02",
      "capacity": 100,
      "current_load": 85
    },
    {
      "id": "B2-05",
      "label": "Zone B / Rack 2 / Slot 05",
      "capacity": 80,
      "current_load": 30
    },
    {
      "id": "C3-01",
      "label": "Zone C / Rack 3 / Slot 01",
      "capacity": 110,
      "current_load": 95
    },
    {
      "id": "C3-02",
      "label": "Zone C / Rack 3 / Slot 02",
      "capacity": 85,
      "current_load": 20
    },
  ];

  /// Simulates GET /temperatures endpoint
  /// Returns current temperature for each cold room
  static Future<List<TemperatureModel>> getTemperatures() async {
    // Simulate network delay
    await Future.delayed(Duration(milliseconds: 500 + 200 * _random.nextInt(3)));

    final now = DateTime.now();
    final temperatures = <TemperatureModel>[];

    for (int i = 0; i < _roomIds.length; i++) {
      final roomId = _roomIds[i];
      
      // Generate realistic temperature readings
      // Base temperature between -20°C and -16°C (safe range)
      // Occasionally go outside safe range to trigger alerts
      double baseTemp = -18.0;
      double variation = 2.0;
      
      // 15% chance of going outside safe range
      if (_random.nextDouble() < 0.15) {
        // Occasionally go outside the safe range
        if (_random.nextBool()) {
          baseTemp = -15.0 + _random.nextDouble() * 1.0; // Too warm
        } else {
          baseTemp = -21.0 - _random.nextDouble() * 1.0; // Too cold
        }
      } else {
        // Stay within safe range with small variations
        baseTemp = -18.0 + (_random.nextDouble() - 0.5) * variation;
      }

      final temperature = double.parse(baseTemp.toStringAsFixed(1));
      
      temperatures.add(TemperatureModel(
        roomId: roomId,
        temperature: temperature,
        timestamp: now.add(Duration(seconds: i * 5)).toIso8601String(),
      ));
    }

    return temperatures;
  }

  /// Simulates GET /locations endpoint
  /// Returns available storage locations
  static Future<List<LocationModel>> getLocations() async {
    // Simulate network delay
    await Future.delayed(Duration(milliseconds: 300 + 100 * _random.nextInt(3)));

    return _locationsData
        .map((json) => LocationModel.fromJson(json))
        .toList();
  }

  /// Simulates POST /inbound endpoint
  /// Always returns success but doesn't actually store data
  static Future<bool> submitInbound(Map<String, dynamic> data) async {
    // Simulate network delay
    await Future.delayed(Duration(milliseconds: 800 + 200 * _random.nextInt(3)));

    // 95% success rate to simulate occasional failures
    if (_random.nextDouble() < 0.95) {
      return true;
    } else {
      throw Exception('Network error: Failed to submit inbound data');
    }
  }

  /// Updates the current load for a location after successful inbound
  static void updateLocationLoad(String locationId, int additionalLoad) {
    for (var location in _locationsData) {
      if (location['id'] == locationId) {
        location['current_load'] = 
            (location['current_load'] as int) + additionalLoad;
        break;
      }
    }
  }

  /// Generates a random SKU for the scan simulation
  static String generateRandomSku() {
    final prefixes = ['SKU', 'PRD', 'ITM', 'GDS'];
    final prefix = prefixes[_random.nextInt(prefixes.length)];
    final number = _random.nextInt(9999).toString().padLeft(4, '0');
    return '$prefix-$number';
  }
}