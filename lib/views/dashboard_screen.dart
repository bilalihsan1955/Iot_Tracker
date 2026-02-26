import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:remixicon/remixicon.dart';
import 'package:go_router/go_router.dart';
import '../../viewmodels/tractor_view_model.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/tractor_map.dart';
import '../../widgets/tractors_table.dart';
import '../../widgets/charts_panel.dart';
import '../../core/providers/theme_provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final ScrollController _scrollController = ScrollController();

  void _scrollToMap() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        controller: _scrollController,
        physics: const ClampingScrollPhysics(),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              
              const SizedBox(height: 24),
              const _SectionTitle(title: 'Live Tracking Peta'),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: AspectRatio(
                  aspectRatio: 1.4,
                  child: Consumer<TractorViewModel>(
                    builder: (context, provider, _) => Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: theme.dividerColor.withOpacity(0.1)),
                        boxShadow: AppTheme.getSoftShadow(context),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: TractorMap(
                        tractors: provider.tractors,
                        selectedTractor: provider.selectedTractor,
                        onTractorSelected: provider.setSelectedTractor,
                      ),
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              const _SectionTitle(title: 'Statistik Cepat'),
              Consumer<TractorViewModel>(
                builder: (context, provider, _) => ChartsPanel(tractors: provider.tractors),
              ),

              const SizedBox(height: 24),
              _SectionTitle(
                title: 'Daftar Unit',
                trailing: GestureDetector(
                  onTap: () => context.go('/daftar-selengkapnya'),
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Lihat semua',
                        style: const TextStyle(
                          color: AppTheme.primary,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Remix.arrow_right_line, size: 18, color: AppTheme.primary),
                    ],
                  ),
                ),
              ),
              Consumer<TractorViewModel>(
                builder: (context, provider, _) => TractorsTable(
                  tractors: provider.tractors,
                  selectedTractor: provider.selectedTractor,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  maxRows: 4,
                  onTractorSelected: (tractor) {
                    provider.setSelectedTractor(tractor);
                    _scrollToMap();
                  },
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _SimpleBottomNavBar(),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Consumer2<TractorViewModel, ThemeProvider>(
      builder: (context, provider, themeProvider, _) {
        final isDark = themeProvider.isDarkMode(context);
        final theme = Theme.of(context);
        return Container(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            border: Border(bottom: BorderSide(color: theme.dividerColor.withOpacity(0.05))),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Remix.truck_line, color: AppTheme.primary, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'AlsintanTracker',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: -0.5),
                        ),
                        Text(
                          'Sistem Monitoring Alat Pertanian',
                          style: TextStyle(color: AppTheme.onSurfaceMuted, fontSize: 11, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                  _ThemeToggleButton(isDark: isDark, onToggle: themeProvider.toggleTheme),
                ],
              ),
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const ClampingScrollPhysics(),
                child: Row(
                  children: [
                    _StatChip(
                      label: 'Aktif',
                      value: provider.activeCount.toString(),
                      color: AppTheme.success,
                      icon: Remix.flashlight_fill,
                    ),
                    const SizedBox(width: 10),
                    _StatChip(
                      label: 'Idle',
                      value: provider.idleCount.toString(),
                      color: AppTheme.warning,
                      icon: Remix.pause_circle_line,
                    ),
                    const SizedBox(width: 10),
                    _StatChip(
                      label: 'Total',
                      value: provider.tractors.length.toString(),
                      color: AppTheme.accent,
                      icon: Remix.stack_line,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final Widget? trailing;

  const _SectionTitle({required this.title, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
      child: Row(
        children: [
          Container(width: 4, height: 16, decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.8), borderRadius: BorderRadius.circular(2))),
          const SizedBox(width: 10),
          Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, letterSpacing: -0.2)),
          if (trailing != null) ...[
            const Spacer(),
            trailing!,
          ],
        ],
      ),
    );
  }
}

class _SimpleBottomNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentRoute = GoRouterState.of(context).uri.path;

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
                isActive: currentRoute == '/',
                onTap: () => context.go('/'),
              ),
              _NavButton(
                icon: Remix.shield_star_line,
                label: 'Strategic',
                isActive: currentRoute == '/strategic' || currentRoute.startsWith('/strategic/'),
                onTap: () => context.go('/strategic'),
              ),
              _NavButton(
                icon: Remix.user_line,
                label: 'Profile',
                isActive: currentRoute == '/profile',
                onTap: () => context.go('/profile'),
              ),
            ],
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

  const _NavButton({required this.icon, required this.label, required this.isActive, required this.onTap});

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
          Text(label, style: TextStyle(color: color, fontSize: 10, fontWeight: isActive ? FontWeight.w800 : FontWeight.w500)),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _StatChip({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor.withOpacity(0.05)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 8),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14)),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(color: AppTheme.onSurfaceMuted, fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _ThemeToggleButton extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggle;
  const _ThemeToggleButton({required this.isDark, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final iconColor = isDark ? Colors.amber : Colors.indigo;
    return IconButton(
      visualDensity: VisualDensity.compact,
      style: IconButton.styleFrom(foregroundColor: iconColor),
      icon: Icon(
        isDark ? Remix.sun_line : Remix.moon_line,
        color: iconColor,
        size: 22,
      ),
      onPressed: onToggle,
    );
  }
}
