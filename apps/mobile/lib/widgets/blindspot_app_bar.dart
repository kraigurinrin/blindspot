import 'package:flutter/material.dart';
import '../l10n/homepage_data.dart';
import '../theme/blindspot_theme.dart';

class BlindspotAppBar extends StatelessWidget {
  final AppLocale locale;
  final ThemeMode themeMode;
  final ValueChanged<AppLocale> onLocaleChanged;
  final ValueChanged<ThemeMode> onThemeModeChanged;
  final VoidCallback? onOpenDrawer;
  final void Function(String sectionId) onNavigateSection;

  const BlindspotAppBar({
    super.key,
    required this.locale,
    this.themeMode = ThemeMode.system,
    required this.onLocaleChanged,
    required this.onThemeModeChanged,
    required this.onNavigateSection,
    this.onOpenDrawer,
  });

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 960;
    final p = BlindspotPalette.of(context);

    return Container(
      decoration: BoxDecoration(
        color: p.bgParchment,
        border: Border(
          bottom: BorderSide(color: p.borderHairline),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1240),
          child: Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    CustomPaint(
                      size: const Size(32, 32),
                      painter: _BrandMarkPainter(p),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'BLINDSPOT',
                            style: TextStyle(
                              fontFamily: BlindspotTheme.fontDisplay,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.4,
                              color: p.inkPrimary,
                            ),
                          ),
                          Text(
                            locale == AppLocale.vi
                                ? 'Bảo tàng Nhạc cụ Dân tộc'
                                : 'Vietnamese Instrument Museum',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: p.inkSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (isWide) ...[
                _NavButton(
                  label: locale == AppLocale.vi ? 'Nhạc cụ tiêu biểu' : 'Instruments',
                  onTap: () => onNavigateSection('featured'),
                ),
                _NavButton(
                  label: locale == AppLocale.vi ? 'Vùng & Hệ loại' : 'Regions & Families',
                  onTap: () => onNavigateSection('regions'),
                ),
                _NavButton(
                  label: locale == AppLocale.vi ? 'Phòng Âm nhạc' : 'Music Lab',
                  onTap: () => onNavigateSection('music-lab'),
                ),
                _NavButton(
                  label: locale == AppLocale.vi ? 'Nhận diện AI' : 'AI Recognition',
                  onTap: () => onNavigateSection('ai-recognition'),
                ),
                _NavButton(
                  label: locale == AppLocale.vi ? 'Sứ mệnh di sản' : 'Heritage',
                  onTap: () => onNavigateSection('heritage'),
                ),
                const SizedBox(width: 12),
              ],
              PopupMenuButton<ThemeMode>(
                key: const Key('theme-menu-button'),
                initialValue: themeMode,
                tooltip: locale == AppLocale.vi ? 'Giao diện' : 'Theme',
                onSelected: onThemeModeChanged,
                icon: Icon(
                  switch (themeMode) {
                    ThemeMode.light => Icons.light_mode_outlined,
                    ThemeMode.dark => Icons.dark_mode_outlined,
                    ThemeMode.system => Icons.brightness_auto_outlined,
                  },
                  size: 20,
                  color: p.inkPrimary,
                ),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: ThemeMode.system,
                    child: Text(locale == AppLocale.vi ? 'Hệ thống' : 'System'),
                  ),
                  PopupMenuItem(
                    value: ThemeMode.light,
                    child: Text(locale == AppLocale.vi ? 'Sáng' : 'Light'),
                  ),
                  PopupMenuItem(
                    value: ThemeMode.dark,
                    child: Text(locale == AppLocale.vi ? 'Tối' : 'Dark'),
                  ),
                ],
              ),
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: p.bgPaper,
                  border: Border.all(color: p.borderHairline),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _LangButton(
                      label: 'VI',
                      active: locale == AppLocale.vi,
                      onTap: () => onLocaleChanged(AppLocale.vi),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Text(
                        '/',
                        style: TextStyle(
                          fontSize: 12,
                          color: p.inkMuted,
                        ),
                      ),
                    ),
                    _LangButton(
                      label: 'EN',
                      active: locale == AppLocale.en,
                      onTap: () => onLocaleChanged(AppLocale.en),
                    ),
                  ],
                ),
              ),
              if (!isWide && onOpenDrawer != null) ...[
                const SizedBox(width: 8),
                IconButton(
                  onPressed: onOpenDrawer,
                  icon: Icon(Icons.menu, color: p.inkPrimary),
                  tooltip: locale == AppLocale.vi ? 'Mở menu' : 'Open menu',
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _NavButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final p = BlindspotPalette.of(context);
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: p.inkSecondary,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500),
      ),
    );
  }
}

class _LangButton extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _LangButton({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = BlindspotPalette.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(2),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: active ? p.bgLacquer : Colors.transparent,
          borderRadius: BorderRadius.circular(2),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'monospace',
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: active ? p.inkOnDark : p.inkMuted,
          ),
        ),
      ),
    );
  }
}

class _BrandMarkPainter extends CustomPainter {
  final BlindspotPalette p;
  _BrandMarkPainter(this.p);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outer = Paint()
      ..color = p.inkPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    final bronze = Paint()
      ..color = p.accentBronze
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final core = Paint()
      ..color = p.accentBronze
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, size.width * 0.44, outer);
    canvas.drawCircle(center, size.width * 0.28, bronze);
    canvas.drawCircle(center, size.width * 0.1, core);
  }

  @override
  bool shouldRepaint(covariant _BrandMarkPainter oldDelegate) => oldDelegate.p != p;
}
