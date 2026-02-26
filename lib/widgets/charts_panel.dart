import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/tractor.dart';
import '../core/theme/app_theme.dart';

class ChartsPanel extends StatelessWidget {
  final List<Tractor> tractors;
  const ChartsPanel({super.key, required this.tractors});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _CompactChartCard(
                  title: 'Engine Status',
                  icon: Icons.power_settings_new_rounded,
                  color: AppTheme.primary,
                  child: _buildEnginePie(context),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _CompactChartCard(
                  title: 'GPS Status',
                  icon: Icons.gps_fixed_rounded,
                  color: Colors.amber,
                  child: _buildGpsPie(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _ModernChartCard(
            title: 'Vibration Levels (G)',
            icon: Icons.vibration_rounded,
            color: Colors.blue,
            child: _buildVibrationBar(context),
          ),
        ],
      ),
    );
  }

  Widget _buildEnginePie(BuildContext context) {
    final on = tractors.where((t) => t.isEngineOn).length;
    final off = tractors.length - on;
    return Column(
      children: [
        SizedBox(
          height: 80,
          child: PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 15,
              sections: [
                PieChartSectionData(value: on.toDouble(), color: AppTheme.success, radius: 12, showTitle: false),
                PieChartSectionData(value: off.toDouble(), color: AppTheme.error, radius: 12, showTitle: false),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _MiniLegend(label: 'ON', value: on.toString(), color: AppTheme.success),
            const SizedBox(width: 8),
            _MiniLegend(label: 'OFF', value: off.toString(), color: AppTheme.error),
          ],
        ),
      ],
    );
  }

  Widget _buildGpsPie(BuildContext context) {
    final on = tractors.where((t) => t.isGpsOn).length;
    final off = tractors.length - on;
    return Column(
      children: [
        SizedBox(
          height: 80,
          child: PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 15,
              sections: [
                PieChartSectionData(value: on.toDouble(), color: Colors.amber, radius: 12, showTitle: false),
                PieChartSectionData(value: off.toDouble(), color: AppTheme.onSurfaceMuted, radius: 12, showTitle: false),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _MiniLegend(label: 'ON', value: on.toString(), color: Colors.amber),
            const SizedBox(width: 8),
            _MiniLegend(label: 'OFF', value: off.toString(), color: AppTheme.onSurfaceMuted),
          ],
        ),
      ],
    );
  }

  Widget _buildVibrationBar(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      height: 150,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: 5,
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 1,
            getDrawingHorizontalLine: (v) => FlLine(color: Theme.of(context).dividerColor.withOpacity(0.05)),
          ),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (v, m) => Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    tractors[v.toInt()].id.split('-').last,
                    style: const TextStyle(fontSize: 9, color: AppTheme.onSurfaceMuted),
                  ),
                ),
              ),
            ),
          ),
          barGroups: tractors.asMap().entries.map((e) => BarChartGroupData(
            x: e.key,
            barRods: [
              BarChartRodData(
                toY: e.value.vibration,
                color: Colors.blue,
                width: 12,
                borderRadius: BorderRadius.circular(4),
                backDrawRodData: BackgroundBarChartRodData(
                  show: true,
                  toY: 5,
                  color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03),
                ),
              ),
            ],
          )).toList(),
        ),
      ),
    );
  }
}

class _MiniLegend extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _MiniLegend({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 6, height: 6, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 4),
        Text('$label: ', style: const TextStyle(fontSize: 9, color: AppTheme.onSurfaceMuted, fontWeight: FontWeight.bold)),
        Text(value, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900)),
      ],
    );
  }
}

class _CompactChartCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final Widget child;
  const _CompactChartCard({required this.title, required this.icon, required this.color, required this.child});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Theme.of(context).cardTheme.color,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.08)),
      boxShadow: AppTheme.getSoftShadow(context),
    ),
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 14),
            const SizedBox(width: 6),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
          ],
        ),
        const SizedBox(height: 12),
        child,
      ],
    ),
  );
}

class _ModernChartCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final Widget child;
  const _ModernChartCard({required this.title, required this.icon, required this.color, required this.child});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Theme.of(context).cardTheme.color,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.08)),
      boxShadow: AppTheme.getSoftShadow(context),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
          ],
        ),
        const SizedBox(height: 20),
        child,
      ],
    ),
  );
}
