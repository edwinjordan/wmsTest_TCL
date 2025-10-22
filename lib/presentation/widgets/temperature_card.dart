import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/models/temperature_model.dart';

class TemperatureCard extends StatelessWidget {
  final TemperatureModel temperature;

  const TemperatureCard({
    super.key,
    required this.temperature,
  });

  @override
  Widget build(BuildContext context) {
    final isOutOfRange = temperature.isOutOfSafeRange;
    final timestamp = DateTime.parse(temperature.timestamp);
    final timeFormat = DateFormat('HH:mm:ss');

    return Card(
      elevation: isOutOfRange ? 8 : 2,
      color: isOutOfRange 
          ? Colors.red.shade50 
          : Colors.blue.shade50,
      child: Container(
        decoration: isOutOfRange
            ? BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red, width: 2),
              )
            : null,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              // Room icon and ID
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isOutOfRange ? Colors.red : Colors.blue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.ac_unit,
                      color: Colors.white,
                      size: 32,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      temperature.roomId,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(width: 20),
              
              // Temperature display
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${temperature.temperature.toStringAsFixed(1)}',
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: isOutOfRange ? Colors.red : Colors.blue.shade700,
                            height: 1,
                          ),
                        ),
                        Text(
                          '°C',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: isOutOfRange ? Colors.red : Colors.blue.shade700,
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 8),
                    
                    // Status and timestamp
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: isOutOfRange ? Colors.red : Colors.green,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            isOutOfRange ? 'OUT OF RANGE' : 'NORMAL',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          'Updated: ${timeFormat.format(timestamp)}',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Alert icon
              if (isOutOfRange)
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.warning,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}