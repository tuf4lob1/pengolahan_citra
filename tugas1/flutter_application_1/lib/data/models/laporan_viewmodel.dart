import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/models/laporan_model.dart';
import 'package:flutter_application_1/data/services/laporan_service.dart';

class LaporanViewModel extends ChangeNotifier {
  final LaporanService _laporanService = LaporanService();

  List<LaporanModel> _laporanList = [];
  List<LaporanModel> get laporanList => _laporanList;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> getAllLaporan() async {
    _isLoading = true;
    notifyListeners();

    try {
      _laporanList = await _laporanService.fetchLaporan();
    } catch (e) {
      debugPrint('Error: $e');
    }

    _isLoading = false;
    notifyListeners();
  }
}
