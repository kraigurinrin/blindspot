import 'package:flutter/material.dart';
import '../l10n/homepage_data.dart';
import '../theme/blindspot_theme.dart';

class SiteFooter extends StatelessWidget {
  final AppLocale locale;

  const SiteFooter({super.key, required this.locale});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Container(
      color: BlindspotColors.bgLacquer,
      padding: EdgeInsets.symmetric(
        horizontal: width >= 960 ? 48 : 20,
        vertical: 48,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1240),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'BLINDSPOT',
                style: TextStyle(
                  fontFamily: BlindspotTheme.fontDisplay,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.4,
                  color: BlindspotColors.inkOnDark,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                locale == AppLocale.vi
                    ? 'Nền tảng bảo tồn số và nghiên cứu âm học nhạc cụ truyền thống Việt Nam.'
                    : 'A cultural preservation platform for Vietnamese traditional musical instruments and acoustic study.',
                style: const TextStyle(
                  fontSize: 14,
                  color: BlindspotColors.inkOnDarkMuted,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                locale == AppLocale.vi
                    ? 'Kiến trúc đa nền tảng: Web (SvelteKit) · Android · iOS · Windows (Flutter + Rust Core)'
                    : 'Cross-platform architecture: Web (SvelteKit) · Android · iOS · Windows (Flutter + Rust Core)',
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11.5,
                  color: BlindspotColors.accentGold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                locale == AppLocale.vi
                    ? 'Giai đoạn 1: Trang chủ đa nền tảng & Tài liệu Kiến trúc/Thiết kế. Đồ họa vector là minh họa khái niệm nội bộ.'
                    : 'Phase 1: Cross-platform Homepage & Architecture/Design System. Vector emblems are internal conceptual illustrations.',
                style: const TextStyle(
                  fontSize: 13,
                  color: BlindspotColors.inkOnDarkMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
