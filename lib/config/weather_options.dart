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
