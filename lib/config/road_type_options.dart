class RoadTypeOption {
  final String id;
  final String label;

  const RoadTypeOption({
    required this.id,
    required this.label,
  });
}

const List<RoadTypeOption> roadTypeOptions = [
  RoadTypeOption(id: 'parking_lot', label: 'Parking Lot'),
  RoadTypeOption(id: 'residential', label: 'Residential'),
  RoadTypeOption(id: 'urban', label: 'Urban / Multi-Lane'),
  RoadTypeOption(id: 'rural', label: 'Rural / Country'),
  RoadTypeOption(id: 'highway', label: 'Highway / Expressway'),
];

String formatRoadTypes(List<String> ids) {
  if (ids.isEmpty) return '';
  return ids.map((id) {
    final match = roadTypeOptions.where((opt) => opt.id == id);
    return match.isNotEmpty ? match.first.label : id;
  }).join(', ');
}
