import 'package:flutter/material.dart';
import '../l10n/ethnic_54_data.dart';
import '../l10n/homepage_data.dart';
import '../theme/blindspot_theme.dart';

class EthnicLibrarySection extends StatefulWidget {
  final AppLocale locale;

  const EthnicLibrarySection({super.key, required this.locale});

  @override
  State<EthnicLibrarySection> createState() => _EthnicLibrarySectionState();
}

class _EthnicLibrarySectionState extends State<EthnicLibrarySection> {
  String _selectedRegion = 'all';
  String _query = '';
  bool _expanded = false;
  final Set<String> _visitedRegions = {'dong-bang-bac-bo'};

  List<EthnicGroupItem> get _filtered {
    final q = _query.trim().toLowerCase();
    return ethnic54List.where((item) {
      if (_selectedRegion != 'all' && item.regionId != _selectedRegion) {
        return false;
      }
      if (q.isNotEmpty) {
        final hay = '${item.name} ${item.primaryInstrument} ${item.notes}'.toLowerCase();
        if (!hay.contains(q)) return false;
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final items = _filtered;
    final visible = _expanded ? items : items.take(10).toList();

    return Container(
      decoration: const BoxDecoration(
        color: BlindspotColors.bgLinen,
        border: Border(bottom: BorderSide(color: BlindspotColors.borderHairline)),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: width >= 960 ? 48 : 20,
        vertical: 56,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1240),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.locale == AppLocale.vi
                    ? 'THƯ VIỆN 54 DÂN TỘC & HỘ CHIẾU VĂN HÓA'
                    : '54 ETHNIC GROUPS LIBRARY & CULTURAL PASSPORT',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.3,
                  color: BlindspotColors.accentBronze,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.locale == AppLocale.vi
                    ? 'Tra cứu 54 Dân tộc Việt Nam (${items.length}/54)'
                    : 'Explore 54 Ethnic Groups (${items.length}/54)',
                style: TextStyle(
                  fontFamily: BlindspotTheme.fontDisplay,
                  fontSize: width >= 960 ? 36 : 26,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.9,
                  color: BlindspotColors.inkPrimary,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                widget.locale == AppLocale.vi
                    ? 'Quan hệ Nhiều–Nhiều (Many-to-Many) · Hộ chiếu Văn hóa đã mở khóa ${_visitedRegions.length}/8 vùng miền.'
                    : 'Many-to-Many ethnomusicological catalog · Cultural Passport: ${_visitedRegions.length}/8 regions unlocked.',
                style: const TextStyle(
                  fontSize: 14,
                  color: BlindspotColors.inkSecondary,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: BlindspotColors.bgPaper,
                  hintText: widget.locale == AppLocale.vi
                      ? 'Tìm dân tộc hoặc nhạc cụ (Đàn tính, Khèn, Chapi, Brâu...)'
                      : 'Search ethnic group or instrument...',
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: regionLabelsVi.entries.map((entry) {
                  final selected = _selectedRegion == entry.key;
                  return ChoiceChip(
                    label: Text(entry.value),
                    selected: selected,
                    selectedColor: BlindspotColors.coffee,
                    backgroundColor: BlindspotColors.bgPaper,
                    labelStyle: TextStyle(
                      color: selected ? BlindspotColors.cream : BlindspotColors.inkSecondary,
                    ),
                    onSelected: (_) => setState(() {
                      _selectedRegion = entry.key;
                      if (entry.key != 'all') _visitedRegions.add(entry.key);
                    }),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              ...visible.map(
                (entry) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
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
                          Expanded(
                            child: Text(
                              '#${entry.index.toString().padLeft(2, '0')} · ${entry.name} — ${entry.primaryInstrument}',
                              style: const TextStyle(
                                fontFamily: BlindspotTheme.fontDisplay,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: BlindspotColors.inkPrimary,
                              ),
                            ),
                          ),
                          Text(
                            regionLabelsVi[entry.regionId] ?? '',
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 11,
                              color: BlindspotColors.inkMuted,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        entry.notes,
                        style: const TextStyle(
                          fontSize: 13,
                          color: BlindspotColors.inkSecondary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${entry.family} · ${entry.material} · ${entry.mood} · ${entry.context}',
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 11,
                          color: BlindspotColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (items.length > 10)
                TextButton(
                  onPressed: () => setState(() => _expanded = !_expanded),
                  child: Text(
                    _expanded
                        ? (widget.locale == AppLocale.vi ? 'Thu gọn' : 'Show Fewer')
                        : (widget.locale == AppLocale.vi
                            ? 'Xem tất cả ${items.length} dân tộc →'
                            : 'Show All ${items.length} Groups →'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
