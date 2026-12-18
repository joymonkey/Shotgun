import 'package:flutter/widgets.dart';
import '../l10n/l10n_ext.dart';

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

String localizedRoadTypeLabel(BuildContext context, String id) {
  final l10n = context.l10n;
  switch (id) {
    case 'parking_lot':
      return l10n.roadParkingLot;
    case 'residential':
      return l10n.roadResidential;
    case 'urban':
      return l10n.roadUrban;
    case 'rural':
      return l10n.roadRural;
    case 'highway':
      return l10n.roadHighway;
    default:
      return id;
  }
}

String formatLocalizedRoadTypes(BuildContext context, List<String> ids) {
  if (ids.isEmpty) return '';
  return ids.map((id) => localizedRoadTypeLabel(context, id)).join(', ');
}
