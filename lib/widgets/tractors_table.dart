import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:remixicon/remixicon.dart';
import '../models/tractor.dart';
import '../core/theme/app_theme.dart';

class TractorsTable extends StatelessWidget {
  final List<Tractor> tractors;
  final Tractor? selectedTractor;
  final ValueChanged<Tractor?>? onTractorSelected;
  final bool shrinkWrap;
  final ScrollPhysics? physics;
  /// Maksimal baris yang ditampilkan (null = tampilkan semua).
  final int? maxRows;
  /// Jika non-null, link "Lihat semua" / "Lihat selengkapnya" ditampilkan dan memanggil callback ini.
  final VoidCallback? onViewAllTap;
  /// Teks untuk link lihat semua (mis. "Lihat semua" di dashboard).
  final String viewAllLabel;

  const TractorsTable({
    super.key,
    required this.tractors,
    this.selectedTractor,
    this.onTractorSelected,
    this.shrinkWrap = false,
    this.physics,
    this.maxRows,
    this.onViewAllTap,
    this.viewAllLabel = 'Lihat selengkapnya',
  });

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd/MM • HH:mm');
    final theme = Theme.of(context);
    final effectiveCount = maxRows != null ? tractors.length.clamp(0, maxRows!) : tractors.length;
    final displayList = maxRows != null ? tractors.take(maxRows!).toList() : tractors;
    final showViewAll = maxRows != null && onViewAllTap != null;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListView.separated(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
          itemCount: effectiveCount,
          shrinkWrap: shrinkWrap,
          physics: physics ?? const BouncingScrollPhysics(),
          separatorBuilder: (context, index) => const SizedBox(height: 14),
          itemBuilder: (context, index) {
            final t = displayList[index];
            final isSelected = selectedTractor?.id == t.id;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              decoration: BoxDecoration(
                color: theme.cardTheme.color,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: isSelected ? AppTheme.primary : theme.dividerColor.withOpacity(0.08),
                  width: isSelected ? 2 : 1.2,
                ),
                boxShadow: AppTheme.getSoftShadow(context),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => onTractorSelected?.call(t),
                  borderRadius: BorderRadius.circular(28),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            _DeviceIcon(status: t.status),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(t.id, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18, letterSpacing: -0.5)),
                                  Text('Last Seen: ${dateFormat.format(t.lastUpdate)}', style: const TextStyle(color: AppTheme.onSurfaceMuted, fontSize: 11, fontWeight: FontWeight.w600)),
                                ],
                              ),
                            ),
                            _StatusChip(status: t.status),
                          ],
                        ),
                        const Padding(padding: EdgeInsets.symmetric(vertical: 14), child: Divider(height: 1, thickness: 0.5)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _GridItem(icon: Remix.pulse_line, label: 'VIBRATION', value: '${t.vibration.toStringAsFixed(1)}G', color: Colors.blue),
                            _GridItem(icon: Remix.flashlight_line, label: 'ENGINE', value: t.isEngineOn ? 'ON' : 'OFF', color: t.isEngineOn ? AppTheme.success : AppTheme.error),
                            _GridItem(icon: Remix.gps_line, label: 'GPS', value: t.isGpsOn ? 'ON' : 'OFF', color: t.isGpsOn ? Colors.amber : AppTheme.onSurfaceMuted),
                          ],
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () => onTractorSelected?.call(t),
                            icon: const Icon(Remix.map_pin_user_line, size: 18),
                            label: const Text('TRACK ON MAP', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12, letterSpacing: 1.1)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primary,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        if (showViewAll) ...[
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: GestureDetector(
              onTap: onViewAllTap,
              behavior: HitTestBehavior.opaque,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    viewAllLabel,
                    style: const TextStyle(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(Remix.arrow_right_line, size: 18, color: AppTheme.primary),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _DeviceIcon extends StatelessWidget {
  final TractorStatus status;
  const _DeviceIcon({required this.status});
  @override
  Widget build(BuildContext context) {
    Color color = status == TractorStatus.active ? AppTheme.success : (status == TractorStatus.idle ? AppTheme.warning : AppTheme.onSurfaceMuted);
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(14)),
      child: Icon(Remix.truck_line, color: color, size: 24),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final TractorStatus status;
  const _StatusChip({required this.status});
  @override
  Widget build(BuildContext context) {
    String label; Color color;
    switch (status) {
      case TractorStatus.active: label = 'ONLINE'; color = AppTheme.success; break;
      case TractorStatus.idle: label = 'IDLE'; color = AppTheme.warning; break;
      case TractorStatus.maintenance: label = 'SERVICE'; color = AppTheme.error; break;
      case TractorStatus.offline: label = 'OFFLINE'; color = AppTheme.onSurfaceMuted; break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
      child: Text(label, style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w900)),
    );
  }
}

class _GridItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  const _GridItem({required this.icon, required this.label, required this.value, required this.color});
  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(children: [
      Icon(icon, size: 18, color: color),
      const SizedBox(height: 6),
      Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900)),
      Text(label, style: const TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceMuted)),
    ]),
  );
}
