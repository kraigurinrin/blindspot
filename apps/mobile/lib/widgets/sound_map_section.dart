import 'package:flutter/material.dart';
import '../l10n/homepage_data.dart';
import '../src/rust/api.dart'
    show FfiSoundMapData, FfiSoundMapEthnicGroup, FfiSoundMapProvince, FfiSoundMapRegion;
import '../theme/blindspot_theme.dart';

class SoundMapSection extends StatefulWidget {
  final AppLocale locale;
  final FfiSoundMapData? data;
  final bool isLoading;
  final String? errorMessage;

  const SoundMapSection({
    super.key,
    required this.locale,
    required this.data,
    this.isLoading = false,
    this.errorMessage,
  });

  @override
  State<SoundMapSection> createState() => _SoundMapSectionState();
}

class _SoundMapSectionState extends State<SoundMapSection> {
  String _selectedRegionId = 'tay-nguyen';
  String? _selectedProvinceId;
  String _searchQuery = '';

  Color _woodColor(String tone) {
    return switch (tone) {
      'walnut' => const Color(0xFF4E2F1A),
      'rosewood' => const Color(0xFF8B4724),
      'oak' => const Color(0xFFBC9B72),
      _ => const Color(0xFFCFCBC4),
    };
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 960;
    final data = widget.data;

    return Container(
      decoration: const BoxDecoration(
        color: BlindspotColors.bgParchment,
        border: Border(bottom: BorderSide(color: BlindspotColors.borderHairline)),
      ),
      padding: EdgeInsets.symmetric(horizontal: isWide ? 48 : 20, vertical: 64),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1240),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                (widget.locale == AppLocale.vi
                        ? 'Bản đồ Âm thanh Việt Nam'
                        : 'Interactive Vietnam Sound Map')
                    .toUpperCase(),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: BlindspotColors.accentBronze,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.locale == AppLocale.vi
                    ? 'Chạm vào từng tỉnh & vùng miền để khám phá thanh âm bản địa'
                    : 'Explore 63 Provinces & 8 Acoustic Soundscape Regions',
                style: TextStyle(
                  fontFamily: BlindspotTheme.fontDisplay,
                  fontSize: isWide ? 36 : 26,
                  fontWeight: FontWeight.w600,
                  color: BlindspotColors.inkPrimary,
                ),
              ),
              const SizedBox(height: 24),
              if (widget.isLoading)
                const Center(
                  child: CircularProgressIndicator(color: BlindspotColors.accentBronze),
                )
              else if (widget.errorMessage != null)
                Text(
                  widget.errorMessage!,
                  style: const TextStyle(color: BlindspotColors.accentVermilion),
                )
              else if (data == null || data.regions.isEmpty)
                Text(
                  widget.locale == AppLocale.vi
                      ? 'Chưa có dữ liệu Bản đồ Âm thanh.'
                      : 'No Sound Map data available.',
                  style: const TextStyle(color: BlindspotColors.inkSecondary),
                )
              else
                _buildContent(context, data, isWide),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, FfiSoundMapData data, bool isWide) {
    final region = data.regions.firstWhere(
      (r) => r.id == _selectedRegionId,
      orElse: () => data.regions.first,
    );

    final query = _searchQuery.trim().toLowerCase();
    final filteredProvinces = data.provinces.where((p) {
      if (query.isEmpty) return p.regionId == region.id;
      return p.fullName.toLowerCase().contains(query) ||
          p.name.toLowerCase().contains(query);
    }).toList();

    final regionEthnic = data.ethnicGroups.where((e) => e.regionId == region.id).toList();
    final selectedProvince = _selectedProvinceId == null
        ? null
        : data.provinces.where((p) => p.id == _selectedProvinceId).firstOrNull;

    final mapPanel = Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: BlindspotColors.bgPaper,
        border: Border.all(color: BlindspotColors.borderHairline),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: LayoutBuilder(
              builder: (ctx, constraints) {
                final size = constraints.biggest;
                return GestureDetector(
                  onTapDown: (details) {
                    final dx = details.localPosition.dx / size.width * 600.0;
                    final dy = details.localPosition.dy / size.height * 600.0;
                    FfiSoundMapProvince? nearest;
                    double bestDist = double.infinity;
                    for (final p in data.provinces) {
                      final d = (p.cx - dx) * (p.cx - dx) + (p.cy - dy) * (p.cy - dy);
                      if (d < bestDist) {
                        bestDist = d;
                        nearest = p;
                      }
                    }
                    if (nearest != null && bestDist < 2500) {
                      setState(() {
                        _selectedRegionId = nearest!.regionId;
                        _selectedProvinceId = nearest.id;
                      });
                    }
                  },
                  child: CustomPaint(
                    painter: _WoodenMapPainter(
                      provinces: data.provinces,
                      selectedRegionId: region.id,
                      selectedProvinceId: _selectedProvinceId,
                      woodColorFor: _woodColor,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Text(
            selectedProvince != null
                ? '${selectedProvince.fullName} · ${widget.locale == AppLocale.vi ? region.name.vi : region.name.en}'
                : (widget.locale == AppLocale.vi ? region.name.vi : region.name.en),
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: BlindspotColors.accentBronze,
            ),
          ),
        ],
      ),
    );

    final detailsPanel = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: data.regions.map((r) {
            final selected = r.id == region.id;
            return ChoiceChip(
              label: Text(widget.locale == AppLocale.vi ? r.name.vi : r.name.en),
              selected: selected,
              selectedColor: BlindspotColors.coffee,
              backgroundColor: BlindspotColors.bgPaper,
              labelStyle: TextStyle(
                fontSize: 12.5,
                color: selected ? BlindspotColors.cream : BlindspotColors.inkPrimary,
              ),
              onSelected: (_) => setState(() {
                _selectedRegionId = r.id;
                _selectedProvinceId = null;
              }),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(
            isDense: true,
            hintText: widget.locale == AppLocale.vi
                ? 'Tìm tỉnh thành (VD: Hà Nội, Huế, Đắk Lắk)...'
                : 'Search province (e.g. Hà Nội, Huế, Đắk Lắk)...',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: BlindspotColors.bgPaper,
          ),
          onChanged: (val) => setState(() => _searchQuery = val),
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: BlindspotColors.bgPaper,
            border: Border.all(color: BlindspotColors.borderHairline),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.locale == AppLocale.vi ? region.name.vi : region.name.en,
                style: const TextStyle(
                  fontFamily: BlindspotTheme.fontDisplay,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                region.provinces,
                style: const TextStyle(fontSize: 12.5, color: BlindspotColors.inkMuted),
              ),
              const Divider(height: 20, color: BlindspotColors.borderHairline),
              Text(
                region.soundscape,
                style: const TextStyle(fontSize: 14, color: BlindspotColors.inkSecondary),
              ),
              const SizedBox(height: 8),
              Text(
                '${widget.locale == AppLocale.vi ? "Nhạc cụ đại diện" : "Representative Instrument"}: ${region.synthKey}',
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: BlindspotColors.accentJade,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: filteredProvinces.take(12).map((p) {
            final active = p.id == _selectedProvinceId;
            return ActionChip(
              label: Text(p.fullName, style: const TextStyle(fontSize: 11.5)),
              backgroundColor: active ? BlindspotColors.bgLinen : BlindspotColors.bgPaper,
              onPressed: () => setState(() {
                _selectedRegionId = p.regionId;
                _selectedProvinceId = p.id;
              }),
            );
          }).toList(),
        ),
        const SizedBox(height: 14),
        Text(
          widget.locale == AppLocale.vi
              ? 'Cộng đồng dân tộc trong vùng (${regionEthnic.length}):'
              : 'Ethnic communities in region (${regionEthnic.length}):',
          style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        ...regionEthnic.take(6).map(
              (FfiSoundMapEthnicGroup e) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  '• ${e.name} — ${e.primaryInstrument}',
                  style: const TextStyle(fontSize: 13, color: BlindspotColors.inkSecondary),
                ),
              ),
            ),
      ],
    );

    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 5, child: mapPanel),
          const SizedBox(width: 28),
          Expanded(flex: 6, child: detailsPanel),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        mapPanel,
        const SizedBox(height: 20),
        detailsPanel,
      ],
    );
  }
}

class _WoodenMapPainter extends CustomPainter {
  final List<FfiSoundMapProvince> provinces;
  final String selectedRegionId;
  final String? selectedProvinceId;
  final Color Function(String) woodColorFor;

  _WoodenMapPainter({
    required this.provinces,
    required this.selectedRegionId,
    required this.selectedProvinceId,
    required this.woodColorFor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 600.0;
    final sy = size.height / 600.0;

    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = BlindspotColors.cream,
    );

    for (final p in provinces) {
      final inRegion = p.regionId == selectedRegionId;
      final isPicked = p.id == selectedProvinceId;
      final center = Offset(p.cx * sx, p.cy * sy);
      final base = woodColorFor(p.tone);

      final fill = Paint()
        ..color = inRegion ? base : base.withValues(alpha: 0.45)
        ..style = PaintingStyle.fill;
      final stroke = Paint()
        ..color = isPicked ? BlindspotColors.tangerine : BlindspotColors.coffee
        ..style = PaintingStyle.stroke
        ..strokeWidth = isPicked ? 2.2 : (inRegion ? 1.2 : 0.6);

      final radius = isPicked ? 8.5 : (inRegion ? 6.5 : 5.0);
      canvas.drawCircle(center, radius, fill);
      canvas.drawCircle(center, radius, stroke);
    }
  }

  @override
  bool shouldRepaint(covariant _WoodenMapPainter oldDelegate) =>
      oldDelegate.selectedRegionId != selectedRegionId ||
      oldDelegate.selectedProvinceId != selectedProvinceId;
}
