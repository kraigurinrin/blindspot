import 'package:flutter/material.dart';
import '../l10n/homepage_data.dart';
import '../theme/blindspot_theme.dart';

class InstrumentPlacardCard extends StatelessWidget {
  final FeaturedInstrument instrument;
  final AppLocale locale;
  final bool selected;
  final VoidCallback? onTap;

  const InstrumentPlacardCard({
    super.key,
    required this.instrument,
    required this.locale,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: selected ? BlindspotColors.bgLinen : BlindspotColors.bgPaper,
          border: Border.all(
            color: selected ? BlindspotColors.inkPrimary : BlindspotColors.borderHairline,
            width: selected ? 1.5 : 1,
          ),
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
                color: BlindspotColors.bgParchment,
                border: Border.all(color: BlindspotColors.borderHairline),
                borderRadius: BorderRadius.circular(2),
              ),
              child: CustomPaint(painter: _MotifPainter(instrument.motif)),
            ),
            const SizedBox(height: 16),
            Text(
              instrument.name.resolve(locale),
              style: const TextStyle(
                fontFamily: BlindspotTheme.fontDisplay,
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: BlindspotColors.inkPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              instrument.englishSubtitle,
              style: const TextStyle(
                fontSize: 12.5,
                color: BlindspotColors.inkMuted,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              instrument.ethnicGroup.resolve(locale).toUpperCase(),
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.6,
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
                color: selected ? BlindspotColors.coffee : BlindspotColors.bgParchment,
                border: Border.all(
                  color: selected ? BlindspotColors.coffee : BlindspotColors.borderHairline,
                ),
                borderRadius: BorderRadius.circular(2),
              ),
              child: Text(
                selected
                    ? (locale == AppLocale.vi ? 'Đang xem giới thiệu' : 'Viewing Introduction')
                    : (locale == AppLocale.vi
                        ? 'Đọc giới thiệu chi tiết →'
                        : 'Read Full Introduction →'),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: selected ? BlindspotColors.cream : BlindspotColors.inkSecondary,
                ),
              ),
            ),
          ],
        ),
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
          ..cubicTo(
            size.width * 0.14,
            size.height * 0.35,
            size.width * 0.18,
            size.height * 0.24,
            size.width * 0.22,
            size.height * 0.22,
          );
        canvas.drawPath(rod, bronze);
      case InstrumentMotif.danTranh:
        final box = Path()
          ..moveTo(size.width * 0.1, size.height * 0.6)
          ..lineTo(size.width * 0.9, size.height * 0.5)
          ..lineTo(size.width * 0.9, size.height * 0.72)
          ..lineTo(size.width * 0.1, size.height * 0.76)
          ..close();
        canvas.drawPath(box, primary);
        canvas.drawLine(
          Offset(size.width * 0.12, size.height * 0.65),
          Offset(size.width * 0.88, size.height * 0.61),
          bronze,
        );
      case InstrumentMotif.danTinh:
        final center = Offset(size.width * 0.26, size.height * 0.54);
        canvas.drawCircle(center, 20, primary);
        canvas.drawCircle(center, 5, bronze);
        canvas.drawLine(
          Offset(center.dx + 20, center.dy),
          Offset(size.width * 0.9, center.dy),
          primary,
        );
      case InstrumentMotif.khenMong:
        for (var i = 0; i < 6; i++) {
          final x = size.width * (0.35 + i * 0.06);
          final top = size.height * (0.18 + i * 0.04);
          final bottom = size.height * (0.84 - i * 0.03);
          canvas.drawLine(Offset(x, top), Offset(x, bottom), i.isEven ? bronze : primary);
        }
        canvas.drawLine(
          Offset(size.width * 0.16, size.height * 0.62),
          Offset(size.width * 0.72, size.height * 0.52),
          primary,
        );
      case InstrumentMotif.congChieng:
        canvas.drawCircle(Offset(size.width * 0.36, size.height * 0.5), 24, primary);
        canvas.drawCircle(
          Offset(size.width * 0.36, size.height * 0.5),
          8,
          Paint()..color = BlindspotColors.accentBronze,
        );
        canvas.drawCircle(Offset(size.width * 0.64, size.height * 0.54), 18, primary);
      case InstrumentMotif.danTrung:
        for (var i = 0; i < 7; i++) {
          final x = size.width * (0.2 + i * 0.1);
          final top = size.height * (0.18 + i * 0.04);
          final bottom = size.height * (0.84 - i * 0.04);
          canvas.drawLine(Offset(x, top), Offset(x, bottom), i.isEven ? primary : bronze);
        }
    }
  }

  @override
  bool shouldRepaint(covariant _MotifPainter oldDelegate) => oldDelegate.motif != motif;
}
