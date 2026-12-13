import 'package:flutter/material.dart';
import '../l10n/homepage_data.dart';
import '../services/asset_3d_service.dart';
import '../theme/blindspot_theme.dart';
import 'instrument_placard_card.dart';

class FeaturedInstrumentsSection extends StatefulWidget {
  final AppLocale locale;
  final List<FeaturedInstrument> instruments;
  final bool isLoading;
  final String? errorMessage;
  final VoidCallback? onRetry;

  const FeaturedInstrumentsSection({
    super.key,
    required this.locale,
    required this.instruments,
    this.isLoading = false,
    this.errorMessage,
    this.onRetry,
  });

  @override
  State<FeaturedInstrumentsSection> createState() => _FeaturedInstrumentsSectionState();
}

class _FeaturedInstrumentsSectionState extends State<FeaturedInstrumentsSection> {
  String? _selectedId;

  FeaturedInstrument? get _activeInstrument {
    if (widget.instruments.isEmpty) return null;
    return widget.instruments.firstWhere(
      (item) => item.id == _selectedId,
      orElse: () => widget.instruments.first,
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = width >= 1024 ? 3 : (width >= 640 ? 2 : 1);
    final active = _activeInstrument;

    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: BlindspotColors.borderHairline)),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: width >= 960 ? 48 : 20,
        vertical: 64,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1240),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                (widget.locale == AppLocale.vi
                        ? 'Giới thiệu Nhạc cụ Dân tộc'
                        : 'Traditional Instruments Guide')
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
                    ? 'Những thanh âm định hình bản sắc'
                    : 'Six Iconic Vietnamese Instruments',
                style: TextStyle(
                  fontFamily: BlindspotTheme.fontDisplay,
                  fontSize: width >= 960 ? 38 : 28,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -1.0,
                  color: BlindspotColors.inkPrimary,
                ),
              ),
              const SizedBox(height: 12),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Text(
                  widget.locale == AppLocale.vi
                      ? 'Chọn từng nhạc cụ bên dưới để đọc hồ sơ giới thiệu chi tiết gồm nguồn gốc xuất xứ, cộng đồng dân tộc, vùng phân bố và đặc trưng nghệ thuật.'
                      : 'Select any instrument below to explore its full profile—origin and provenance, ethnic communities, popular regions, and musical character.',
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.55,
                    color: BlindspotColors.inkSecondary,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              if (widget.isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: CircularProgressIndicator(color: BlindspotColors.accentBronze),
                  ),
                )
              else if (widget.errorMessage != null)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: BlindspotColors.bgPaper,
                    border: Border.all(color: BlindspotColors.accentVermilion),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.errorMessage!,
                          style: const TextStyle(color: BlindspotColors.accentVermilion),
                        ),
                      ),
                      if (widget.onRetry != null)
                        TextButton(
                          onPressed: widget.onRetry,
                          child: Text(widget.locale == AppLocale.vi ? 'Thử lại' : 'Retry'),
                        ),
                    ],
                  ),
                )
              else if (widget.instruments.isEmpty)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: BlindspotColors.bgPaper,
                    border: Border.all(color: BlindspotColors.borderHairline),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    widget.locale == AppLocale.vi
                        ? 'Chưa có hiện vật nào.'
                        : 'No instruments available.',
                    style: const TextStyle(color: BlindspotColors.inkSecondary),
                  ),
                )
              else ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: widget.instruments.asMap().entries.map((entry) {
                    final item = entry.value;
                    final isSelected = active?.id == item.id;
                    return ChoiceChip(
                      label: Text('0${entry.key + 1}  ${item.name.resolve(widget.locale)}'),
                      selected: isSelected,
                      selectedColor: BlindspotColors.coffee,
                      backgroundColor: BlindspotColors.bgPaper,
                      labelStyle: TextStyle(
                        fontFamily: BlindspotTheme.fontDisplay,
                        fontWeight: FontWeight.w500,
                        color: isSelected ? BlindspotColors.cream : BlindspotColors.inkSecondary,
                      ),
                      side: BorderSide(
                        color: isSelected ? BlindspotColors.coffee : BlindspotColors.borderHairline,
                      ),
                      onSelected: (_) => setState(() => _selectedId = item.id),
                    );
                  }).toList(),
                ),
                if (active != null) ...[
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: BlindspotColors.bgPaper,
                      border: Border.all(color: BlindspotColors.inkPrimary, width: 1.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${active.catalogCode} · ${active.family.resolve(widget.locale)}',
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                            color: BlindspotColors.inkMuted,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          active.name.resolve(widget.locale),
                          style: const TextStyle(
                            fontFamily: BlindspotTheme.fontDisplay,
                            fontSize: 28,
                            fontWeight: FontWeight.w500,
                            letterSpacing: -0.8,
                            color: BlindspotColors.inkPrimary,
                          ),
                        ),
                        Text(
                          active.englishSubtitle,
                          style: const TextStyle(
                            fontFamily: BlindspotTheme.fontDisplay,
                            fontSize: 15,
                            color: BlindspotColors.coffee,
                          ),
                        ),
                        const Divider(height: 28, color: BlindspotColors.borderHairline),
                        _MetaRow(
                          label: widget.locale == AppLocale.vi
                              ? 'NGUỒN GỐC & XUẤT XỨ'
                              : 'ORIGIN & PROVENANCE',
                          value: active.origin.resolve(widget.locale),
                        ),
                        const SizedBox(height: 12),
                        _MetaRow(
                          label: widget.locale == AppLocale.vi ? 'DÂN TỘC' : 'ETHNIC GROUP',
                          value: active.ethnicGroup.resolve(widget.locale),
                        ),
                        const SizedBox(height: 12),
                        _MetaRow(
                          label: widget.locale == AppLocale.vi
                              ? 'VÙNG / TỈNH PHỔ BIẾN'
                              : 'POPULAR REGIONS / PROVINCES',
                          value: active.region.resolve(widget.locale),
                        ),
                        const Divider(height: 28, color: BlindspotColors.borderHairline),
                        Text(
                          active.introduction.resolve(widget.locale),
                          style: const TextStyle(
                            fontSize: 15,
                            height: 1.7,
                            color: BlindspotColors.inkSecondary,
                          ),
                        ),
                        const Divider(height: 28, color: BlindspotColors.borderHairline),
                        FutureBuilder<Loaded3dAsset>(
                          future: Instrument3dAssetService.loadInstrumentAsset(active.id),
                          builder: (ctx, snap) {
                            if (snap.connectionState == ConnectionState.waiting) {
                              return const Text(
                                'Loading 3D asset metadata...',
                                style: TextStyle(fontFamily: 'monospace', fontSize: 12),
                              );
                            }
                            if (snap.hasError || !snap.hasData) {
                              return Text(
                                widget.locale == AppLocale.vi
                                    ? 'Chưa có mô hình 3D đóng gói cho nhạc cụ này.'
                                    : 'No bundled 3D model available for this instrument.',
                                style: const TextStyle(
                                  fontFamily: 'monospace',
                                  fontSize: 12,
                                  color: BlindspotColors.inkMuted,
                                ),
                              );
                            }
                            final asset = snap.data!;
                            final kb = (asset.sizeBytes / 1024).toStringAsFixed(1);
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '3D GLB (glTF 2.0 · Draco · $kb KB) · Header: ${asset.validGlbHeader ? "OK" : "Invalid"}',
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                    fontSize: 11.5,
                                    color: BlindspotColors.accentJade,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  widget.locale == AppLocale.vi
                                      ? 'Ghi chú: Tệp GLB nén Draco đã được đóng gói sẵn. Trình dựng lưới 3D tương tác sẽ mở ở giai đoạn 3D Explorer.'
                                      : 'Note: Draco-compressed GLB is bundled. Interactive 3D mesh rendering arrives in the 3D Explorer phase.',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: BlindspotColors.inkMuted,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 28),
                LayoutBuilder(
                  builder: (context, constraints) {
                    const spacing = 18.0;
                    final cardWidth = (constraints.maxWidth - spacing * (columns - 1)) / columns;
                    return Wrap(
                      spacing: spacing,
                      runSpacing: spacing,
                      children: widget.instruments
                          .map(
                            (item) => SizedBox(
                              width: cardWidth,
                              child: InstrumentPlacardCard(
                                instrument: item,
                                locale: widget.locale,
                                selected: active?.id == item.id,
                                onTap: () => setState(() => _selectedId = item.id),
                              ),
                            ),
                          )
                          .toList(),
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  final String label;
  final String value;

  const _MetaRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.8,
            color: BlindspotColors.inkMuted,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            height: 1.5,
            color: BlindspotColors.inkPrimary,
          ),
        ),
      ],
    );
  }
}
