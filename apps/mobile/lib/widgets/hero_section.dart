import 'package:flutter/material.dart';
import '../l10n/homepage_data.dart';
import '../theme/blindspot_theme.dart';

class HeroSection extends StatelessWidget {
  final AppLocale locale;
  final VoidCallback onExploreMuseum;
  final VoidCallback onDiscoverSounds;

  const HeroSection({
    super.key,
    required this.locale,
    required this.onExploreMuseum,
    required this.onDiscoverSounds,
  });

  @override
  Widget build(BuildContext context) {
    final palette = BlindspotPalette.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 960;

    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: palette.borderHairline),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 48 : 20,
        vertical: isWide ? 72 : 44,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1240),
          child: isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 6, child: _HeroCopy(locale: locale, onExploreMuseum: onExploreMuseum, onDiscoverSounds: onDiscoverSounds)),
                    const SizedBox(width: 48),
                    Expanded(flex: 5, child: _HeroEmblemCard(locale: locale)),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HeroCopy(locale: locale, onExploreMuseum: onExploreMuseum, onDiscoverSounds: onDiscoverSounds),
                    const SizedBox(height: 32),
                    _HeroEmblemCard(locale: locale),
                  ],
                ),
        ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  final AppLocale locale;
  final VoidCallback onExploreMuseum;
  final VoidCallback onDiscoverSounds;

  const _HeroCopy({
    required this.locale,
    required this.onExploreMuseum,
    required this.onDiscoverSounds,
  });

  @override
  Widget build(BuildContext context) {
    final palette = BlindspotPalette.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final headlineSize = width >= 960 ? 52.0 : 34.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heroEyebrow.resolve(locale).toUpperCase(),
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.4,
            color: palette.accentBronze,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          heroTitle.resolve(locale),
          style: TextStyle(
            fontFamily: BlindspotTheme.fontDisplay,
            fontSize: headlineSize,
            height: 1.1,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.6,
            color: palette.inkPrimary,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          heroSubtitle.resolve(locale),
          style: TextStyle(
            fontSize: 16.5,
            height: 1.65,
            color: palette.inkSecondary,
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton(
              onPressed: onExploreMuseum,
              style: FilledButton.styleFrom(
                backgroundColor: palette.accentBronze,
                foregroundColor: palette.inkOnDark,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
              ),
              child: Text(
                locale == AppLocale.vi ? 'Khám phá Bảo tàng' : 'Explore the Museum',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            OutlinedButton(
              onPressed: onDiscoverSounds,
              style: OutlinedButton.styleFrom(
                foregroundColor: palette.inkPrimary,
                backgroundColor: palette.bgPaper,
                side: BorderSide(color: palette.borderStrong),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
              ),
              child: Text(
                locale == AppLocale.vi ? 'Khám phá Thanh âm' : 'Discover the Sounds',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: palette.accentJade,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                locale == AppLocale.vi
                    ? 'Phiên bản Giới thiệu · Dữ liệu lưu trữ song ngữ Việt – Anh'
                    : 'Preview Edition · Bilingual Vietnamese–English Archive',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: palette.inkMuted,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _HeroEmblemCard extends StatelessWidget {
  final AppLocale locale;

  const _HeroEmblemCard({required this.locale});

  @override
  Widget build(BuildContext context) {
    final palette = BlindspotPalette.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: palette.bgPaper,
        border: Border.all(color: palette.borderHairline),
      ),
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              color: palette.bgLacquer,
              child: CustomPaint(painter: _HeroHarmonicPainter(palette)),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            locale == AppLocale.vi
                ? 'Đồ họa minh họa · Họa tiết Trống đồng & Bồi âm Đàn Bầu'
                : 'Illustrative Emblem · Bronze Drum & Monochord Harmonics',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'monospace',
              fontSize: 11,
              color: palette.inkMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroHarmonicPainter extends CustomPainter {
  final BlindspotPalette palette;

  _HeroHarmonicPainter(this.palette);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final ringGold = Paint()
      ..color = palette.accentGold.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;
    final ringIvory = Paint()
      ..color = palette.inkOnDark.withValues(alpha: 0.22)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    canvas.drawCircle(center, size.width * 0.39, ringGold);
    canvas.drawCircle(center, size.width * 0.31, ringIvory);
    canvas.drawCircle(center, size.width * 0.22, ringGold);
    canvas.drawCircle(center, size.width * 0.13, ringGold);

    final waveMain = Paint()
      ..color = palette.inkOnDark.withValues(alpha: 0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    final waveHarmonic = Paint()
      ..color = palette.accentGold.withValues(alpha: 0.72)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final left = size.width * 0.11;
    final right = size.width * 0.89;
    final midY = size.height / 2;

    final p1 = Path()
      ..moveTo(left, midY)
      ..quadraticBezierTo(size.width * 0.3, midY - size.height * 0.2, center.dx, midY)
      ..quadraticBezierTo(size.width * 0.7, midY + size.height * 0.2, right, midY);

    final p2 = Path()
      ..moveTo(left, midY)
      ..quadraticBezierTo(size.width * 0.3, midY + size.height * 0.2, center.dx, midY)
      ..quadraticBezierTo(size.width * 0.7, midY - size.height * 0.2, right, midY);

    canvas.drawLine(Offset(left, midY), Offset(right, midY), ringIvory);
    canvas.drawPath(p1, waveMain);
    canvas.drawPath(p2, waveHarmonic);
    canvas.drawCircle(center, 5, Paint()..color = palette.accentGold);
  }

  @override
  bool shouldRepaint(covariant _HeroHarmonicPainter oldDelegate) =>
      oldDelegate.palette != palette;
}
