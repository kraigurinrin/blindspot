import 'package:flutter/material.dart';
import '../l10n/homepage_data.dart';
import '../theme/blindspot_theme.dart';

class InstrumentPlacardCard extends StatelessWidget {
  final FeaturedInstrument instrument;
  final AppLocale locale;

  const InstrumentPlacardCard({
    super.key,
    required this.instrument,
    required this.locale,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: BlindspotColors.bgPaper,
        border: Border.all(color: BlindspotColors.borderHairline),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                instrument.catalogCode,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11.5,
                  color: BlindspotColors.inkMuted,
                ),
              ),
              Flexible(
                child: Text(
                  instrument.family.resolve(locale),
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: BlindspotColors.accentJade,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 20, color: BlindspotColors.borderHairline),
          Container(
            height: 84,
            width: double.infinity,
            decoration: BoxDecoration(
              color: BlindspotColors.bgLinen,
              borderRadius: BorderRadius.circular(2),
            ),
            child: CustomPaint(painter: _MotifPainter(instrument.motif)),
          ),
          const SizedBox(height: 16),
          Text(
            instrument.name.resolve(locale),
            style: const TextStyle(
              fontFamily: 'Georgia',
              fontSize: 23,
              fontWeight: FontWeight.w600,
              color: BlindspotColors.inkPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            instrument.englishSubtitle,
            style: const TextStyle(
              fontSize: 13,
              fontStyle: FontStyle.italic,
              color: BlindspotColors.inkSecondary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            instrument.region.resolve(locale).toUpperCase(),
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.8,
              color: BlindspotColors.accentBronze,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            instrument.description.resolve(locale),
            style: const TextStyle(
              fontSize: 14,
              height: 1.55,
              color: BlindspotColors.inkSecondary,
            ),
          ),
          const Divider(height: 28, color: BlindspotColors.borderHairline),
          Text(
            instrument.acousticHighlight.resolve(locale),
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 11.5,
              color: BlindspotColors.inkPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: BlindspotColors.bgParchment,
              border: Border.all(color: BlindspotColors.borderHairline),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              locale == AppLocale.vi
                  ? 'Hồ sơ Bảo tàng · Sắp mở'
                  : 'Museum Record · Next Phase',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: BlindspotColors.inkMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MotifPainter extends CustomPainter {
  final InstrumentMotif motif;

  _MotifPainter(this.motif);

  @override
  void paint(Canvas canvas, Size size) {
    final primary = Paint()
      ..color = BlindspotColors.inkPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8;
    final bronze = Paint()
      ..color = BlindspotColors.accentBronze
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    switch (motif) {
      case InstrumentMotif.danBau:
        final y = size.height * 0.68;
        canvas.drawLine(Offset(size.width * 0.1, y), Offset(size.width * 0.9, y), primary);
        final rod = Path()
          ..moveTo(size.width * 0.14, y)
          ..cubicTo(size.width * 0.14, size.height * 0.35, size.width * 0.18, size.height * 0.24, size.width * 0.22, size.height * 0.22);
        canvas.drawPath(rod, bronze);
      case InstrumentMotif.danTranh:
        final box = Path()
          ..moveTo(size.width * 0.1, size.height * 0.6)
          ..lineTo(size.width * 0.9, size.height * 0.5)
          ..lineTo(size.width * 0.9, size.height * 0.72)
          ..lineTo(size.width * 0.1, size.height * 0.76)
          ..close();
        canvas.drawPath(box, primary);
        canvas.drawLine(Offset(size.width * 0.12, size.height * 0.65), Offset(size.width * 0.88, size.height * 0.61), bronze);
      case InstrumentMotif.congChieng:
        canvas.drawCircle(Offset(size.width * 0.36, size.height * 0.5), 24, primary);
        canvas.drawCircle(Offset(size.width * 0.36, size.height * 0.5), 8, Paint()..color = BlindspotColors.accentBronze);
        canvas.drawCircle(Offset(size.width * 0.64, size.height * 0.54), 18, primary);
      case InstrumentMotif.saoTruc:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset(size.width * 0.5, size.height * 0.5), width: size.width * 0.78, height: 10),
            const Radius.circular(4),
          ),
          primary,
        );
        for (final frac in [0.24, 0.46, 0.54, 0.62, 0.70]) {
          canvas.drawCircle(
            Offset(size.width * frac, size.height * 0.5),
            2.2,
            Paint()..color = frac == 0.24 ? BlindspotColors.accentBronze : BlindspotColors.inkPrimary,
          );
        }
    }
  }

  @override
  bool shouldRepaint(covariant _MotifPainter oldDelegate) => oldDelegate.motif != motif;
}
