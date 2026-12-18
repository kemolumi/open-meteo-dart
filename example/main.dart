import 'package:open_meteo/open_meteo.dart';

void main() async {
  final weather = WeatherApi(
    userAgent: "My-Flutter-App",
    temperatureUnit: TemperatureUnit.celsius,
  );

  // Hourly variables we're intersted in getting.
  final hourlyInterested = {
    WeatherHourly.temperature_2m,
    WeatherHourly.snowfall
  };

  final response = await weather.request(
    locations: {
      OpenMeteoLocation(
        latitude: 16.16667,
        longitude: 107.83333,
        startDate: DateTime(2026, 6, 1),
        endDate: DateTime(2026, 6, 6),
      )
    },
    hourly: hourlyInterested,
  );

  // Get the only location we requested for.
  final weatherInVietnam = response.segments[0];

  for (final variable in hourlyInterested) {
    // Get the unit and the readings of the requested variable.
    final data = weatherInVietnam.hourlyData[variable]!;

    print("$variable / Unit: ${data.unit}");
    // Map<DateTime, double>
    print("${data.values}\n");
  }

  print("Url used for the request: ${response.urlUsed.toString()}");
}
