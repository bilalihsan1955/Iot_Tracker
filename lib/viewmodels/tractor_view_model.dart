import 'package:flutter/foundation.dart';
import '../models/tractor.dart';
import '../data/repositories/tractor_repository.dart';

/// ViewModel untuk layar monitoring traktor (MVVM).
/// Menyimpan state dan logika; View hanya menampilkan dan memanggil method ini.
class TractorViewModel extends ChangeNotifier {
  TractorViewModel({TractorRepository? repository})
      : _repository = repository ?? TractorRepository();

  final TractorRepository _repository;

  List<Tractor> _tractors = [];
  Tractor? _selectedTractor;

  List<Tractor> get tractors => List.unmodifiable(_tractors);
  Tractor? get selectedTractor => _selectedTractor;

  int get activeCount =>
      _tractors.where((t) => t.status == TractorStatus.active).length;
  int get idleCount =>
      _tractors.where((t) => t.status == TractorStatus.idle).length;

  /// Load data awal (dipanggil setelah ViewModel dibuat).
  Future<void> loadTractors() async {
    _tractors = await _repository.getTractors();
    notifyListeners();
  }

  /// Load data secara sinkron (untuk inisialisasi).
  void loadTractorsSync() {
    _tractors = _repository.getTractorsSync();
    notifyListeners();
  }

  void setSelectedTractor(Tractor? tractor) {
    if (_selectedTractor?.id == tractor?.id) return;
    _selectedTractor = tractor;
    notifyListeners();
  }

  void updateTractors(List<Tractor> list) {
    _tractors = List.from(list);
    notifyListeners();
  }

  Future<void> refreshTractors() async {
    await loadTractors();
  }
}
