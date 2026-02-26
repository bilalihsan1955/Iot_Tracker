import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:remixicon/remixicon.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/tractor_map.dart';
import '../../viewmodels/tractor_view_model.dart';
import '../../core/providers/theme_provider.dart';

class StrategicScreen extends StatelessWidget {
  const StrategicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildStrategicStats(context),
                    const SizedBox(height: 24),
                    _buildImpactAnalysis(context),
                    const SizedBox(height: 24),
                    const _SectionTitle(title: 'Hectare Coverage — Cakupan Lahan Harian'),
                    _buildCoverageChart(context),
                    const SizedBox(height: 24),
                    const _SectionTitle(title: 'Fuel Efficiency Monitoring'),
                    _buildFuelChart(context),
                    const SizedBox(height: 24),
                    const _SectionTitle(title: 'Smart Geofencing — Anti Pencurian'),
                    _buildGeofencingSection(context),
                    const SizedBox(height: 24),
                    const _SectionTitle(title: 'Analisis Kinerja & Anomali'),
                    _buildPerformanceSection(context),
                    const SizedBox(height: 24),
                    const _SectionTitle(title: 'Utilization Rate'),
                    _buildUtilizationSection(context),
                    const SizedBox(height: 24),
                    const _SectionTitle(title: 'Maintenance & Health Record'),
                    _buildMaintenanceSection(context),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _SimpleBottomNavBar(),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        final theme = Theme.of(context);
        return Container(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            border: Border(bottom: BorderSide(color: theme.dividerColor.withOpacity(0.05))),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Remix.shield_star_line, color: AppTheme.primary, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Strategic Dashboard', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
                    Text('Monitoring & Analisis Strategis Alsintan', style: TextStyle(color: AppTheme.onSurfaceMuted, fontSize: 12, fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
              IconButton(
                style: IconButton.styleFrom(
                  foregroundColor: themeProvider.isDarkMode(context) ? Colors.amber : Colors.indigo,
                ),
                icon: Icon(
                  themeProvider.isDarkMode(context) ? Remix.sun_line : Remix.moon_line,
                  size: 22,
                  color: themeProvider.isDarkMode(context) ? Colors.amber : Colors.indigo,
                ),
                onPressed: themeProvider.toggleTheme,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStrategicStats(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      physics: const ClampingScrollPhysics(),
      child: Row(
        children: [
          _StatCard(label: 'Total Alsintan', value: '1', color: Colors.teal),
          _StatCard(label: 'Total Data Log', value: '636', color: Colors.blue),
          _StatCard(label: 'Total BBM (L)', value: '117.2', color: Colors.green),
          _StatCard(label: 'Rata-rata Skor', value: '61.8', color: Colors.orange),
          _StatCard(label: 'Anomali Belum Resolved', value: '6', color: Colors.red),
          _StatCard(label: 'Total Biaya Perbaikan', value: 'Rp 5,725,000', color: Colors.purple),
        ],
      ),
    );
  }

  Widget _buildImpactAnalysis(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: theme.dividerColor.withOpacity(0.08)),
        boxShadow: AppTheme.getSoftShadow(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(children: [Icon(Remix.funds_box_line, color: Colors.orange, size: 20), SizedBox(width: 10), Text('Impact Analysis & ROI', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16))]),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.green.withOpacity(0.08), borderRadius: BorderRadius.circular(16)),
            child: const Text('Dengan monitoring IoT, estimasi penghematan BBM 24.6%, penurunan downtime 29.9%, dan peningkatan utilisasi 18.8%. Total biaya perbaikan tercatat Rp 5,725,000.', style: TextStyle(fontSize: 13, height: 1.5, fontWeight: FontWeight.w500, color: Colors.green)),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(child: _ImpactStat(label: 'Penghematan BBM', value: '-24.6%', icon: Remix.gas_station_line, color: Colors.red)),
              const Expanded(child: _ImpactStat(label: 'Penurunan Downtime', value: '-29.9%', icon: Remix.tools_line, color: Colors.blue)),
              const Expanded(child: _ImpactStat(label: 'Peningkatan Utilisasi', value: '+18.8%', icon: Remix.line_chart_line, color: Colors.green)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildCoverageChart(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(24),
      height: 280,
      decoration: BoxDecoration(color: theme.cardTheme.color, borderRadius: BorderRadius.circular(28), border: Border.all(color: theme.dividerColor.withOpacity(0.08)), boxShadow: AppTheme.getSoftShadow(context)),
      child: Stack(
        children: [
          BarChart(BarChartData(
            alignment: BarChartAlignment.spaceAround,
            maxY: 10,
            barGroups: [
              BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 5, color: Colors.teal.withOpacity(0.5), width: 20, borderRadius: BorderRadius.circular(4))]),
              BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 4.2, color: Colors.teal.withOpacity(0.5), width: 20, borderRadius: BorderRadius.circular(4))]),
              BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 2.5, color: Colors.teal.withOpacity(0.5), width: 20, borderRadius: BorderRadius.circular(4))]),
              BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 7.2, color: Colors.teal.withOpacity(0.5), width: 20, borderRadius: BorderRadius.circular(4))]),
              BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 5.8, color: Colors.teal.withOpacity(0.5), width: 20, borderRadius: BorderRadius.circular(4))]),
              BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 6.5, color: Colors.teal.withOpacity(0.5), width: 20, borderRadius: BorderRadius.circular(4))]),
              BarChartGroupData(x: 6, barRods: [BarChartRodData(toY: 7.0, color: Colors.teal.withOpacity(0.5), width: 20, borderRadius: BorderRadius.circular(4))]),
            ],
            titlesData: FlTitlesData(
              topTitles: const AxisTitles(),
              rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 32, getTitlesWidget: (v, m) => Text('${(v * 4).toInt()}', style: const TextStyle(fontSize: 10, color: Colors.blue)))),
              bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, m) => Padding(padding: const EdgeInsets.only(top: 8), child: Text('2026-02-${15 + v.toInt()}', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceMuted))))),
              leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 32, getTitlesWidget: (v, m) => Text('${v.toInt()}', style: const TextStyle(fontSize: 10, color: AppTheme.onSurfaceMuted)))),
            ),
            gridData: FlGridData(show: true, drawVerticalLine: false, horizontalInterval: 2, getDrawingHorizontalLine: (v) => FlLine(color: theme.dividerColor.withOpacity(0.05))),
            borderData: FlBorderData(show: false),
          )),
          LineChart(LineChartData(
            maxY: 40,
            lineBarsData: [
              LineChartBarData(
                spots: const [FlSpot(0, 5), FlSpot(1, 9.2), FlSpot(2, 11.7), FlSpot(3, 18.9), FlSpot(4, 24.7), FlSpot(5, 31.2), FlSpot(6, 38.2)],
                isCurved: true, color: Colors.blue, barWidth: 2, dotData: const FlDotData(show: true),
              )
            ],
            titlesData: const FlTitlesData(show: false),
            gridData: const FlGridData(show: false),
            borderData: FlBorderData(show: false),
          )),
        ],
      ),
    );
  }

  Widget _buildFuelChart(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(24),
      height: 280,
      decoration: BoxDecoration(color: theme.cardTheme.color, borderRadius: BorderRadius.circular(28), border: Border.all(color: theme.dividerColor.withOpacity(0.08)), boxShadow: AppTheme.getSoftShadow(context)),
      child: Stack(
        children: [
          BarChart(BarChartData(
            alignment: BarChartAlignment.spaceAround,
            maxY: 12,
            barGroups: [
              BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 5, color: Colors.teal.withOpacity(0.5), width: 15)]),
              BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 8.5, color: Colors.teal.withOpacity(0.5), width: 15)]),
              BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 4.5, color: Colors.teal.withOpacity(0.5), width: 15)]),
              BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 6.2, color: Colors.teal.withOpacity(0.5), width: 15)]),
              BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 11.5, color: Colors.teal.withOpacity(0.5), width: 15)]),
              BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 7.5, color: Colors.teal.withOpacity(0.5), width: 15)]),
              BarChartGroupData(x: 6, barRods: [BarChartRodData(toY: 8.5, color: Colors.teal.withOpacity(0.5), width: 15)]),
            ],
            titlesData: FlTitlesData(
              topTitles: const AxisTitles(),
              rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 32, getTitlesWidget: (v, m) => Text('${(v / 2).toInt()}', style: const TextStyle(fontSize: 10, color: Colors.red)))),
              bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, m) => Padding(padding: const EdgeInsets.only(top: 8), child: Text('${21 - v.toInt()} Feb', style: const TextStyle(fontSize: 10))))),
            ),
            gridData: const FlGridData(show: false),
            borderData: FlBorderData(show: false),
          )),
          LineChart(LineChartData(
            maxY: 6,
            lineBarsData: [
              LineChartBarData(
                spots: const [FlSpot(0, 1), FlSpot(1, 2.2), FlSpot(2, 1.5), FlSpot(3, 2.3), FlSpot(4, 5.8), FlSpot(5, 2.1), FlSpot(6, 1.2)],
                isCurved: true, color: Colors.red, barWidth: 2, dotData: const FlDotData(show: true),
              )
            ],
            titlesData: const FlTitlesData(show: false),
            gridData: const FlGridData(show: false),
            borderData: FlBorderData(show: false),
          )),
        ],
      ),
    );
  }

  Widget _buildGeofencingSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1.8,
            child: Consumer<TractorViewModel>(
              builder: (context, provider, _) => Container(
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(28), border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.1))),
                clipBehavior: Clip.antiAlias,
                child: TractorMap(tractors: provider.tractors, selectedTractor: provider.selectedTractor),
              ),
            ),
          ),
          const SizedBox(height: 20),
          DataTableCardWithTools(
            title: 'Geofence Alerts',
            icon: Remix.alarm_warning_line,
            headers: const ['Waktu', 'Alat', 'Tipe', 'Pesan'],
            rows: const [
              ['19 Feb 2026, 10:01', 'ESP32-DUMMY-001', 'EXIT', 'Alat ESP32-DUMMY-001 keluar dari zona kerja'],
              ['20 Feb 2026, 10:01', 'ESP32-DUMMY-001', 'ENTER', 'Alat ESP32-DUMMY-001 masuk ke zona kerja'],
              ['20 Feb 2026, 22:01', 'ESP32-DUMMY-001', 'EXIT', 'Alat ESP32-DUMMY-001 keluar dari zona kerja'],
            ],
            badgeKeys: const ['EXIT', 'ENTER'],
            typeColors: {'EXIT': Colors.red, 'ENTER': Colors.green},
            filterColumnIndex: 2,
            rowsPerPage: 5,
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          DataTableCardWithTools(
            title: 'Rapor Kinerja Kelompok Tani (Gamification)',
            icon: Remix.medal_line,
            headers: const ['#', 'Kelompok Tani', 'Desa', 'Periode', 'Keaktifan', 'Perawatan', 'Total', 'Grade', 'Catatan'],
            rows: const [
              ['1', 'Kelompok Tani Merah', 'Desa Suka Maju', '2026-Q1', '41.2', '72.8', '53.8', 'D', '-'],
              ['2', 'Kelompok Tani Hijau', 'Desa Makmur', '2026-Q1', '41.3', '68.5', '52.2', 'D', '-'],
              ['3', 'Kelompok Tani Hijau', 'Desa Makmur', '2025-Q4', '93.8', '64.5', '82.1', 'B', 'Baik, perlu sedikit peningkatan'],
              ['4', 'Kelompok Tani Merah', 'Desa Suka Maju', '2025-Q4', '59', '59.6', '59.2', 'C', 'Cukup, perlu pembinaan lebih lanjut'],
            ],
            badgeKeys: const ['A', 'B', 'C', 'D'],
            typeColors: {'A': Colors.green, 'B': Colors.blue, 'C': Colors.orange, 'D': Colors.red},
            isCircleBadge: true,
            filterColumnIndex: 7,
            rowsPerPage: 5,
          ),
          const SizedBox(height: 20),
          DataTableCardWithTools(
            title: 'Anomaly Detection System',
            icon: Remix.error_warning_line,
            headers: const ['Waktu', 'Alat', 'Tipe', 'Severity', 'Deskripsi', 'Status'],
            rows: const [
              ['19 Feb 2026, 16:01', 'ESP32-DUMMY-001', 'location jump', 'HIGH', 'Lokasi GPS melompat 50km dalam 5 menit', 'RESOLVED'],
              ['19 Feb 2026, 22:01', 'ESP32-DUMMY-001', 'weekend usage', 'HIGH', 'Alat digunakan hari Minggu pukul 23:00', 'RESOLVED'],
              ['20 Feb 2026, 04:01', 'ESP32-DUMMY-001', 'maintenance skip', 'MEDIUM', 'Ganti oli terlambat 50 jam kerja', 'OPEN'],
              ['20 Feb 2026, 10:01', 'ESP32-DUMMY-001', 'rpm anomaly', 'LOW', 'RPM >3500 selama 30 menit berturut-turut', 'OPEN'],
              ['20 Feb 2026, 16:01', 'ESP32-DUMMY-001', 'idle berlebih', 'MEDIUM', 'Mesin hidup 4 jam tapi tidak bergerak', 'OPEN'],
              ['20 Feb 2026, 22:01', 'ESP32-DUMMY-001', 'geofence breach', 'MEDIUM', 'Alat keluar zona kerja 3x dalam seminggu', 'OPEN'],
            ],
            badgeKeys: const ['HIGH', 'MEDIUM', 'LOW', 'RESOLVED', 'OPEN'],
            typeColors: {'HIGH': Colors.red, 'MEDIUM': Colors.orange, 'LOW': Colors.blue, 'RESOLVED': Colors.green, 'OPEN': Colors.red},
            filterColumnIndex: 5,
            rowsPerPage: 5,
          ),
        ],
      ),
    );
  }

  Widget _buildUtilizationSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: DataTableCardWithTools(
        title: 'Utilization Rate',
        icon: Remix.line_chart_line,
        headers: const ['Alat', 'Hari Aktif', 'Est. Jam', 'Utilisasi', 'Status'],
        rows: const [
          ['Traktor Dummy', '7', '53h', '75.7%', 'TINGGI'],
        ],
        badgeKeys: const ['TINGGI', 'SEDANG', 'RENDAH'],
        typeColors: {'TINGGI': Colors.green, 'SEDANG': Colors.orange, 'RENDAH': Colors.red},
        progressColumns: const {3: 0.757},
        rowsPerPage: 5,
      ),
    );
  }

  Widget _buildMaintenanceSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          DataTableCardWithTools(
            title: 'Predictive Maintenance Alert',
            icon: Remix.settings_line,
            headers: const ['Alat', 'Tipe', 'Progress Jam Kerja', 'Status'],
            rows: const [
              ['ESP32-DUMMY-001', 'Cek Sistem Elektrikal', '150/200h', 'DONE'],
              ['ESP32-DUMMY-001', 'Ganti Oli Transmisi', '450/500h', 'PENDING'],
              ['ESP32-DUMMY-001', 'Kalibrasi Injector', '700/750h', 'OVERDUE'],
              ['ESP32-DUMMY-001', 'Servis Radiator', '90/100h', 'DONE'],
              ['ESP32-DUMMY-001', 'Ganti V-Belt', '480/500h', 'DONE'],
              ['ESP32-DUMMY-001', 'Ganti Filter Udara', '250/400h', 'PENDING'],
            ],
            badgeKeys: const ['DONE', 'PENDING', 'OVERDUE'],
            typeColors: {'DONE': Colors.green, 'PENDING': Colors.orange, 'OVERDUE': Colors.red},
            progressColumns: const {2: 0.75},
            filterColumnIndex: 3,
            rowsPerPage: 5,
          ),
          const SizedBox(height: 20),
          DataTableCardWithTools(
            title: 'Digital Health Record (Kartu Riwayat)',
            icon: Remix.heart_pulse_line,
            headers: const ['Tanggal', 'Alat', 'Tipe', 'Deskripsi', 'Biaya', 'Teknisi'],
            rows: const [
              ['03 Jan 2026', 'ESP32-DUMMY-001', 'penggantian', 'Ganti aki 12V 45AH', 'Rp 650,000', 'Toko Aki Sentosa'],
              ['10 Jan 2026', 'ESP32-DUMMY-001', 'perbaikan', 'Ganti ban belakang kanan', 'Rp 1,200,000', 'Toko Ban Jaya'],
              ['17 Jan 2026', 'ESP32-DUMMY-001', 'kerusakan', 'Roda belakang kanan bocor', '-', '-'],
              ['24 Jan 2026', 'ESP32-DUMMY-001', 'perbaikan', 'Perbaiki starter motor', 'Rp 275,000', 'Pak Budi'],
              ['31 Jan 2026', 'ESP32-DUMMY-001', 'penggantian', 'Ganti pompa injeksi baru', 'Rp 2,800,000', 'Dealer Kubota'],
              ['07 Feb 2026', 'ESP32-DUMMY-001', 'perbaikan', 'Las rangka depan retak', 'Rp 350,000', 'Bengkel Maju'],
              ['14 Feb 2026', 'ESP32-DUMMY-001', 'kerusakan', 'Radiator pecah karena overheat', '-', '-'],
              ['21 Feb 2026', 'ESP32-DUMMY-001', 'perbaikan', 'Ganti seal hydraulic bocor', 'Rp 450,000', 'Pak Joko'],
            ],
            badgeKeys: const ['penggantian', 'perbaikan', 'kerusakan'],
            typeColors: {'penggantian': Colors.blue, 'perbaikan': Colors.green, 'kerusakan': Colors.red},
            filterColumnIndex: 2,
            rowsPerPage: 5,
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _StatCard({required this.label, required this.value, required this.color});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 160, margin: const EdgeInsets.only(right: 14), padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: theme.cardTheme.color, borderRadius: BorderRadius.circular(20), border: Border(left: BorderSide(color: color, width: 5)), boxShadow: AppTheme.getSoftShadow(context)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.onSurfaceMuted, fontWeight: FontWeight.bold, letterSpacing: 0.2)),
      ]),
    );
  }
}

class _ImpactStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  const _ImpactStat({required this.label, required this.value, required this.icon, required this.color});
  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: color.withOpacity(0.08), shape: BoxShape.circle), child: Icon(icon, color: color, size: 20)),
      const SizedBox(height: 10),
      Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14)),
      const SizedBox(height: 4),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 12, color: AppTheme.onSurfaceMuted, fontWeight: FontWeight.bold),
        ),
      ),
    ],
  );
}

/// Tabel dengan search, filter, jumlah, dan pagination.
class DataTableCardWithTools extends StatefulWidget {
  final String title;
  final IconData icon;
  final List<String> headers;
  final List<List<String>> rows;
  final List<String> badgeKeys;
  final Map<String, Color>? typeColors;
  final Map<int, double>? progressColumns;
  final bool isCircleBadge;
  /// Indeks kolom untuk filter dropdown (null = tidak ada filter).
  final int? filterColumnIndex;
  final int rowsPerPage;
  /// Sembunyikan tombol "Buka di halaman baru" (mis. saat sudah di halaman detail).
  final bool showOpenInNewPage;

  const DataTableCardWithTools({
    super.key,
    required this.title,
    required this.icon,
    required this.headers,
    required this.rows,
    required this.badgeKeys,
    this.typeColors,
    this.progressColumns,
    this.isCircleBadge = false,
    this.filterColumnIndex,
    this.rowsPerPage = 5,
    this.showOpenInNewPage = true,
  });

  @override
  State<DataTableCardWithTools> createState() => _DataTableCardWithToolsState();
}

class _DataTableCardWithToolsState extends State<DataTableCardWithTools> {
  final TextEditingController _searchController = TextEditingController();
  final Map<int, String?> _filterValues = {};
  int _currentPage = 1;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Kolom yang punya nilai badge/berwarna → tampilkan filter untuk masing-masing.
  List<int> _getFilterableColumns() {
    if (widget.rows.isEmpty || widget.headers.isEmpty) return [];
    final cols = <int>{};
    for (var row in widget.rows) {
      for (var i = 0; i < row.length && i < widget.headers.length; i++) {
        if (widget.badgeKeys.contains(row[i])) cols.add(i);
      }
    }
    final list = cols.toList()..sort();
    return list;
  }

  List<List<String>> _getFilteredRows() {
    final filterCols = _getFilterableColumns();
    var list = widget.rows.where((row) {
      final query = _searchController.text.trim().toLowerCase();
      if (query.isNotEmpty) {
        final match = row.any((cell) => cell.toLowerCase().contains(query));
        if (!match) return false;
      }
      for (final col in filterCols) {
        final selected = _filterValues[col];
        if (selected != null && row.length > col && row[col] != selected) return false;
      }
      return true;
    }).toList();
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filterableColumns = _getFilterableColumns();
    final filtered = _getFilteredRows();
    final total = filtered.length;
    final totalPages = (total / widget.rowsPerPage).ceil().clamp(1, 0x7fffffff);
    final start = ((_currentPage - 1) * widget.rowsPerPage).clamp(0, total);
    final end = (_currentPage * widget.rowsPerPage).clamp(0, total);
    final pageRows = filtered.skip(start).take(widget.rowsPerPage).toList();

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      behavior: HitTestBehavior.deferToChild,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: theme.cardTheme.color,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: theme.dividerColor.withOpacity(0.08)),
          boxShadow: AppTheme.getSoftShadow(context),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(widget.icon, size: 18, color: AppTheme.primary),
                const SizedBox(width: 10),
                Expanded(child: Text(widget.title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15))),
                if (widget.showOpenInNewPage)
                  IconButton(
                    tooltip: 'Buka di halaman baru',
                    onPressed: () {
                      final config = StrategicTableConfig(
                        title: widget.title,
                        icon: widget.icon,
                        headers: widget.headers,
                        rows: widget.rows,
                        badgeKeys: widget.badgeKeys,
                        typeColors: widget.typeColors,
                        progressColumns: widget.progressColumns,
                        isCircleBadge: widget.isCircleBadge,
                        filterColumnIndex: widget.filterColumnIndex,
                        rowsPerPage: widget.rowsPerPage,
                      );
                      context.push('/strategic/table', extra: config);
                    },
                    icon: const Icon(Remix.fullscreen_line, size: 20),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            // Search
            TextField(
              controller: _searchController,
              onChanged: (_) => setState(() => _currentPage = 1),
              decoration: InputDecoration(
                hintText: 'Cari...',
                prefixIcon: const Icon(Remix.search_line, size: 18),
                isDense: true,
                filled: true,
                fillColor: theme.scaffoldBackgroundColor,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: theme.dividerColor.withOpacity(0.2))),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: theme.dividerColor.withOpacity(0.2))),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppTheme.primary, width: 1.5)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              ),
            ),
            if (filterableColumns.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text('Filter', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.onSurfaceMuted)),
              const SizedBox(height: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: filterableColumns.map((col) {
                  final values = widget.rows
                      .map((r) => r.length > col ? r[col] : '')
                      .where((v) => v.isNotEmpty && widget.badgeKeys.contains(v))
                      .toSet()
                      .toList();
                  values.sort();
                  final selected = _filterValues[col];
                  final label = col < widget.headers.length ? widget.headers[col] : 'Kolom $col';
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _FilterDropdown(
                      label: label,
                      value: selected,
                      options: values,
                      typeColors: widget.typeColors,
                      onChanged: (v) => setState(() {
                        _filterValues[col] = v;
                        _currentPage = 1;
                      }),
                    ),
                  );
                }).toList(),
              ),
            ],
          const SizedBox(height: 8),
          Text('Menampilkan ${total == 0 ? 0 : start + 1} - $end dari $total data', style: const TextStyle(fontSize: 12, color: AppTheme.onSurfaceMuted, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: _DataTableCard(
              title: '',
              icon: widget.icon,
              headers: widget.headers,
              rows: pageRows,
              badgeKeys: widget.badgeKeys,
              typeColors: widget.typeColors,
              progressColumns: widget.progressColumns,
              isCircleBadge: widget.isCircleBadge,
              hideTitle: true,
            ),
          ),
          if (totalPages > 1) ...[
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: _currentPage > 1 ? () => setState(() => _currentPage--) : null,
                  icon: const Icon(Remix.arrow_left_s_line, size: 20),
                ),
                Text('Halaman $_currentPage / $totalPages', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                IconButton(
                  onPressed: _currentPage < totalPages ? () => setState(() => _currentPage++) : null,
                  icon: const Icon(Remix.arrow_right_s_line, size: 20),
                ),
              ],
            ),
          ],
        ],
      ),
    ),
    );
  }
}

/// Huruf awal kapital saja untuk teks badge.
String _capitalizeFirst(String s) {
  if (s.isEmpty) return s;
  return s[0].toUpperCase() + s.substring(1).toLowerCase();
}

/// Dropdown filter dengan desain konsisten (warna AppTheme, border radius).
class _FilterDropdown extends StatelessWidget {
  final String label;
  final String? value;
  final List<String> options;
  final Map<String, Color>? typeColors;
  final ValueChanged<String?> onChanged;

  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.options,
    this.typeColors,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: value != null ? AppTheme.primary.withOpacity(0.4) : theme.dividerColor.withOpacity(0.15),
          width: value != null ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: (isDark ? Colors.black : AppTheme.primary).withOpacity(isDark ? 0.2 : 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppTheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Remix.filter_3_line, size: 16, color: AppTheme.primary),
          ),
          const SizedBox(width: 12),
          Text('$label:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.onSurfaceMuted)),
          const SizedBox(width: 10),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String?>(
                value: value,
                hint: Text('Semua', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: theme.hintColor)),
                isDense: true,
                isExpanded: true,
                icon: Icon(Remix.arrow_down_s_line, size: 18, color: AppTheme.primary),
                borderRadius: BorderRadius.circular(16),
                menuMaxHeight: 280,
                dropdownColor: theme.cardTheme.color,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                items: [
                  DropdownMenuItem<String?>(value: null, child: Text('Semua', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
                  ...options.map((v) {
                    final color = typeColors?[v];
                    return DropdownMenuItem<String?>(
                      value: v,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (color != null) ...[
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                            ),
                            const SizedBox(width: 8),
                          ],
                          Flexible(child: Text(_capitalizeFirst(v), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600), overflow: TextOverflow.ellipsis)),
                        ],
                      ),
                    );
                  }),
                ],
                onChanged: onChanged,
                selectedItemBuilder: (context) => [
                  Text('Semua', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: theme.hintColor)),
                  ...options.map((v) => Text(_capitalizeFirst(v), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600), overflow: TextOverflow.ellipsis)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Config untuk membuka tabel di halaman baru.
class StrategicTableConfig {
  final String title;
  final IconData icon;
  final List<String> headers;
  final List<List<String>> rows;
  final List<String> badgeKeys;
  final Map<String, Color>? typeColors;
  final Map<int, double>? progressColumns;
  final bool isCircleBadge;
  final int? filterColumnIndex;
  final int rowsPerPage;

  const StrategicTableConfig({
    required this.title,
    required this.icon,
    required this.headers,
    required this.rows,
    required this.badgeKeys,
    this.typeColors,
    this.progressColumns,
    this.isCircleBadge = false,
    this.filterColumnIndex,
    this.rowsPerPage = 5,
  });
}

/// Halaman penuh untuk satu tabel strategic (dibuka dari "Buka di halaman baru").
class StrategicTableFullScreenScreen extends StatelessWidget {
  final StrategicTableConfig config;

  const StrategicTableFullScreenScreen({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Remix.arrow_left_line),
          onPressed: () => context.pop(),
        ),
        title: Text(
          config.title,
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: DataTableCardWithTools(
          title: config.title,
          icon: config.icon,
          headers: config.headers,
          rows: config.rows,
          badgeKeys: config.badgeKeys,
          typeColors: config.typeColors,
          progressColumns: config.progressColumns,
          isCircleBadge: config.isCircleBadge,
          filterColumnIndex: config.filterColumnIndex,
          rowsPerPage: config.rowsPerPage,
          showOpenInNewPage: false,
        ),
      ),
      bottomNavigationBar: _SimpleBottomNavBar(),
    );
  }
}

class _DataTableCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<String> headers;
  final List<List<String>> rows;
  final List<String> badgeKeys;
  final Map<String, Color>? typeColors;
  final Map<int, double>? progressColumns;
  final bool isCircleBadge;
  final bool hideTitle;

  const _DataTableCard({
    required this.title,
    required this.icon,
    required this.headers,
    required this.rows,
    required this.badgeKeys,
    this.typeColors,
    this.progressColumns,
    this.isCircleBadge = false,
    this.hideTitle = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: hideTitle ? EdgeInsets.zero : const EdgeInsets.all(20),
      decoration: hideTitle ? null : BoxDecoration(color: theme.cardTheme.color, borderRadius: BorderRadius.circular(24), border: Border.all(color: theme.dividerColor.withOpacity(0.08)), boxShadow: AppTheme.getSoftShadow(context)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!hideTitle) ...[
            Row(children: [Icon(icon, size: 18, color: AppTheme.primary), const SizedBox(width: 10), Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15))]),
            const SizedBox(height: 20),
          ],
          Table(
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            defaultColumnWidth: const IntrinsicColumnWidth(),
            children: [
              TableRow(children: headers.map((h) => Padding(padding: const EdgeInsets.fromLTRB(12, 8, 12, 16), child: Text(h, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: AppTheme.onSurfaceMuted)))).toList()),
              ...rows.asMap().entries.map((entry) {
                int rowIndex = entry.key;
                List<String> row = entry.value;
                return TableRow(children: row.asMap().entries.map((cellEntry) {
                  int colIndex = cellEntry.key;
                  String cell = cellEntry.value;
                  final isBadge = badgeKeys.contains(cell);
                  final hasProgress = progressColumns?.containsKey(colIndex) ?? false;
                  final color = typeColors?[cell] ?? (theme.brightness == Brightness.dark ? Colors.white70 : Colors.black87);
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    child: hasProgress
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(cell, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 4),
                              SizedBox(
                                width: 100,
                                height: 6,
                                child: LinearProgressIndicator(
                                  value: _getProgressValue(rowIndex, colIndex, cell),
                                  backgroundColor: color.withOpacity(0.1),
                                  color: color,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                            ],
                          )
                        : isBadge
                            ? Container(
                                alignment: Alignment.center,
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: color.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(isCircleBadge ? 20 : 8),
                                  border: Border.all(color: color.withOpacity(0.2), width: 1),
                                ),
                                child: Text(_capitalizeFirst(cell), textAlign: TextAlign.center, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: color)),
                              )
                            : Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4),
                                child: Text(cell, style: TextStyle(fontSize: 13, height: 1.4, fontWeight: FontWeight.w600, color: color)),
                              ),
                  );
                }).toList());
              }).toList(),
            ],
          ),
        ],
      ),
    );
  }

  double _getProgressValue(int row, int col, String cell) {
    if (cell.contains('/')) {
      try {
        var parts = cell.replaceAll('h', '').split('/');
        return double.parse(parts[0]) / double.parse(parts[1]);
      } catch (_) { return 0.5; }
    }
    if (cell.contains('%')) {
      try {
        return double.parse(cell.replaceAll('%', '')) / 100;
      } catch (_) { return 0.5; }
    }
    return 0.5;
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
    child: Row(children: [
      Container(width: 4, height: 18, decoration: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(2))),
      const SizedBox(width: 12),
      Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: -0.3)),
    ]),
  );
}

class _SimpleBottomNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentRoute = GoRouterState.of(context).uri.path;
    final isStrategic = currentRoute == '/strategic' || currentRoute.startsWith('/strategic/');
    return Container(
      decoration: BoxDecoration(color: theme.cardTheme.color, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, -5))], border: Border(top: BorderSide(color: theme.dividerColor.withOpacity(0.05)))),
      child: SafeArea(child: Padding(padding: const EdgeInsets.symmetric(vertical: 12), child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        _NavButton(icon: Remix.dashboard_line, label: 'Home', isActive: currentRoute == '/', onTap: () => context.go('/')),
        _NavButton(icon: Remix.shield_star_line, label: 'Strategic', isActive: isStrategic, onTap: () => context.go('/strategic')),
        _NavButton(icon: Remix.user_line, label: 'Profile', isActive: currentRoute == '/profile', onTap: () => context.go('/profile')),
      ]))),
    );
  }
}

class _NavButton extends StatelessWidget {
  final IconData icon; final String label; final bool isActive; final VoidCallback onTap;
  const _NavButton({required this.icon, required this.label, required this.isActive, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppTheme.primary : AppTheme.onSurfaceMuted;
    return GestureDetector(onTap: onTap, behavior: HitTestBehavior.opaque, child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, color: color, size: 24),
      const SizedBox(height: 4),
      Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: isActive ? FontWeight.w800 : FontWeight.w500)),
    ]));
  }
}
