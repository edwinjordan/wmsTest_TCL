import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/temperature_model.dart';
import '../../data/services/mock_api_service.dart';

// Temperature state notifier
class TemperatureNotifier extends StateNotifier<AsyncValue<List<TemperatureModel>>> {
  Timer? _pollingTimer;
  static const Duration _pollingInterval = Duration(seconds: 7); // 7 seconds for demo

  TemperatureNotifier() : super(const AsyncValue.loading()) {
    fetchTemperatures();
    startPolling();
  }

  Future<void> fetchTemperatures() async {
    try {
      final temperatures = await MockApiService.getTemperatures();
      if (mounted) {
        state = AsyncValue.data(temperatures);
      }
    } catch (error, stackTrace) {
      if (mounted) {
        state = AsyncValue.error(error, stackTrace);
      }
    }
  }

  void startPolling() {
    _pollingTimer?.cancel();
    _pollingTimer = Timer.periodic(_pollingInterval, (_) {
      if (mounted) {
        fetchTemperatures();
      }
    });
  }

  void stopPolling() {
    _pollingTimer?.cancel();
    _pollingTimer = null;
  }

  @override
  void dispose() {
    stopPolling();
    super.dispose();
  }
}

// Temperature provider
final temperatureProvider = StateNotifierProvider<TemperatureNotifier, AsyncValue<List<TemperatureModel>>>((ref) {
  return TemperatureNotifier();
});

// Helper provider to check if any room is out of safe range
final hasTemperatureAlertsProvider = Provider<bool>((ref) {
  final temperatureState = ref.watch(temperatureProvider);
  return temperatureState.maybeWhen(
    data: (temperatures) => temperatures.any((temp) => temp.isOutOfSafeRange),
    orElse: () => false,
  );
});