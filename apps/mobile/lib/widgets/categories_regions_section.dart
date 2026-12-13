import 'package:flutter/material.dart';
import '../l10n/homepage_data.dart';
import '../src/rust/api.dart' show FfiFamilySummary, FfiRegionSummary;
import '../theme/blindspot_theme.dart';

class CategoriesRegionsSection extends StatelessWidget {
  final AppLocale locale;
  final List<FfiFamilySummary>? families;
  final List<FfiRegionSummary>? regions;

  const CategoriesRegionsSection({
    super.key,
    required this.locale,
    this.families,
    this.regions,
  });

  @override
  Widget build(BuildContext context) {
    final palette = BlindspotPalette.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final columns = width >= 1024 ? 4 : (width >= 640 ? 2 : 1);

    return Container(
      decoration: BoxDecoration(
        color: palette.bgLinen,
        border: Border(bottom: BorderSide(color: palette.borderHairline)),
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
                (locale == AppLocale.vi ? 'Phân loại & Địa văn hóa' : 'Taxonomy & Geography').toUpperCase(),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: palette.accentBronze,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                locale == AppLocale.vi
                    ? 'Khám phá theo Hệ loại & Vùng văn hóa'
                    : 'Explore by Instrument Family & Region',
                style: TextStyle(
                  fontFamily: BlindspotTheme.fontDisplay,
                  fontSize: width >= 960 ? 38 : 28,
                  fontWeight: FontWeight.w600,
                  color: palette.inkPrimary,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                (locale == AppLocale.vi
                        ? 'Bốn hệ loại nhạc cụ truyền thống'
                        : 'Four Organological Families')
                    .toUpperCase(),
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.0,
                  color: palette.inkSecondary,
                ),
              ),
              const SizedBox(height: 14),
              LayoutBuilder(
                builder: (context, constraints) {
                  const spacing = 16.0;
                  final cardWidth = (constraints.maxWidth - spacing * (columns - 1)) / columns;
                  final resolvedFamilies = (families != null && families!.isNotEmpty)
                      ? families!
                          .map((f) => CategoryItem(
                                id: f.id,
                                viName: f.viName,
                                enName: f.enName,
                                hornbostel: f.hornbostel,
                                examples: LocalizedText(vi: f.examples.vi, en: f.examples.en),
                              ))
                          .toList()
                      : instrumentFamilies;
                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: resolvedFamilies
                        .map(
                          (fam) => SizedBox(
                            width: cardWidth,
                            child: _TaxonomyCard(family: fam, locale: locale),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
              const SizedBox(height: 40),
              Text(
                (locale == AppLocale.vi
                        ? 'Bốn không gian diễn xướng tiêu biểu'
                        : 'Four Cultural Soundscapes')
                    .toUpperCase(),
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.0,
                  color: palette.inkSecondary,
                ),
              ),
              const SizedBox(height: 14),
              LayoutBuilder(
                builder: (context, constraints) {
                  const spacing = 16.0;
                  final cardWidth = (constraints.maxWidth - spacing * (columns - 1)) / columns;
                  final resolvedRegions = (regions != null && regions!.isNotEmpty)
                      ? regions!
                          .map((r) => RegionItem(
                                id: r.id,
                                name: LocalizedText(vi: r.name.vi, en: r.name.en),
                                tradition: LocalizedText(vi: r.tradition.vi, en: r.tradition.en),
                                summary: LocalizedText(vi: r.summary.vi, en: r.summary.en),
                              ))
                          .toList()
                      : culturalRegions;
                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: resolvedRegions
                        .map(
                          (region) => SizedBox(
                            width: cardWidth,
                            child: _RegionCard(region: region, locale: locale),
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

class _TaxonomyCard extends StatelessWidget {
  final CategoryItem family;
  final AppLocale locale;

  const _TaxonomyCard({required this.family, required this.locale});

  @override
  Widget build(BuildContext context) {
    final palette = BlindspotPalette.of(context);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: palette.bgPaper,
        border: Border.all(color: palette.borderHairline),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              border: Border.all(color: palette.borderHairline),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Text(
              'H–S ${family.hornbostel}',
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 11,
                color: palette.inkMuted,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            locale == AppLocale.vi ? family.viName : family.enName,
            style: TextStyle(
              fontFamily: BlindspotTheme.fontDisplay,
              fontSize: 21,
              fontWeight: FontWeight.w600,
              color: palette.inkPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            locale == AppLocale.vi ? family.enName : family.viName,
            style: TextStyle(fontSize: 12.5, color: palette.inkMuted),
          ),
          const SizedBox(height: 10),
          Text(
            family.examples.resolve(locale),
            style: TextStyle(fontSize: 13.5, color: palette.inkSecondary),
          ),
        ],
      ),
    );
  }
}

class _RegionCard extends StatelessWidget {
  final RegionItem region;
  final AppLocale locale;

  const _RegionCard({required this.region, required this.locale});

  @override
  Widget build(BuildContext context) {
    final palette = BlindspotPalette.of(context);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: palette.bgPaper,
        border: Border.all(color: palette.borderHairline),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            region.tradition.resolve(locale),
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: palette.accentBronze,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            region.name.resolve(locale),
            style: TextStyle(
              fontFamily: BlindspotTheme.fontDisplay,
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: palette.inkPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            region.summary.resolve(locale),
            style: TextStyle(fontSize: 13.5, color: palette.inkSecondary),
          ),
        ],
      ),
    );
  }
}
