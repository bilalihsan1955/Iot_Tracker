import 'package:latlong2/latlong.dart';

/// Model entity traktor (MVVM - data only).
enum TractorStatus { active, idle, maintenance, offline }

class Tractor {
  final String id;
  final String name;
  final String plateNumber;
  final LatLng position;
  final double speedKmh;
  final double engineHours;
  final TractorStatus status;
  final DateTime lastUpdate;
  
  // New Fields
  final double vibration; // G-force or intensity
  final bool isEngineOn;
  final bool isGpsOn;
  final List<LatLng> routeHistory; // For drawing polylines on map

  const Tractor({
    required this.id,
    required this.name,
    required this.plateNumber,
    required this.position,
    required this.speedKmh,
    required this.engineHours,
    required this.status,
    required this.lastUpdate,
    required this.vibration,
    required this.isEngineOn,
    required this.isGpsOn,
    this.routeHistory = const [],
  });

  String get statusLabel {
    switch (status) {
      case TractorStatus.active:
        return 'Aktif';
      case TractorStatus.idle:
        return 'Idle';
      case TractorStatus.maintenance:
        return 'Maintenance';
      case TractorStatus.offline:
        return 'Offline';
    }
  }
}
