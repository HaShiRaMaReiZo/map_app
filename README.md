# Map App

A Flutter application that displays city boundaries on Google Maps using API data.

## Features

- **Authentication**: Login with username/password
- **Google Maps Integration**: Interactive map with zoom controls and map type switching
- **City Search**: Search for cities and display their boundaries
- **Boundary Visualization**: Display polygon boundaries from API responses
- **State Management**: Uses BLoC pattern with frozen files
- **Persistent Login**: Remembers login state

## Setup Instructions

### 1. Update API Configuration

Before running the app, update the API configuration in `lib/config/api_config.dart`:

```dart
class ApiConfig {
  // Replace this with your actual IPv4 address
  static const String baseUrl = 'http://YOUR_IPV4_ADDRESS:8000';
  
  // API endpoints
  static const String loginEndpoint = '/auth/login';
  static const String regionEndpoint = '/region';
  
  // Google Maps API Key
  static const String googleMapsApiKey = 'AIzaSyBOrtrUi16ADFbipbuu1aX11luN78NrWGA';
}
```

### 2. API Endpoints

The app expects the following API endpoints:

- **Login API**: `POST http://YOUR_IPV4_ADDRESS:8000/auth/login`
  - Request body: `{"username": "string", "password": "string"}`
  - Response: `{"token": "string", "message": "string"}`

- **Region Search API**: `GET http://YOUR_IPV4_ADDRESS:8000/region/{query}`
  - Response format: Same as `yangon_polygon_data.json`

### 3. Google Maps API Key

The Google Maps API key is already configured in:
- `android/app/src/main/AndroidManifest.xml`
- `lib/config/api_config.dart`

### 4. Running the App

```bash
# Get dependencies
flutter packages get

# Generate code (for Freezed models)
flutter packages pub run build_runner build

# Run the app
flutter run
```

## Project Structure

```
lib/
├── bloc/                 # BLoC state management
│   ├── auth_bloc.dart
│   └── map_bloc.dart
├── config/               # Configuration files
│   └── api_config.dart
├── models/               # Data models (Freezed)
│   ├── api_response.dart
│   ├── region.dart
│   └── user.dart
├── screens/              # UI screens
│   ├── login_screen.dart
│   └── map_screen.dart
├── services/             # API services
│   ├── auth_service.dart
│   └── region_service.dart
├── widgets/              # Reusable widgets
│   ├── polygon_renderer.dart
│   └── search_bar_widget.dart
└── main.dart            # App entry point
```

## Dependencies

- `google_maps_flutter`: Google Maps integration
- `flutter_bloc`: State management
- `http`: API calls
- `shared_preferences`: Local storage
- `freezed`: Data models with immutability
- `equatable`: Value equality

## Usage

1. **Login**: Enter username and password to authenticate
2. **Search**: Use the search bar to find cities
3. **View Boundaries**: Selected cities will display their boundaries on the map
4. **Map Controls**: Use zoom controls and switch between map types (Normal, Satellite, Terrain, Hybrid)

## Notes

- The app uses BLoC pattern for state management
- All data models are frozen (immutable) using Freezed
- Login state is persisted using SharedPreferences
- Polygon data is parsed from GeoJSON format
- Error handling includes network errors and API failures