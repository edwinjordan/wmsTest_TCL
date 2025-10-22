# Cold Room Monitoring & Inventory Management System

A Flutter application for monitoring cold room temperatures and managing inventory with inbound processing capabilities.

## Features

### 1. Dashboard
- **Real-time Temperature Monitoring**: Displays current temperatures for 3 cold rooms (COLD-01/02/03)
- **Automatic Polling**: Updates every 7 seconds via mock API
- **Temperature Alerts**: Highlights temperatures outside safe range (-20°C to -16°C) with red indicators
- **Quick Actions**: Direct navigation to Inbound and Inventory screens
- **Responsive UI**: Pull-to-refresh functionality

### 2. Inbound (Barang Masuk)
- **Comprehensive Form**: Input fields for SKU, Batch, Expiry Date, Quantity, and Location
- **Barcode Scanner Simulation**: "Scan" button generates dummy SKUs for testing
- **Smart Validation**: 
  - All fields are required
  - Quantity must be > 0
  - Expiry date must be in the future
  - Location capacity checking
- **Location Management**: Dropdown shows available locations with capacity indicators
- **Capacity Prevention**: Submit button disabled when selected location is full
- **Real-time Feedback**: Success/error messages with loading states

### 3. Inventory List
- **Search Functionality**: Search by SKU, Location, or Batch number
- **Expiry Management**: 
  - Near-expiry badge for items < 30 days
  - Expired badge for past-due items
- **Statistics Dashboard**: Shows total items, near-expiry, and expired counts
- **Detailed Item Cards**: Complete information including timestamps
- **Empty State Handling**: Guided user experience when no items exist

### 4. Scanner (Bonus Feature)
- **Simulated Scanner Interface**: Realistic scanning UI with animations
- **Random SKU Generation**: Creates mock SKUs for testing
- **Visual Feedback**: Scanning animation with success confirmation
- **Seamless Integration**: Returns scanned SKU to inbound form

## Technical Implementation

### Architecture
- **Clean Architecture**: Structured with `data/`, `domain/`, and `presentation/` layers
- **State Management**: Riverpod for reactive state management
- **Navigation**: GoRouter for declarative routing
- **JSON Serialization**: Code generation for model serialization

### State Management Choice: Riverpod
**Why Riverpod was chosen:**
- **Compile-time Safety**: No runtime errors from provider access
- **Better Testing**: Easier to mock and test providers
- **Performance**: Granular rebuilds only when specific data changes
- **Modern Syntax**: Cleaner and more readable than Provider
- **Automatic Disposal**: Handles lifecycle management automatically

### Mock API Services
- **GET /temperatures**: Returns current temperature data for all cold rooms
- **GET /locations**: Returns available storage locations with capacity info
- **POST /inbound**: Simulates successful inbound processing (95% success rate)
- **Realistic Delays**: Network simulation with random delays
- **Error Handling**: Occasional failures to test error states

## Project Structure

```
lib/
├── data/
│   ├── models/
│   │   ├── temperature_model.dart
│   │   ├── location_model.dart
│   │   └── inventory_item_model.dart
│   └── services/
│       └── mock_api_service.dart
├── presentation/
│   ├── navigation/
│   │   └── app_router.dart
│   ├── providers/
│   │   ├── temperature_provider.dart
│   │   ├── locations_provider.dart
│   │   └── inventory_provider.dart
│   ├── screens/
│   │   ├── dashboard_screen.dart
│   │   ├── inbound_screen.dart
│   │   ├── inventory_screen.dart
│   │   └── scanner_screen.dart
│   └── widgets/
│       ├── temperature_card.dart
│       └── inventory_item_card.dart
└── main.dart
```

## Dependencies

- **flutter_riverpod**: State management
- **go_router**: Navigation and routing
- **http**: HTTP client for API calls
- **json_annotation**: JSON serialization annotations
- **intl**: Date formatting and internationalization
- **build_runner**: Code generation
- **json_serializable**: JSON serialization code generation

## Acceptance Criteria ✅

### Dashboard
- ✅ Displays temperatures for 3 cold rooms
- ✅ Shows red badge/indicator when temperatures are outside safe range (-20°C to -16°C)
- ✅ Polling runs automatically every 7 seconds
- ✅ Polling stops when navigating away from dashboard

### Inbound Form
- ✅ Validation: All fields required, Qty > 0, Expiry >= today
- ✅ "Scan" button fills SKU with dummy value
- ✅ Location dropdown reads from mock GET /locations
- ✅ Submit disabled when location is at capacity
- ✅ Successfully adds items to inventory list

### Inventory List
- ✅ Search functionality by SKU and Location
- ✅ Near-expiry badge for items < 30 days
- ✅ Data persists in state during app session

### UX Requirements
- ✅ Flow from Dashboard → Inbound → Submit achievable in ≤ 3 taps
- ✅ Consistent Material 3 design system
- ✅ Loading, error, and empty states handled
- ✅ Responsive and intuitive interface

## Bonus Features Implemented

- ✅ **Pull-to-refresh** on Dashboard and Inventory screens
- ✅ **Fake Scanner** with separate route and realistic animations
- ✅ **Smooth animations** for temperature updates and scanning
- ✅ **Error handling** with retry mechanisms
- ✅ **Empty state management** with helpful guidance

## Running the Application

1. **Install Dependencies**:
   ```bash
   flutter pub get
   ```

2. **Generate Code**:
   ```bash
   dart run build_runner build
   ```

3. **Run the App**:
   ```bash
   flutter run
   ```

## Usage Flow

1. **Start**: App opens to Dashboard showing real-time temperatures
2. **Monitor**: Watch temperature updates every 7 seconds with alert indicators
3. **Add Items**: Navigate to Inbound (≤ 3 taps from Dashboard)
4. **Scan**: Use scanner to generate SKU or enter manually
5. **Submit**: Fill form and submit (validates location capacity)
6. **Review**: Check Inventory list with search and expiry tracking

## Testing

Basic widget test included for app initialization. The modular architecture makes it easy to add comprehensive unit tests for:
- Model serialization/deserialization
- Provider state management
- Mock API service responses
- Form validation logic

## Future Enhancements

- Offline-first capability with local database
- Real barcode scanning integration
- Push notifications for temperature alerts
- Export functionality for inventory reports
- Multi-language support
- Advanced filtering and sorting options
