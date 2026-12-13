import 'package:flutter/material.dart';
import '../l10n/homepage_data.dart';
import '../theme/blindspot_theme.dart';
import 'instrument_placard_card.dart';

class FeaturedInstrumentsSection extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = width >= 1024 ? 4 : (width >= 640 ? 2 : 1);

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
                (locale == AppLocale.vi ? 'Hiện vật Tiêu biểu' : 'Curated Collection').toUpperCase(),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: BlindspotColors.accentBronze,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                locale == AppLocale.vi
                    ? 'Những thanh âm định hình bản sắc'
                    : 'Featured Traditional Instruments',
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: width >= 960 ? 38 : 28,
                  fontWeight: FontWeight.w600,
                  color: BlindspotColors.inkPrimary,
                ),
              ),
              const SizedBox(height: 12),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Text(
                  locale == AppLocale.vi
                      ? 'Mỗi nhạc cụ được cung cấp từ lõi Rust dùng chung qua Flutter–Rust Bridge. Trang chi tiết và mô hình 3D glTF sẽ mở ở giai đoạn Bảo tàng Số.'
                      : 'Each instrument is served from the shared Rust core via Flutter–Rust Bridge. Full detail pages and 3D glTF models arrive in the Digital Museum phase.',
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.6,
                    color: BlindspotColors.inkSecondary,
                  ),
                ),
              ),
              const SizedBox(height: 32),
              if (isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: CircularProgressIndicator(color: BlindspotColors.accentBronze),
                  ),
                )
              else if (errorMessage != null)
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
                          errorMessage!,
                          style: const TextStyle(color: BlindspotColors.accentVermilion),
                        ),
                      ),
                      if (onRetry != null)
                        TextButton(
                          onPressed: onRetry,
                          child: Text(locale == AppLocale.vi ? 'Thử lại' : 'Retry'),
                        ),
                    ],
                  ),
                )
              else if (instruments.isEmpty)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: BlindspotColors.bgPaper,
                    border: Border.all(color: BlindspotColors.borderHairline),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    locale == AppLocale.vi
                        ? 'Chưa có hiện vật nào.'
                        : 'No instruments available.',
                    style: const TextStyle(color: BlindspotColors.inkSecondary),
                  ),
                )
              else
                LayoutBuilder(
                  builder: (context, constraints) {
                    const spacing = 18.0;
                    final cardWidth = (constraints.maxWidth - spacing * (columns - 1)) / columns;
                    return Wrap(
                      spacing: spacing,
                      runSpacing: spacing,
                      children: instruments
                          .map(
                            (item) => SizedBox(
                              width: cardWidth,
                              child: InstrumentPlacardCard(instrument: item, locale: locale),
                            ),
                          )
                          .toList(),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
