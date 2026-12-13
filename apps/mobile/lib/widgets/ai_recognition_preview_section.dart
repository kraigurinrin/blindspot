import 'package:flutter/material.dart';
import '../l10n/homepage_data.dart';
import '../theme/blindspot_theme.dart';

class AiRecognitionPreviewSection extends StatelessWidget {
  final AppLocale locale;

  const AiRecognitionPreviewSection({super.key, required this.locale});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 960;

    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: BlindspotColors.borderHairline)),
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
                    Expanded(child: _WorkflowCard(locale: locale)),
                    const SizedBox(width: 48),
                    Expanded(child: _AiCopy(locale: locale)),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _AiCopy(locale: locale),
                    const SizedBox(height: 28),
                    _WorkflowCard(locale: locale),
                  ],
                ),
        ),
      ),
    );
  }
}

class _WorkflowCard extends StatelessWidget {
  final AppLocale locale;

  const _WorkflowCard({required this.locale});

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
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              const Text(
                'AI-AUDIO · SINGLE INSTRUMENT',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11.5,
                  color: BlindspotColors.inkMuted,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: BlindspotColors.bgLinen,
                  border: Border.all(
                    color: BlindspotColors.accentVermilion.withValues(alpha: 0.28),
                  ),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  locale == AppLocale.vi
                      ? 'Lộ trình · Chưa kích hoạt'
                      : 'Roadmap Preview · Inactive',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: BlindspotColors.accentVermilion,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 24, color: BlindspotColors.borderHairline),
          _StepRow(
            number: '01',
            title: locale == AppLocale.vi
                ? 'Ghi âm hoặc tải tệp âm thanh'
                : 'Record or Upload Audio',
            body: locale == AppLocale.vi
                ? 'Nhận diện một nhạc cụ độc tấu từ đoạn thu thực địa hoặc phòng tập.'
                : 'Identify a single traditional instrument from a field or studio recording.',
          ),
          const SizedBox(height: 16),
          _StepRow(
            number: '02',
            title: locale == AppLocale.vi
                ? 'Trích xuất đặc trưng âm học'
                : 'Acoustic Feature Extraction',
            body: locale == AppLocale.vi
                ? 'Phân tích âm sắc, đường bao biên độ và chuỗi bồi âm đặc trưng.'
                : 'Analyze timbre, attack envelope, and characteristic harmonic profiles.',
          ),
          const SizedBox(height: 16),
          _StepRow(
            number: '03',
            title: locale == AppLocale.vi
                ? 'Dự đoán kèm mức độ tin cậy'
                : 'Prediction & Honest Uncertainty',
            body: locale == AppLocale.vi
                ? 'Hiển thị tên tiếng Việt – tiếng Anh, độ tin cậy và liên kết tới hồ sơ Bảo tàng. Nếu độ tin cậy thấp, hệ thống thông báo không chắc chắn thay vì đoán bừa.'
                : 'Returns Vietnamese & English names, confidence level, and Museum link—explicitly reporting uncertainty when confidence is insufficient.',
          ),
        ],
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  final String number;
  final String title;
  final String body;

  const _StepRow({
    required this.number,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 32,
          child: Text(
            number,
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: BlindspotColors.accentBronze,
            ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: BlindspotColors.inkPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                body,
                style: const TextStyle(
                  fontSize: 13.5,
                  color: BlindspotColors.inkSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AiCopy extends StatelessWidget {
  final AppLocale locale;

  const _AiCopy({required this.locale});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          (locale == AppLocale.vi ? 'Nhận diện Âm thanh AI' : 'AI Instrument Recognition')
              .toUpperCase(),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.4,
            color: BlindspotColors.accentBronze,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          locale == AppLocale.vi
              ? 'Nghe một giai điệu, tìm lại tên gọi và cội nguồn'
              : 'Hear a sound, trace it back to its instrument and heritage',
          style: const TextStyle(
            fontFamily: BlindspotTheme.fontDisplay,
            fontSize: 34,
            height: 1.15,
            fontWeight: FontWeight.w600,
            color: BlindspotColors.inkPrimary,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          locale == AppLocale.vi
              ? 'Mô-đun AI nhận diện nhạc cụ đơn âm được thiết kế như một dịch vụ phân loại chuyên biệt (kết nối trực tuyến), giúp học sinh, nhà nghiên cứu và du khách nhanh chóng nhận biết nhạc cụ và đọc hồ sơ văn hóa tương ứng.'
              : 'Designed as a dedicated online classification service for single-instrument recordings, connecting learners, researchers, and visitors directly to verified Digital Museum documentation.',
          style: const TextStyle(
            fontSize: 15.5,
            height: 1.65,
            color: BlindspotColors.inkSecondary,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.only(left: 12),
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(color: BlindspotColors.accentBronze, width: 2)),
          ),
          child: Text(
            locale == AppLocale.vi
                ? 'Lưu ý: Tính năng suy luận AI chưa được triển khai trong giai đoạn Trang chủ này.'
                : 'Note: Live AI audio inference is intentionally deferred to a later phase.',
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 12.5,
              color: BlindspotColors.inkMuted,
            ),
          ),
        ),
      ],
    );
  }
}
