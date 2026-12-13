import 'package:flutter/material.dart';
import '../l10n/homepage_data.dart';
import '../src/rust/api.dart' show FfiScalePreview;
import '../theme/blindspot_theme.dart';

class MusicLabPreviewSection extends StatefulWidget {
  final AppLocale locale;
  final List<FfiScalePreview>? scales;

  const MusicLabPreviewSection({
    super.key,
    required this.locale,
    this.scales,
  });

  @override
  State<MusicLabPreviewSection> createState() => _MusicLabPreviewSectionState();
}

class _MusicLabPreviewSectionState extends State<MusicLabPreviewSection> {
  String _selectedScaleId = musicLabScales.first.id;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 960;
    final resolvedScales = (widget.scales != null && widget.scales!.isNotEmpty)
        ? widget.scales!
            .map(
              (s) => ScalePreview(
                id: s.id,
                name: LocalizedText(vi: s.name.vi, en: s.name.en),
                systemNote: LocalizedText(vi: s.systemNote.vi, en: s.systemNote.en),
                intervals: s.intervals
                    .map(
                      (iv) => ScaleInterval(
                        label: iv.label,
                        ratio: iv.ratio,
                        freqHz: iv.freqHz,
                      ),
                    )
                    .toList(),
              ),
            )
            .toList()
        : musicLabScales;
    final activeScale = resolvedScales.firstWhere(
      (s) => s.id == _selectedScaleId,
      orElse: () => resolvedScales.first,
    );

    return Container(
      decoration: const BoxDecoration(
        color: BlindspotColors.bgLacquer,
        border: Border(bottom: BorderSide(color: BlindspotColors.borderDarkHairline)),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 48 : 20,
        vertical: 64,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1240),
          child: isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(child: _LabCopy(locale: widget.locale)),
                    const SizedBox(width: 48),
                    Expanded(
                      child: _LabPanel(
                        locale: widget.locale,
                        activeScale: activeScale,
                        selectedId: _selectedScaleId,
                        onSelectScale: (id) => setState(() => _selectedScaleId = id),
                      ),
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _LabCopy(locale: widget.locale),
                    const SizedBox(height: 28),
                    _LabPanel(
                      locale: widget.locale,
                      activeScale: activeScale,
                      selectedId: _selectedScaleId,
                      onSelectScale: (id) => setState(() => _selectedScaleId = id),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _LabCopy extends StatelessWidget {
  final AppLocale locale;

  const _LabCopy({required this.locale});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          (locale == AppLocale.vi
                  ? 'Phòng Thí nghiệm Âm nhạc · Xem trước'
                  : 'Music Lab · Conceptual Preview')
              .toUpperCase(),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.4,
            color: BlindspotColors.accentGold,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          locale == AppLocale.vi
              ? 'Âm học truyền thống vượt ra ngoài hệ bình quân 12 cung'
              : 'Traditional Acoustics Beyond 12-Tone Equal Temperament',
          style: const TextStyle(
            fontFamily: BlindspotTheme.fontDisplay,
            fontSize: 34,
            height: 1.15,
            fontWeight: FontWeight.w600,
            color: BlindspotColors.inkOnDark,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          locale == AppLocale.vi
              ? 'Nhiều nhạc cụ Việt Nam sử dụng quãng trung tính, luyến vi cung (nhấn) và chuỗi bồi âm tự nhiên. Phòng Âm nhạc đang được thiết kế trên lõi Rust DSP (WebAssembly & Native) để phân tích cao độ, thang âm, FFT và phổ âm.'
              : 'Vietnamese traditional music relies on neutral intervals, microtonal pitch bending (nhấn), and natural overtone series. Our upcoming Rust DSP Music Lab will bring pitch tracking, scale comparison, FFT, and spectrogram analysis.',
          style: const TextStyle(
            fontSize: 15.5,
            height: 1.65,
            color: BlindspotColors.inkOnDarkMuted,
          ),
        ),
      ],
    );
  }
}

class _LabPanel extends StatelessWidget {
  final AppLocale locale;
  final ScalePreview activeScale;
  final String selectedId;
  final ValueChanged<String> onSelectScale;

  const _LabPanel({
    required this.locale,
    required this.activeScale,
    required this.selectedId,
    required this.onSelectScale,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: BlindspotColors.bgLacquerElevated,
        border: Border.all(color: BlindspotColors.borderDarkHairline),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'DSP-PREVIEW · NON-12-TET',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11,
                  color: BlindspotColors.inkOnDarkMuted,
                ),
              ),
              Text(
                locale == AppLocale.vi ? 'Minh họa khái niệm' : 'Illustrative Preview',
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11,
                  color: BlindspotColors.inkOnDarkMuted,
                ),
              ),
            ],
          ),
          const Divider(height: 20, color: BlindspotColors.borderDarkHairline),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: musicLabScales.map((scale) {
              final selected = scale.id == selectedId;
              return ChoiceChip(
                label: Text(scale.name.resolve(locale)),
                selected: selected,
                onSelected: (_) => onSelectScale(scale.id),
                selectedColor: BlindspotColors.accentGold,
                backgroundColor: BlindspotColors.bgLacquer,
                labelStyle: TextStyle(
                  fontSize: 12.5,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  color: selected ? BlindspotColors.bgLacquer : BlindspotColors.inkOnDarkMuted,
                ),
                side: BorderSide(
                  color: selected
                      ? BlindspotColors.accentGold
                      : BlindspotColors.borderDarkHairline,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          Text(
            activeScale.systemNote.resolve(locale),
            style: const TextStyle(
              fontSize: 13.5,
              color: BlindspotColors.inkOnDarkMuted,
            ),
          ),
          const SizedBox(height: 16),
          ...activeScale.intervals.map((step) {
            final fraction = (step.freqHz / 750.0).clamp(0.08, 1.0);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  SizedBox(
                    width: 78,
                    child: Text(
                      step.label,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12.5,
                        color: BlindspotColors.inkOnDark,
                      ),
                    ),
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: fraction,
                        minHeight: 6,
                        backgroundColor: BlindspotColors.inkOnDark.withValues(alpha: 0.1),
                        valueColor: const AlwaysStoppedAnimation(BlindspotColors.accentGold),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${step.ratio} · ${step.freqHz} Hz',
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 11.5,
                      color: BlindspotColors.inkOnDarkMuted,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
