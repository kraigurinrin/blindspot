import 'package:flutter/material.dart';
import '../l10n/homepage_data.dart';
import '../theme/blindspot_theme.dart';

class HeritageMissionSection extends StatelessWidget {
  final AppLocale locale;

  const HeritageMissionSection({super.key, required this.locale});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = width >= 768 ? 3 : 1;

    final pillars = [
      (
        'I',
        locale == AppLocale.vi ? 'Nguồn trích dẫn minh bạch' : 'Traceable Cultural Sources',
        locale == AppLocale.vi
            ? 'Mọi thông tin về nguồn gốc, vật liệu chế tác và cộng đồng dân tộc đều gắn trạng thái kiểm chứng và thư mục tham khảo rõ ràng.'
            : 'Every historical or cultural entry tracks bibliographic citations and verification status rather than unverified summaries.',
      ),
      (
        'II',
        locale == AppLocale.vi ? 'Phân biệt âm thanh thực địa' : 'Authentic vs. Synthesized Audio',
        locale == AppLocale.vi
            ? 'Hệ thống phân tách rạch ròi bản thu nghệ nhân thực địa với mô phỏng tổng hợp để giữ trọn giá trị tư liệu.'
            : 'Field recordings by traditional artisans are explicitly distinguished from synthesized acoustic demonstrations.',
      ),
      (
        'III',
        locale == AppLocale.vi ? 'Ngoại tuyến & Đồng bộ cục bộ' : 'Offline-First & Local Sync Ready',
        locale == AppLocale.vi
            ? 'Kiến trúc lõi Rust + SQLite cho phép lưu trữ siêu dữ liệu cốt lõi ngoại tuyến và chia sẻ trực tiếp qua Wi-Fi LAN / Bluetooth không cần tài khoản.'
            : 'A shared Rust + SQLite core keeps core metadata offline-ready, with planned account-free device-to-device sync over Wi-Fi LAN and Bluetooth.',
      ),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: BlindspotColors.bgLinen,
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
                (locale == AppLocale.vi
                        ? 'Chuẩn mực Tư liệu & Bảo tồn'
                        : 'Preservation & Provenance')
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
                locale == AppLocale.vi
                    ? 'Tôn trọng sự thật lịch sử, nghệ nhân và bản địa'
                    : 'Grounded in Verified Sources, Artisans, and Local Access',
                style: TextStyle(
                  fontFamily: BlindspotTheme.fontDisplay,
                  fontSize: width >= 960 ? 38 : 28,
                  fontWeight: FontWeight.w600,
                  color: BlindspotColors.inkPrimary,
                ),
              ),
              const SizedBox(height: 32),
              LayoutBuilder(
                builder: (context, constraints) {
                  const spacing = 18.0;
                  final cardWidth = (constraints.maxWidth - spacing * (columns - 1)) / columns;
                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: pillars
                        .map(
                          (p) => SizedBox(
                            width: cardWidth,
                            child: Container(
                              padding: const EdgeInsets.all(22),
                              decoration: BoxDecoration(
                                color: BlindspotColors.bgPaper,
                                border: Border.all(color: BlindspotColors.borderHairline),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p.$1,
                                    style: const TextStyle(
                                      fontFamily: BlindspotTheme.fontDisplay,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                      color: BlindspotColors.accentBronze,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    p.$2,
                                    style: const TextStyle(
                                      fontFamily: BlindspotTheme.fontDisplay,
                                      fontSize: 21,
                                      fontWeight: FontWeight.w600,
                                      color: BlindspotColors.inkPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    p.$3,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      height: 1.6,
                                      color: BlindspotColors.inkSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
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
