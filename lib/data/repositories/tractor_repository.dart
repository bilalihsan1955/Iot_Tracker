import 'package:latlong2/latlong.dart';
import '../../models/tractor.dart';

class TractorRepository {
  Future<List<Tractor>> getTractors() async {
    return List.from(_sampleTractors);
  }

  List<Tractor> getTractorsSync() => List.from(_sampleTractors);

  static final List<Tractor> _sampleTractors = [
    Tractor(
      id: 'TRC-MALANG-01',
      name: 'Unit Alpha - Ngantang',
      plateNumber: 'N 4567 AA',
      position: const LatLng(-7.855093, 112.452542),
      speedKmh: 4.2,
      engineHours: 124.5,
      status: TractorStatus.active,
      lastUpdate: DateTime.now().subtract(const Duration(minutes: 1)),
      vibration: 2.8,
      isEngineOn: true,
      isGpsOn: true,
      routeHistory: [
        const LatLng(-7.855308, 112.452693),
        const LatLng(-7.855055, 112.452892),
        const LatLng(-7.854972, 112.452817),
        const LatLng(-7.854831, 112.452664),
        const LatLng(-7.854930, 112.452599),
        const LatLng(-7.855013, 112.452490),
        const LatLng(-7.855043, 112.452514),
        const LatLng(-7.854913, 112.452683),
        const LatLng(-7.854942, 112.452724),
        const LatLng(-7.855067, 112.452538),
        const LatLng(-7.855121, 112.452576),
        const LatLng(-7.854981, 112.452755),
        const LatLng(-7.855131, 112.452587),
        const LatLng(-7.855187, 112.452612),
        const LatLng(-7.855001, 112.452801),
        const LatLng(-7.855051, 112.452821),
        const LatLng(-7.855247, 112.452663),
      ],
    ),
    Tractor(
      id: 'TRC-002',
      name: 'Unit Beta',
      plateNumber: 'B 5678 ABC',
      position: const LatLng(-6.2160, 106.8530),
      speedKmh: 0.0,
      engineHours: 189.5,
      status: TractorStatus.idle,
      lastUpdate: DateTime.now().subtract(const Duration(minutes: 5)),
      vibration: 0.1,
      isEngineOn: true,
      isGpsOn: true,
      routeHistory: [
        const LatLng(-6.2150, 106.8520),
        const LatLng(-6.2160, 106.8530),
      ],
    ),
    Tractor(
      id: 'TRC-003',
      name: 'Unit Gamma',
      plateNumber: 'B 9012 DEF',
      position: const LatLng(-6.2060, 106.8390),
      speedKmh: 8.3,
      engineHours: 312.0,
      status: TractorStatus.active,
      lastUpdate: DateTime.now().subtract(const Duration(minutes: 1)),
      vibration: 3.2,
      isEngineOn: true,
      isGpsOn: true,
      routeHistory: [
        const LatLng(-6.2040, 106.8370),
        const LatLng(-6.2060, 106.8390),
      ],
    ),
    Tractor(
      id: 'TRC-004',
      name: 'Unit Delta',
      plateNumber: 'B 3456 GHI',
      position: const LatLng(-6.2120, 106.8480),
      speedKmh: 0.0,
      engineHours: 156.8,
      status: TractorStatus.maintenance,
      lastUpdate: DateTime.now().subtract(const Duration(hours: 2)),
      vibration: 0.0,
      isEngineOn: false,
      isGpsOn: false,
      routeHistory: [],
    ),
    Tractor(
      id: 'TRC-005',
      name: 'Unit Epsilon',
      plateNumber: 'B 7890 JKL',
      position: const LatLng(-6.2000, 106.8420),
      speedKmh: 0.0,
      engineHours: 89.2,
      status: TractorStatus.offline,
      lastUpdate: DateTime.now().subtract(const Duration(days: 1)),
      vibration: 0.0,
      isEngineOn: false,
      isGpsOn: true,
      routeHistory: [],
    ),
  ];
}
