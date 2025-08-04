# Nepal Weather App

A Flutter weather application that displays weather information for major cities across Nepal. The app features a beautiful UI with location selection, real-time weather data, and weather history tracking.

## Features

### 🌍 Location Selection
- Dropdown menu with 15 major Nepali cities
- Cities include: Kathmandu, Pokhara, Lalitpur, Bharatpur, Biratnagar, Birgunj, Dharan, Butwal, Hetauda, Nepalgunj, Itahari, Dhangadhi, Bhaktapur, Janakpur, and Bhairahawa
- Uses precise coordinates for accurate weather data

### 🌤️ Weather Information
- Current temperature in Celsius
- "Feels like" temperature
- Weather description (e.g., "clear sky", "rain")
- Humidity percentage
- Wind speed in m/s
- Beautiful weather display cards

### 📱 User Interface
- Modern gradient background
- Card-based design with shadows
- Loading indicators
- Responsive layout
- Weather history with timestamps

### 🔥 Firebase Integration
- User authentication
- Weather history storage
- Real-time data synchronization
- User-specific weather records

## Setup Instructions

### 1. API Key Configuration
You need to get a free API key from OpenWeatherMap:

1. Go to [OpenWeatherMap](https://openweathermap.org/api)
2. Sign up for a free account
3. Get your API key
4. Replace `'YOUR_API_KEY'` in `lib/services/weather_service.dart` with your actual API key

```dart
// In weather_service.dart, line 25 and 47
final apiKey = 'YOUR_ACTUAL_API_KEY_HERE';
```

### 2. Firebase Setup
The app is already configured with Firebase. Make sure you have:
- Firebase project set up
- Authentication enabled
- Firestore database created
- Security rules configured

### 3. Dependencies
Make sure your `pubspec.yaml` includes:
```yaml
dependencies:
  flutter:
    sdk: flutter
  firebase_core: ^latest_version
  firebase_auth: ^latest_version
  cloud_firestore: ^latest_version
  http: ^latest_version
```

### 4. Run the App
```bash
flutter pub get
flutter run
```

## How to Use

1. **Launch the app** - You'll see the login/signup screen
2. **Authenticate** - Create an account or sign in
3. **Select a city** - Choose from the dropdown of Nepali cities
4. **Get weather** - Tap the "Get Weather" button to fetch current weather
5. **View history** - Scroll down to see your weather search history
6. **Delete entries** - Tap the delete icon to remove history items

## Technical Details

### Weather Service
- Uses OpenWeatherMap API
- Fetches weather by coordinates for accuracy
- Handles errors gracefully
- Returns comprehensive weather data

### Data Structure
Weather data includes:
- Temperature (°C)
- Feels like temperature
- Humidity (%)
- Wind speed (m/s)
- Weather description
- City name
- Country code

### Firebase Collections
- `weather_history`: Stores user weather searches
- Fields: city, temperature, description, humidity, wind_speed, feels_like, timestamp, userId

## Customization

### Adding More Cities
To add more Nepali cities, edit the `nepaliCities` list in `weather_service.dart`:

```dart
static const List<Map<String, dynamic>> nepaliCities = [
  {'name': 'New City', 'lat': 27.1234, 'lon': 85.5678},
  // ... existing cities
];
```

### UI Customization
- Colors: Modify the gradient colors in `home_page.dart`
- Layout: Adjust padding and spacing values
- Icons: Change weather detail icons in the `_buildWeatherDetail` method

## Troubleshooting

### Common Issues
1. **Weather not loading**: Check your API key and internet connection
2. **Firebase errors**: Ensure Firebase is properly configured
3. **Build errors**: Run `flutter clean` and `flutter pub get`

### API Limits
- OpenWeatherMap free tier: 1000 calls/day
- Consider implementing caching for production use

## Future Enhancements

- Weather forecasts (5-day)
- Weather alerts
- Location-based weather
- Weather maps
- Push notifications
- Offline support
- Multiple language support (Nepali)

## License

This project is open source and available under the MIT License.
