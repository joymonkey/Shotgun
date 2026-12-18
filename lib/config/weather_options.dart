import 'package:flutter/widgets.dart';
import '../l10n/l10n_ext.dart';

class WeatherOption {
  final String id;
  final String label;
  final bool isInclement;

  const WeatherOption({required this.id, required this.label, required this.isInclement});
}

const List<WeatherOption> weatherOptions = [
  WeatherOption(id: 'clear', label: 'Clear / Dry', isInclement: false),
  WeatherOption(id: 'rain_light', label: 'Light Rain / Wet Roads', isInclement: true),
  WeatherOption(id: 'rain_heavy', label: 'Heavy Rain / Downpour', isInclement: true),
  WeatherOption(id: 'snow_ice', label: 'Snow / Ice / Slush', isInclement: true),
  WeatherOption(id: 'fog', label: 'Fog / Low Visibility', isInclement: true),
  WeatherOption(id: 'wind', label: 'High Wind', isInclement: true),
];

String localizedWeatherLabel(BuildContext context, String id) {
  final l10n = context.l10n;
  switch (id) {
    case 'clear':
      return l10n.weatherClear;
    case 'rain_light':
      return l10n.weatherRainLight;
    case 'rain_heavy':
      return l10n.weatherRainHeavy;
    case 'snow_ice':
      return l10n.weatherSnowIce;
    case 'fog':
      return l10n.weatherFog;
    case 'wind':
      return l10n.weatherWind;
    default:
      return id;
  }
}
