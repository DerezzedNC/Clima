import 'package:open_meteo_api/open_meteo_api.dart';

void main() async {
  final client = OpenMeteoApiClient();
  
  try {
    // Test location search
    print('Searching for Chicago...');
    final location = await client.locationSearch('Chicago');
    print('Found: ${location.name} (${location.latitude}, ${location.longitude})');
    
    // Test weather fetch
    print('Getting weather for Chicago...');
    final weather = await client.getWeather(
      latitude: location.latitude,
      longitude: location.longitude,
    );
    print('Temperature: ${weather.temperature}°C');
    print('Weather code: ${weather.weatherCode}');
    
  } catch (e) {
    print('Error: $e');
  } finally {
    client.close();
  }
}