import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:remixicon/remixicon.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../viewmodels/tractor_view_model.dart';
import '../../models/tractor.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/tractor_map.dart';

class DaftarSelengkapnyaScreen extends StatefulWidget {
  const DaftarSelengkapnyaScreen({super.key});

  @override
  State<DaftarSelengkapnyaScreen> createState() => _DaftarSelengkapnyaScreenState();
}

class _DaftarSelengkapnyaScreenState extends State<DaftarSelengkapnyaScreen> {
  final TextEditingController _searchController = TextEditingController();
  TractorStatus? _filterStatus;
  int _currentPage = 1;
  int _pageSize = 10;
  static const List<int> _pageSizeOptions = [5, 10, 20, 50];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Tractor> _filterTractors(List<Tractor> tractors) {
    return tractors.where((t) {
      final query = _searchController.text.trim().toLowerCase();
      if (query.isNotEmpty) {
        final match = t.id.toLowerCase().contains(query) ||
            t.plateNumber.toLowerCase().contains(query) ||
            t.name.toLowerCase().contains(query);
        if (!match) return false;
      }
      if (_filterStatus != null && t.status != _filterStatus) return false;
      return true;
    }).toList();
  }

  String _statusLabel(TractorStatus s) {
    switch (s) {
      case TractorStatus.active: return 'Aktif';
      case TractorStatus.idle: return 'Idle';
      case TractorStatus.maintenance: return 'Maintenance';
      case TractorStatus.offline: return 'Offline';
    }
  }

  Color _statusColor(TractorStatus s) {
    switch (s) {
      case TractorStatus.active: return AppTheme.success;
      case TractorStatus.idle: return AppTheme.warning;
      case TractorStatus.maintenance: return AppTheme.error;
      case TractorStatus.offline: return AppTheme.onSurfaceMuted;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Remix.arrow_left_line),
          onPressed: () => context.go('/'),
        ),
        title: const Text(
          'Daftar Unit Selengkapnya',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        behavior: HitTestBehavior.deferToChild,
        child: Consumer<TractorViewModel>(
          builder: (context, provider, _) {
            final filtered = _filterTractors(provider.tractors);
            final total = filtered.length;
            final totalPages = (total / _pageSize).ceil().clamp(1, 0x7fffffff);
            final start = ((_currentPage - 1) * _pageSize).clamp(0, total);
            final end = (_currentPage * _pageSize).clamp(0, total);
            final pageList = filtered.skip(start).take(_pageSize).toList();

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                    child: SizedBox(
                      height: 220,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: TractorMap(
                          tractors: provider.tractors,
                          selectedTractor: provider.selectedTractor,
                          onTractorSelected: provider.setSelectedTractor,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextField(
                          controller: _searchController,
                          onChanged: (_) => setState(() => _currentPage = 1),
                          decoration: InputDecoration(
                            hintText: 'Cari ID, plat, atau nama...',
                            prefixIcon: const Icon(Remix.search_line, size: 20),
                            filled: true,
                            fillColor: theme.cardTheme.color,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(color: theme.dividerColor.withOpacity(0.2)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(color: theme.dividerColor.withOpacity(0.2)),
                            ),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _styledDropdown<TractorStatus?>(
                              context: context,
                              label: 'Filter',
                              value: _filterStatus,
                              hint: 'Semua Status',
                              items: [
                                const DropdownMenuItem(value: null, child: Text('Semua Status', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
                                ...TractorStatus.values.map((s) => DropdownMenuItem(value: s, child: Text(_statusLabel(s), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)))),
                              ],
                              onChanged: (v) => setState(() {
                                _filterStatus = v;
                                _currentPage = 1;
                              }),
                            ),
                            const SizedBox(height: 12),
                            _styledDropdown<int>(
                              context: context,
                              label: 'Limit',
                              value: _pageSize,
                              hint: '10',
                              icon: Remix.list_check,
                              items: _pageSizeOptions.map((n) => DropdownMenuItem(value: n, child: Text('$n', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)))).toList(),
                              onChanged: (v) => setState(() {
                                if (v != null) {
                                  _pageSize = v;
                                  _currentPage = 1;
                                }
                              }),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Menampilkan ${total == 0 ? 0 : start + 1} - $end dari $total data',
                          style: const TextStyle(fontSize: 12, color: AppTheme.onSurfaceMuted, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                  if (pageList.isEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                      child: Center(
                        child: Text(
                          'Tidak ada data',
                          style: TextStyle(color: AppTheme.onSurfaceMuted, fontSize: 14),
                        ),
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      child: Container(
                        decoration: BoxDecoration(
                          color: theme.cardTheme.color,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: theme.dividerColor.withOpacity(0.1)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            LayoutBuilder(
                              builder: (context, constraints) {
                                final screenWidth = MediaQuery.of(context).size.width - 40;
                                return SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(minWidth: screenWidth),
                                    child: Table(
                                      border: TableBorder.all(color: theme.dividerColor.withOpacity(0.15), width: 1),
                                      defaultColumnWidth: const IntrinsicColumnWidth(),
                                      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                                      children: [
                                        TableRow(
                                          decoration: BoxDecoration(color: theme.dividerColor.withOpacity(0.08)),
                                          children: [
                                            _tableHeader(theme, 'ID'),
                                            _tableHeader(theme, 'Plat'),
                                            _tableHeader(theme, 'Nama'),
                                            _tableHeader(theme, 'Status'),
                                            _tableHeader(theme, 'Vibration'),
                                            _tableHeader(theme, 'Engine'),
                                            _tableHeader(theme, 'GPS'),
                                            _tableHeader(theme, 'Jam'),
                                            _tableHeader(theme, 'Last Seen'),
                                          ],
                                        ),
                                        ...pageList.map((t) {
                                          final isSelected = provider.selectedTractor?.id == t.id;
                                          final onTap = () => provider.setSelectedTractor(t);
                                          return TableRow(
                                            decoration: BoxDecoration(
                                              color: isSelected
                                                  ? AppTheme.primary.withOpacity(0.12)
                                                  : null,
                                            ),
                                            children: [
                                              _tableCell(theme, t.id, onTap: onTap),
                                              _tableCell(theme, t.plateNumber, onTap: onTap),
                                              _tableCell(theme, t.name, onTap: onTap),
                                              _tableCell(theme, _statusLabel(t.status), color: _statusColor(t.status), onTap: onTap),
                                              _tableCell(theme, '${t.vibration.toStringAsFixed(1)}G', onTap: onTap),
                                              _tableCell(theme, t.isEngineOn ? 'ON' : 'OFF', color: t.isEngineOn ? AppTheme.success : AppTheme.error, onTap: onTap),
                                              _tableCell(theme, t.isGpsOn ? 'ON' : 'OFF', color: t.isGpsOn ? Colors.amber : null, onTap: onTap),
                                              _tableCell(theme, '${t.engineHours.toStringAsFixed(1)}j', onTap: onTap),
                                              _tableCell(theme, dateFormat.format(t.lastUpdate), onTap: onTap),
                                            ],
                                          );
                                        }),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  IconButton(
                                    onPressed: _currentPage > 1 ? () => setState(() => _currentPage--) : null,
                                    icon: const Icon(Remix.arrow_left_s_line),
                                    style: IconButton.styleFrom(
                                      backgroundColor: _currentPage > 1 ? AppTheme.primary.withOpacity(0.1) : null,
                                    ),
                                  ),
                                  Text(
                                    'Halaman $_currentPage / $totalPages',
                                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                                  ),
                                  IconButton(
                                    onPressed: _currentPage < totalPages ? () => setState(() => _currentPage++) : null,
                                    icon: const Icon(Remix.arrow_right_s_line),
                                    style: IconButton.styleFrom(
                                      backgroundColor: _currentPage < totalPages ? AppTheme.primary.withOpacity(0.1) : null,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(context),
    );
  }

  Widget _buildBottomNavBar(BuildContext context) {
    final theme = Theme.of(context);
    final currentRoute = GoRouterState.of(context).uri.path;
    final isHome = currentRoute == '/' || currentRoute == '/daftar-selengkapnya';
    final isStrategic = currentRoute == '/strategic' || currentRoute.startsWith('/strategic/');
    final isProfile = currentRoute == '/profile';
    return Container(
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        boxShadow: AppTheme.getSoftShadow(context),
        border: Border(top: BorderSide(color: theme.dividerColor.withOpacity(0.05))),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavButton(
                icon: Remix.dashboard_line,
                label: 'Home',
                isActive: isHome,
                onTap: () => context.go('/'),
              ),
              _NavButton(
                icon: Remix.shield_star_line,
                label: 'Strategic',
                isActive: isStrategic,
                onTap: () => context.go('/strategic'),
              ),
              _NavButton(
                icon: Remix.user_line,
                label: 'Profile',
                isActive: isProfile,
                onTap: () => context.go('/profile'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _styledDropdown<T>({
    required BuildContext context,
    required String label,
    required T? value,
    required String hint,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
    IconData icon = Remix.filter_3_line,
  }) {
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
            child: Icon(icon, size: 16, color: AppTheme.primary),
          ),
          const SizedBox(width: 12),
          Text('$label:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.onSurfaceMuted)),
          const SizedBox(width: 10),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<T>(
                value: value,
                hint: Text(hint, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: theme.hintColor)),
                isDense: true,
                isExpanded: true,
                icon: Icon(Remix.arrow_down_s_line, size: 18, color: AppTheme.primary),
                borderRadius: BorderRadius.circular(16),
                dropdownColor: theme.cardTheme.color,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                items: items,
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tableHeader(ThemeData theme, String label) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w900,
          color: AppTheme.onSurfaceMuted,
        ),
      ),
    );
  }

  Widget _tableCell(ThemeData theme, String text, {Color? color, VoidCallback? onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: color ?? theme.textTheme.bodyMedium?.color,
            ),
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavButton({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppTheme.primary : AppTheme.onSurfaceMuted;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(color: color, fontSize: 11, fontWeight: isActive ? FontWeight.w800 : FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
