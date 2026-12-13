enum AppLocale { vi, en }

class LocalizedText {
  final String vi;
  final String en;

  const LocalizedText({required this.vi, required this.en});

  String resolve(AppLocale locale) => locale == AppLocale.vi ? vi : en;
}

enum InstrumentMotif { danBau, danTranh, congChieng, saoTruc }

class FeaturedInstrument {
  final String id;
  final String catalogCode;
  final LocalizedText name;
  final String englishSubtitle;
  final LocalizedText family;
  final LocalizedText region;
  final LocalizedText description;
  final LocalizedText acousticHighlight;
  final InstrumentMotif motif;

  const FeaturedInstrument({
    required this.id,
    required this.catalogCode,
    required this.name,
    required this.englishSubtitle,
    required this.family,
    required this.region,
    required this.description,
    required this.acousticHighlight,
    required this.motif,
  });
}

class CategoryItem {
  final String id;
  final String viName;
  final String enName;
  final String hornbostel;
  final LocalizedText examples;

  const CategoryItem({
    required this.id,
    required this.viName,
    required this.enName,
    required this.hornbostel,
    required this.examples,
  });
}

class RegionItem {
  final String id;
  final LocalizedText name;
  final LocalizedText tradition;
  final LocalizedText summary;

  const RegionItem({
    required this.id,
    required this.name,
    required this.tradition,
    required this.summary,
  });
}

class ScaleInterval {
  final String label;
  final String ratio;
  final double freqHz;

  const ScaleInterval({
    required this.label,
    required this.ratio,
    required this.freqHz,
  });
}

class ScalePreview {
  final String id;
  final LocalizedText name;
  final LocalizedText systemNote;
  final List<ScaleInterval> intervals;

  const ScalePreview({
    required this.id,
    required this.name,
    required this.systemNote,
    required this.intervals,
  });
}

const heroEyebrow = LocalizedText(
  vi: 'Bảo tàng số & Phòng thí nghiệm Âm học',
  en: 'Digital Museum & Acoustic Laboratory',
);

const heroTitle = LocalizedText(
  vi: 'Lắng nghe thanh âm nghìn năm của nhạc cụ dân tộc Việt Nam.',
  en: 'Preserve and explore the living acoustics of Vietnamese traditional instruments.',
);

const heroSubtitle = LocalizedText(
  vi: 'Blindspot kết hợp tư liệu bảo tàng chuẩn xác, mô hình 3D tương tác và phân tích âm học phi-12-TET để lưu giữ di sản âm nhạc truyền thống trên đa nền tảng.',
  en: 'Blindspot unites verified cultural documentation, interactive 3D preservation, and non-12-TET acoustic exploration across Web, mobile, and desktop.',
);

const featuredInstruments = <FeaturedInstrument>[
  FeaturedInstrument(
    id: 'dan-bau',
    catalogCode: 'BS-CHORD-01',
    name: LocalizedText(vi: 'Đàn Bầu', en: 'Đàn Bầu'),
    englishSubtitle: 'Vietnamese Monochord',
    family: LocalizedText(vi: 'Bộ Dây (Gảy)', en: 'Chordophone (Plucked)'),
    region: LocalizedText(
      vi: 'Đồng bằng Bắc Bộ & Toàn quốc',
      en: 'Northern Delta & Nationwide',
    ),
    description: LocalizedText(
      vi: 'Nhạc cụ độc huyền sử dụng bồi âm tự nhiên và cần đàn uốn dẻo để tạo nên những luyến láy nhấn nhá gần với thanh điệu tiếng Việt.',
      en: 'A single-string zither producing natural harmonics shaped by a flexible rod, mirroring the tonal inflections of Vietnamese speech.',
    ),
    acousticHighlight: LocalizedText(
      vi: 'Bồi âm bậc 2–6 · Luyến vi cung (nhấn)',
      en: 'Natural harmonics 2nd–6th · Microtonal pitch bend',
    ),
    motif: InstrumentMotif.danBau,
  ),
  FeaturedInstrument(
    id: 'dan-tranh',
    catalogCode: 'BS-CHORD-02',
    name: LocalizedText(vi: 'Đàn Tranh', en: 'Đàn Tranh'),
    englishSubtitle: '16-String Plucked Zither',
    family: LocalizedText(vi: 'Bộ Dây (Gảy)', en: 'Chordophone (Plucked)'),
    region: LocalizedText(
      vi: 'Cố đô Huế & Nam Bộ',
      en: 'Central Court & Southern Vietnam',
    ),
    description: LocalizedText(
      vi: 'Đàn hộp cộng hưởng dài với các con nhạn di động, giữ vai trò trụ cột trong Nhã nhạc cung đình Huế và Đờn ca tài tử Nam Bộ.',
      en: 'A bridged wooden zither with movable bridges, central to Huế royal court music (Nhã nhạc) and Southern Đờn ca tài tử.',
    ),
    acousticHighlight: LocalizedText(
      vi: 'Ngũ cung linh hoạt · Rung & nhấn tay trái',
      en: 'Movable pentatonic bridges · Left-hand vibrato',
    ),
    motif: InstrumentMotif.danTranh,
  ),
  FeaturedInstrument(
    id: 'cong-chieng',
    catalogCode: 'BS-IDIO-01',
    name: LocalizedText(vi: 'Cồng Chiêng Tây Nguyên', en: 'Cồng Chiêng'),
    englishSubtitle: 'Central Highlands Gong Ensemble',
    family: LocalizedText(vi: 'Bộ Gõ (Tự thân vang)', en: 'Idiophone (Struck Bronze)'),
    region: LocalizedText(vi: 'Tây Nguyên', en: 'Central Highlands'),
    description: LocalizedText(
      vi: 'Dàn nhạc cụ đồng gắn liền với đời sống nghi lễ cộng đồng của các dân tộc Ba Na, Gia Rai, Ê Đê, M’nông; mỗi chiếc chiêng giữ một cao độ riêng.',
      en: 'Cast-bronze gong ensembles central to communal rituals of the Bahnar, Jarai, Ede, and Mnong peoples, where each gong voices a single pitch.',
    ),
    acousticHighlight: LocalizedText(
      vi: 'Hòa âm đa thanh · Chuỗi bồi âm phi tuyến',
      en: 'Interlocking polyphony · Complex bronze overtones',
    ),
    motif: InstrumentMotif.congChieng,
  ),
  FeaturedInstrument(
    id: 'sao-truc',
    catalogCode: 'BS-AERO-01',
    name: LocalizedText(vi: 'Sáo Trúc', en: 'Sáo Trúc'),
    englishSubtitle: 'Bamboo Transverse Flute',
    family: LocalizedText(vi: 'Bộ Hơi (Thổi ngang)', en: 'Aerophone (Transverse Flute)'),
    region: LocalizedText(
      vi: 'Nông thôn Bắc – Trung – Nam',
      en: 'Rural Northern, Central & Southern',
    ),
    description: LocalizedText(
      vi: 'Chế tác từ trúc già tự nhiên với lỗ thổi và hệ thống lỗ bấm truyền thống, nổi bật với âm sắc trong trẻo và kỹ thuật đánh lưỡi, vuốt hơi.',
      en: 'Crafted from seasoned bamboo with traditional finger-hole spacing, prized for its clear timbre, breath ornaments, and pitch slides.',
    ),
    acousticHighlight: LocalizedText(
      vi: 'Điều biến hơi · Âm vực 2,5 quãng tám',
      en: 'Breath inflection · ~2.5-octave expressive range',
    ),
    motif: InstrumentMotif.saoTruc,
  ),
];

const instrumentFamilies = <CategoryItem>[
  CategoryItem(
    id: 'bo-day',
    viName: 'Bộ Dây',
    enName: 'Chordophones',
    hornbostel: '31 / 32',
    examples: LocalizedText(
      vi: 'Đàn Bầu, Đàn Tranh, Đàn Nguyệt, Đàn Nhị',
      en: 'Đàn Bầu, Đàn Tranh, Đàn Nguyệt, Đàn Nhị',
    ),
  ),
  CategoryItem(
    id: 'bo-hoi',
    viName: 'Bộ Hơi',
    enName: 'Aerophones',
    hornbostel: '41 / 42',
    examples: LocalizedText(
      vi: 'Sáo Trúc, Tiêu, Kèn Bầu, Khèn Mông',
      en: 'Sáo Trúc, Tiêu, Kèn Bầu, Khèn Mông',
    ),
  ),
  CategoryItem(
    id: 'bo-go',
    viName: 'Bộ Gõ Tự Thân Vang',
    enName: 'Idiophones',
    hornbostel: '11 / 13',
    examples: LocalizedText(
      vi: 'Cồng Chiêng, Đàn Đá, Đàn T’rưng, Song Loan',
      en: 'Cồng Chiêng, Đàn Đá, Đàn T’rưng, Song Loan',
    ),
  ),
  CategoryItem(
    id: 'bo-mang',
    viName: 'Bộ Màng Rung',
    enName: 'Membranophones',
    hornbostel: '21',
    examples: LocalizedText(
      vi: 'Trống Cơm, Trống Chầu, Trống Paranưng',
      en: 'Trống Cơm, Trống Chầu, Trống Paranưng',
    ),
  ),
];

const culturalRegions = <RegionItem>[
  RegionItem(
    id: 'bac-bo',
    name: LocalizedText(vi: 'Đồng bằng & Trung du Bắc Bộ', en: 'Northern Delta & Midlands'),
    tradition: LocalizedText(vi: 'Chèo, Ca trù, Quan họ, Xẩm', en: 'Chèo, Ca trù, Quan họ, Xẩm'),
    summary: LocalizedText(
      vi: 'Nơi phát triển đậm nét đàn Đáy, đàn Bầu, phách và trống chầu trong không gian diễn xướng dân gian.',
      en: 'Home to Đàn Đáy, Đàn Bầu, bamboo clappers (Phách), and ceremonial drums.',
    ),
  ),
  RegionItem(
    id: 'mien-trung',
    name: LocalizedText(vi: 'Trung Bộ & Cố đô Huế', en: 'Central Vietnam & Huế Court'),
    tradition: LocalizedText(vi: 'Nhã nhạc cung đình, Ca Huế', en: 'Nhã nhạc Royal Court & Ca Huế'),
    summary: LocalizedText(
      vi: 'Hệ thống biên chung, biên khánh, đàn Tỳ bà, đàn Tam và kèn Bầu mang tính quy chuẩn bác học.',
      en: 'Scholarly court ensembles featuring bronze bells, stone chimes, Đàn Tỳ bà, and Kèn Bầu.',
    ),
  ),
  RegionItem(
    id: 'tay-nguyen',
    name: LocalizedText(vi: 'Tây Nguyên & Trường Sơn', en: 'Central Highlands'),
    tradition: LocalizedText(vi: 'Không gian văn hóa Cồng Chiêng', en: 'Gong Culture & Bamboo Percussion'),
    summary: LocalizedText(
      vi: 'Cồng chiêng đồng, đàn T’rưng, K’lông pút và Đàn Đá gắn với lễ hội cộng đồng và tự nhiên.',
      en: 'Bronze gongs, Đàn T’rưng, K’lông pút, and prehistoric lithophones (Đàn Đá).',
    ),
  ),
  RegionItem(
    id: 'nam-bo',
    name: LocalizedText(vi: 'Đồng bằng Sông Cửu Long', en: 'Mekong Delta & Southern'),
    tradition: LocalizedText(vi: 'Đờn ca tài tử & Cải lương', en: 'Đờn ca tài tử & Cải lương'),
    summary: LocalizedText(
      vi: 'Tứ tuyệt tài tử với Đàn Kìm, Đàn Tranh, Đàn Cò, Song Loan và kỹ thuật rung nhấn đặc trưng.',
      en: 'Chamber ensembles led by Đàn Kìm, Đàn Tranh, Đàn Cò, and Song Loan with expressive ornamentation.',
    ),
  ),
];

const musicLabScales = <ScalePreview>[
  ScalePreview(
    id: 'hoi-bac',
    name: LocalizedText(vi: 'Điệu Bắc (Hơi Bắc)', en: 'Bắc Mode (Hơi Bắc)'),
    systemNote: LocalizedText(
      vi: 'Thang âm ngũ cung sáng, trang trọng; cao độ thực tế có độ lệch vi cung tùy vùng và hơi.',
      en: 'Bright pentatonic framework; actual intonation varies regionally beyond strict 12-TET.',
    ),
    intervals: [
      ScaleInterval(label: 'Hò', ratio: '1:1', freqHz: 220),
      ScaleInterval(label: 'Xự', ratio: '9:8', freqHz: 247.5),
      ScaleInterval(label: 'Xang', ratio: '4:3', freqHz: 293.3),
      ScaleInterval(label: 'Xê', ratio: '3:2', freqHz: 330),
      ScaleInterval(label: 'Cống', ratio: '5:3', freqHz: 366.7),
    ],
  ),
  ScalePreview(
    id: 'hoi-nam',
    name: LocalizedText(vi: 'Điệu Nam (Hơi Nam)', en: 'Nam Mode (Hơi Nam)'),
    systemNote: LocalizedText(
      vi: 'Sắc thái trầm lắng, tự sự; nổi bật với quãng 3 non và kỹ thuật rung nhấn (non-12-TET).',
      en: 'Lyrical, introspective mode characterized by neutral thirds and expressive pitch bending.',
    ),
    intervals: [
      ScaleInterval(label: 'Hò', ratio: '1:1', freqHz: 220),
      ScaleInterval(label: 'Xự (non)', ratio: '11:10', freqHz: 242),
      ScaleInterval(label: 'Xang', ratio: '4:3', freqHz: 293.3),
      ScaleInterval(label: 'Xê', ratio: '3:2', freqHz: 330),
      ScaleInterval(label: 'Phan', ratio: '16:9', freqHz: 391.1),
    ],
  ),
  ScalePreview(
    id: 'dan-bau-harmonics',
    name: LocalizedText(vi: 'Chuỗi Bồi Âm Đàn Bầu', en: 'Đàn Bầu Harmonic Series'),
    systemNote: LocalizedText(
      vi: 'Các điểm gảy tự nhiên trên dây buông (1/2, 1/3, 1/4, 1/5, 1/6 chiều dài dây).',
      en: 'Natural nodal points along the open string (1/2, 1/3, 1/4, 1/5, 1/6 string length).',
    ),
    intervals: [
      ScaleInterval(label: 'f₀ (Nền)', ratio: '1:1', freqHz: 146.8),
      ScaleInterval(label: 'f₂ (1/2)', ratio: '2:1', freqHz: 293.7),
      ScaleInterval(label: 'f₃ (1/3)', ratio: '3:1', freqHz: 440.5),
      ScaleInterval(label: 'f₄ (1/4)', ratio: '4:1', freqHz: 587.3),
      ScaleInterval(label: 'f₅ (1/5)', ratio: '5:1', freqHz: 734.2),
    ],
  ),
];
