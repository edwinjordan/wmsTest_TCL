import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../data/models/location_model.dart';
import '../providers/locations_provider.dart';
import '../providers/inventory_provider.dart';

class InboundScreen extends ConsumerStatefulWidget {
  const InboundScreen({super.key});

  @override
  ConsumerState<InboundScreen> createState() => _InboundScreenState();
}

class _InboundScreenState extends ConsumerState<InboundScreen> {
  final _formKey = GlobalKey<FormState>();
  final _skuController = TextEditingController();
  final _batchController = TextEditingController();
  final _quantityController = TextEditingController();
  final _expiryController = TextEditingController();
  
  LocationModel? _selectedLocation;
  DateTime? _selectedExpiry;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _skuController.dispose();
    _batchController.dispose();
    _quantityController.dispose();
    _expiryController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 30)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365 * 5)),
      helpText: 'Select Expiry Date',
    );
    
    if (date != null) {
      setState(() {
        _selectedExpiry = date;
        _expiryController.text = DateFormat('dd/MM/yyyy').format(date);
      });
    }
  }

  Future<void> _scanSku() async {
    // Navigate to scanner screen and wait for result
    final result = await context.push('/scanner');
    if (result is String && result.isNotEmpty) {
      _skuController.text = result;
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate() || _selectedLocation == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all required fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (_selectedLocation!.isFull) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Location ${_selectedLocation!.label} is full'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      await ref.read(inventoryProvider.notifier).addItem(
        sku: _skuController.text.trim(),
        batch: _batchController.text.trim(),
        expiry: _selectedExpiry!,
        quantity: int.parse(_quantityController.text),
        location: _selectedLocation!,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Item added successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        
        // Clear form
        _formKey.currentState!.reset();
        _skuController.clear();
        _batchController.clear();
        _quantityController.clear();
        _expiryController.clear();
        setState(() {
          _selectedLocation = null;
          _selectedExpiry = null;
        });
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${error.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final locationsAsync = ref.watch(locationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inbound'),
        backgroundColor: Colors.blue.shade100,
        actions: [
          IconButton(
            onPressed: _scanSku,
            icon: const Icon(Icons.qr_code_scanner),
            tooltip: 'Scan SKU',
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add New Item',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),

              // SKU Field with Scan Button
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _skuController,
                      decoration: const InputDecoration(
                        labelText: 'SKU *',
                        hintText: 'Enter SKU or scan',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'SKU is required';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    onPressed: _scanSku,
                    icon: const Icon(Icons.qr_code_scanner),
                    label: const Text('Scan'),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Batch Field
              TextFormField(
                controller: _batchController,
                decoration: const InputDecoration(
                  labelText: 'Batch *',
                  hintText: 'Enter batch number',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Batch is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Quantity Field
              TextFormField(
                controller: _quantityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Quantity *',
                  hintText: 'Enter quantity',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Quantity is required';
                  }
                  final qty = int.tryParse(value);
                  if (qty == null || qty <= 0) {
                    return 'Quantity must be greater than 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Expiry Date Field
              TextFormField(
                controller: _expiryController,
                readOnly: true,
                onTap: _selectDate,
                decoration: const InputDecoration(
                  labelText: 'Expiry Date *',
                  hintText: 'Select expiry date',
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                validator: (value) {
                  if (_selectedExpiry == null) {
                    return 'Expiry date is required';
                  }
                  if (_selectedExpiry!.isBefore(DateTime.now())) {
                    return 'Expiry date must be in the future';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Location Dropdown
              locationsAsync.when(
                loading: () => const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        SizedBox(width: 12),
                        Text('Loading locations...'),
                      ],
                    ),
                  ),
                ),
                error: (error, stack) => Card(
                  color: Colors.red.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text('Error loading locations: $error'),
                  ),
                ),
                data: (locations) => DropdownButtonFormField<LocationModel>(
                  value: _selectedLocation,
                  decoration: const InputDecoration(
                    labelText: 'Location *',
                    hintText: 'Select storage location',
                    border: OutlineInputBorder(),
                  ),
                  items: locations.map((location) {
                    return DropdownMenuItem<LocationModel>(
                      value: location,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(location.label),
                          Text(
                            '${location.currentLoad}/${location.capacity} (${location.utilizationPercentage.toStringAsFixed(0)}%)',
                            style: TextStyle(
                              fontSize: 12,
                              color: location.isFull ? Colors.red : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (LocationModel? value) {
                    setState(() {
                      _selectedLocation = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return 'Location is required';
                    }
                    return null;
                  },
                ),
              ),
              
              if (_selectedLocation?.isFull == true) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.orange),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.warning, color: Colors.orange),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'This location is at full capacity. Please select a different location.',
                          style: TextStyle(color: Colors.orange),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 32),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _isSubmitting || _selectedLocation?.isFull == true 
                      ? null 
                      : _submitForm,
                  child: _isSubmitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Text('Submit'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}