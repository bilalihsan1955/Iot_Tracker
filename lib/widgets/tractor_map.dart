import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../models/tractor.dart';
import '../core/theme/app_theme.dart';

class TractorMap extends StatefulWidget {
  final List<Tractor> tractors;
  final Tractor? selectedTractor;
  final ValueChanged<Tractor?>? onTractorSelected;

  const TractorMap({
    super.key,
    required this.tractors,
    this.selectedTractor,
    this.onTractorSelected,
  });

  @override
  State<TractorMap> createState() => _TractorMapState();
}

class _TractorMapState extends State<TractorMap> {
  final MapController _mapController = MapController();

  @override
  void didUpdateWidget(TractorMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedTractor != null && 
        widget.selectedTractor?.id != oldWidget.selectedTractor?.id) {
      _animatedMapMove(widget.selectedTractor!.position, 18.0);
    }
  }

  void _animatedMapMove(LatLng destLocation, double destZoom) {
    _mapController.move(destLocation, destZoom);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeTractors = widget.tractors.where((t) => t.status != TractorStatus.offline).toList();
    
    final center = widget.selectedTractor?.position ?? 
        (activeTractors.isNotEmpty ? activeTractors.first.position : const LatLng(-7.8550, 112.4525));

    // Menggunakan Google Satellite Hybrid untuk tampilan yang lebih tajam dan bisa dizoom lebih dalam
    const satelliteUrl = 'https://mt1.google.com/vt/lyrs=y&x={x}&y={y}&z={z}';
    
    return Stack(
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: center,
            initialZoom: widget.selectedTractor != null ? 18.0 : 16.0,
            maxZoom: 20.0, // Memungkinkan zoom lebih dalam
            minZoom: 3.0,
            onTap: (_, __) => widget.onTractorSelected?.call(null),
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.all,
            ),
          ),
          children: [
            // SATELLITE LAYER (Google Hybrid)
            TileLayer(
              urlTemplate: satelliteUrl,
              userAgentPackageName: 'com.example.iot_tracker',
              maxZoom: 20,
              maxNativeZoom: 20,
            ),
            // Polyline layer for history path
            PolylineLayer(
              polylines: widget.tractors.map<Polyline>((t) {
                final isSelected = widget.selectedTractor?.id == t.id;
                
                return Polyline(
                  points: t.routeHistory,
                  color: Colors.red,
                  strokeWidth: isSelected ? 4 : 2,
                  borderColor: Colors.black.withOpacity(0.3),
                  borderStrokeWidth: isSelected ? 1.0 : 0.0,
                );
              }).toList(),
            ),
            MarkerLayer(
              markers: widget.tractors.map((t) {
                final isSelected = widget.selectedTractor?.id == t.id;
                final color = _statusColor(t.status);
                return Marker(
                  point: t.position,
                  width: isSelected ? 80 : 50,
                  height: isSelected ? 80 : 50,
                  alignment: Alignment.topCenter,
                  child: GestureDetector(
                    onTap: () => widget.onTractorSelected?.call(t),
                    child: AnimatedScale(
                      scale: isSelected ? 1.2 : 1.0,
                      duration: const Duration(milliseconds: 200),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: isSelected ? AppTheme.primary : Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected ? Colors.white : color,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.4),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.agriculture_rounded,
                              color: isSelected ? Colors.white : color,
                              size: isSelected ? 24 : 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
        Positioned(
          top: 16,
          right: 16,
          child: Column(
            children: [
              _MapActionBtn(
                icon: Icons.my_location_rounded, 
                onTap: () {
                  if (widget.selectedTractor != null) {
                    _animatedMapMove(widget.selectedTractor!.position, 18.0);
                  }
                }
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color _statusColor(TractorStatus status) {
    switch (status) {
      case TractorStatus.active: return AppTheme.success;
      case TractorStatus.idle: return AppTheme.warning;
      case TractorStatus.maintenance: return AppTheme.error;
      case TractorStatus.offline: return Colors.grey;
    }
  }
}

class _MapActionBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _MapActionBtn({required this.icon, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8),
        ],
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.black87, size: 20),
        onPressed: onTap,
        constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
        padding: EdgeInsets.zero,
      ),
    );
  }
}
