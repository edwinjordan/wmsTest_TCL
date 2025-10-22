import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/models/inventory_item_model.dart';

class InventoryItemCard extends StatelessWidget {
  final InventoryItemModel item;

  const InventoryItemCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd/MM/yyyy');
    final timeFormat = DateFormat('HH:mm');
    
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row with SKU and badges
            Row(
              children: [
                Expanded(
                  child: Text(
                    item.sku,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                _buildStatusBadges(),
              ],
            ),
            const SizedBox(height: 12),

            // Details
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailRow(
                        Icons.numbers,
                        'Batch',
                        item.batch,
                      ),
                      const SizedBox(height: 8),
                      _buildDetailRow(
                        Icons.location_on,
                        'Location',
                        item.location,
                      ),
                      const SizedBox(height: 8),
                      _buildDetailRow(
                        Icons.inventory,
                        'Quantity',
                        item.quantity.toString(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailRow(
                        Icons.calendar_today,
                        'Expiry',
                        dateFormat.format(item.expiry),
                        textColor: item.isExpired
                            ? Colors.red
                            : item.isNearExpiry
                                ? Colors.orange
                                : null,
                      ),
                      const SizedBox(height: 8),
                      _buildDetailRow(
                        Icons.access_time,
                        'Added',
                        '${dateFormat.format(item.createdAt)} ${timeFormat.format(item.createdAt)}',
                        isSmall: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Days until expiry (if near expiry)
            if (item.isNearExpiry || item.isExpired) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: item.isExpired
                      ? Colors.red.shade50
                      : Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: item.isExpired ? Colors.red : Colors.orange,
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      item.isExpired ? Icons.error : Icons.warning,
                      color: item.isExpired ? Colors.red : Colors.orange,
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        item.isExpired
                            ? 'Expired ${DateTime.now().difference(item.expiry).inDays} days ago'
                            : 'Expires in ${item.expiry.difference(DateTime.now()).inDays} days',
                        style: TextStyle(
                          color: item.isExpired ? Colors.red : Colors.orange,
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    IconData icon,
    String label,
    String value, {
    Color? textColor,
    bool isSmall = false,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          size: isSmall ? 14 : 16,
          color: Colors.grey.shade600,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: isSmall ? 10 : 12,
                  color: Colors.grey.shade600,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: isSmall ? 11 : 14,
                  fontWeight: isSmall ? FontWeight.normal : FontWeight.w500,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusBadges() {
    final badges = <Widget>[];

    if (item.isExpired) {
      badges.add(
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            'EXPIRED',
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    } else if (item.isNearExpiry) {
      badges.add(
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.orange,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            'NEAR EXPIRY',
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: badges,
    );
  }
}