import type { LocalizedText } from '$lib/i18n/types';

export interface NavItem {
  id: string;
  href: string;
  label: LocalizedText;
}

export interface FeaturedInstrument {
  id: string;
  catalogCode: string;
  name: LocalizedText;
  englishSubtitle: string;
  family: LocalizedText;
  region: LocalizedText;
  description: LocalizedText;
  acousticHighlight: LocalizedText;
  motif: 'dan-bau' | 'dan-tranh' | 'cong-chieng' | 'sao-truc';
}

export interface CategoryItem {
  id: string;
  viName: string;
  enName: string;
  hornbostel: string;
  examples: LocalizedText;
}

export interface RegionItem {
  id: string;
  name: LocalizedText;
  tradition: LocalizedText;
  summary: LocalizedText;
}

export interface ScalePreview {
  id: string;
  name: LocalizedText;
  systemNote: LocalizedText;
  intervals: { label: string; ratio: string; freqHz: number }[];
}

export const NAV_ITEMS: NavItem[] = [
  { id: 'featured', href: '#featured', label: { vi: 'Nhạc cụ tiêu biểu', en: 'Instruments' } },
  { id: 'regions', href: '#regions', label: { vi: 'Vùng & Hệ loại', en: 'Regions & Families' } },
  { id: 'music-lab', href: '#music-lab', label: { vi: 'Phòng Âm nhạc', en: 'Music Lab' } },
  { id: 'ai-recognition', href: '#ai-recognition', label: { vi: 'Nhận diện AI', en: 'AI Recognition' } },
  { id: 'heritage', href: '#heritage', label: { vi: 'Sứ mệnh di sản', en: 'Heritage' } }
];

export const HERO_COPY = {
  eyebrow: {
    vi: 'Bảo tàng số & Phòng thí nghiệm Âm học',
    en: 'Digital Museum & Acoustic Laboratory'
  },
  title: {
    vi: 'Lắng nghe thanh âm nghìn năm của nhạc cụ dân tộc Việt Nam.',
    en: 'Preserve and explore the living acoustics of Vietnamese traditional instruments.'
  },
  subtitle: {
    vi: 'Blindspot kết hợp tư liệu bảo tàng chuẩn xác, mô hình 3D tương tác và phân tích âm học phi-12-TET để lưu giữ di sản âm nhạc truyền thống trên đa nền tảng.',
    en: 'Blindspot unites verified cultural documentation, interactive 3D preservation, and non-12-TET acoustic exploration across Web, mobile, and desktop.'
  },
  primaryCta: {
    vi: 'Khám phá Bảo tàng',
    en: 'Explore the Museum'
  },
  secondaryCta: {
    vi: 'Khám phá Thanh âm',
    en: 'Discover the Sounds'
  },
  placardNote: {
    vi: 'Phiên bản Giới thiệu · Dữ liệu lưu trữ song ngữ Việt – Anh',
    en: 'Preview Edition · Bilingual Vietnamese–English Archive'
  }
};

export const FEATURED_INSTRUMENTS: FeaturedInstrument[] = [
  {
    id: 'dan-bau',
    catalogCode: 'BS-CHORD-01',
    name: { vi: 'Đàn Bầu', en: 'Đàn Bầu' },
    englishSubtitle: 'Vietnamese Monochord',
    family: { vi: 'Bộ Dây (Gảy)', en: 'Chordophone (Plucked)' },
    region: { vi: 'Đồng bằng Bắc Bộ & Toàn quốc', en: 'Northern Delta & Nationwide' },
    description: {
      vi: 'Nhạc cụ độc huyền sử dụng bồi âm tự nhiên và cần đàn uốn dẻo để tạo nên những luyến láy nhấn nhá gần với thanh điệu tiếng Việt.',
      en: 'A single-string zither producing natural harmonics shaped by a flexible rod, mirroring the tonal inflections of Vietnamese speech.'
    },
    acousticHighlight: {
      vi: 'Bồi âm bậc 2–6 · Luyến vi cung (nhấn)',
      en: 'Natural harmonics 2nd–6th · Microtonal pitch bend'
    },
    motif: 'dan-bau'
  },
  {
    id: 'dan-tranh',
    catalogCode: 'BS-CHORD-02',
    name: { vi: 'Đàn Tranh', en: 'Đàn Tranh' },
    englishSubtitle: '16-String Plucked Zither',
    family: { vi: 'Bộ Dây (Gảy)', en: 'Chordophone (Plucked)' },
    region: { vi: 'Cố đô Huế & Nam Bộ', en: 'Central Court & Southern Vietnam' },
    description: {
      vi: 'Đàn hộp cộng hưởng dài với các con nhạn di động, giữ vai trò trụ cột trong Nhã nhạc cung đình Huế và Đờn ca tài tử Nam Bộ.',
      en: 'A bridged wooden zither with movable bridges, central to Huế royal court music (Nhã nhạc) and Southern Đờn ca tài tử.'
    },
    acousticHighlight: {
      vi: 'Ngũ cung linh hoạt · Rung & nhấn tay trái',
      en: 'Movable pentatonic bridges · Left-hand vibrato'
    },
    motif: 'dan-tranh'
  },
  {
    id: 'cong-chieng',
    catalogCode: 'BS-IDIO-01',
    name: { vi: 'Cồng Chiêng Tây Nguyên', en: 'Cồng Chiêng' },
    englishSubtitle: 'Central Highlands Gong Ensemble',
    family: { vi: 'Bộ Gõ (Tự thân vang)', en: 'Idiophone (Struck Bronze)' },
    region: { vi: 'Tây Nguyên', en: 'Central Highlands' },
    description: {
      vi: 'Dàn nhạc cụ đồng gắn liền với đời sống nghi lễ cộng đồng của các dân tộc Ba Na, Gia Rai, Ê Đê, M’nông; mỗi chiếc chiêng giữ một cao độ riêng.',
      en: 'Cast-bronze gong ensembles central to communal rituals of the Bahnar, Jarai, Ede, and Mnong peoples, where each gong voices a single pitch.'
    },
    acousticHighlight: {
      vi: 'Hòa âm đa thanh · Chuỗi bồi âm phi tuyến',
      en: 'Interlocking polyphony · Complex bronze overtones'
    },
    motif: 'cong-chieng'
  },
  {
    id: 'sao-truc',
    catalogCode: 'BS-AERO-01',
    name: { vi: 'Sáo Trúc', en: 'Sáo Trúc' },
    englishSubtitle: 'Bamboo Transverse Flute',
    family: { vi: 'Bộ Hơi (Thổi ngang)', en: 'Aerophone (Transverse Flute)' },
    region: { vi: 'Nông thôn Bắc – Trung – Nam', en: 'Rural Northern, Central & Southern' },
    description: {
      vi: 'Chế tác từ trúc già tự nhiên với lỗ thổi và hệ thống lỗ bấm truyền thống, nổi bật với âm sắc trong trẻo và kỹ thuật đánh lưỡi, vuốt hơi.',
      en: 'Crafted from seasoned bamboo with traditional finger-hole spacing, prized for its clear timbre, breath ornaments, and pitch slides.'
    },
    acousticHighlight: {
      vi: 'Điều biến hơi · Âm vực 2,5 quãng tám',
      en: 'Breath inflection · ~2.5-octave expressive range'
    },
    motif: 'sao-truc'
  }
];

export const INSTRUMENT_FAMILIES: CategoryItem[] = [
  {
    id: 'bo-day',
    viName: 'Bộ Dây',
    enName: 'Chordophones',
    hornbostel: '31 / 32',
    examples: { vi: 'Đàn Bầu, Đàn Tranh, Đàn Nguyệt, Đàn Nhị', en: 'Đàn Bầu, Đàn Tranh, Đàn Nguyệt, Đàn Nhị' }
  },
  {
    id: 'bo-hoi',
    viName: 'Bộ Hơi',
    enName: 'Aerophones',
    hornbostel: '41 / 42',
    examples: { vi: 'Sáo Trúc, Tiêu, Kèn Bầu, Khèn Mông', en: 'Sáo Trúc, Tiêu, Kèn Bầu, Khèn Mông' }
  },
  {
    id: 'bo-go',
    viName: 'Bộ Gõ Tự Thân Vang',
    enName: 'Idiophones',
    hornbostel: '11 / 13',
    examples: { vi: 'Cồng Chiêng, Đàn Đá, Đàn T’rưng, Song Loan', en: 'Cồng Chiêng, Đàn Đá, Đàn T’rưng, Song Loan' }
  },
  {
    id: 'bo-mang',
    viName: 'Bộ Màng Rung',
    enName: 'Membranophones',
    hornbostel: '21',
    examples: { vi: 'Trống Cơm, Trống Chầu, Trống Paranưng', en: 'Trống Cơm, Trống Chầu, Trống Paranưng' }
  }
];

export const CULTURAL_REGIONS: RegionItem[] = [
  {
    id: 'bac-bo',
    name: { vi: 'Đồng bằng & Trung du Bắc Bộ', en: 'Northern Delta & Midlands' },
    tradition: { vi: 'Chèo, Ca trù, Quan họ, Xẩm', en: 'Chèo, Ca trù, Quan họ, Xẩm' },
    summary: {
      vi: 'Nơi phát triển đậm nét đàn Đáy, đàn Bầu, phách và trống chầu trong không gian diễn xướng dân gian.',
      en: 'Home to Đàn Đáy, Đàn Bầu, bamboo clappers (Phách), and ceremonial drums.'
    }
  },
  {
    id: 'mien-trung',
    name: { vi: 'Trung Bộ & Cố đô Huế', en: 'Central Vietnam & Huế Court' },
    tradition: { vi: 'Nhã nhạc cung đình, Ca Huế', en: 'Nhã nhạc Royal Court & Ca Huế' },
    summary: {
      vi: 'Hệ thống biên chung, biên khánh, đàn Tỳ bà, đàn Tam và kèn Bầu mang tính quy chuẩn bác học.',
      en: 'Scholarly court ensembles featuring bronze bells, stone chimes, Đàn Tỳ bà, and Kèn Bầu.'
    }
  },
  {
    id: 'tay-nguyen',
    name: { vi: 'Tây Nguyên & Trường Sơn', en: 'Central Highlands' },
    tradition: { vi: 'Không gian văn hóa Cồng Chiêng', en: 'Gong Culture & Bamboo Percussion' },
    summary: {
      vi: 'Cồng chiêng đồng, đàn T’rưng, K’lông pút và Đàn Đá gắn với lễ hội cộng đồng và tự nhiên.',
      en: 'Bronze gongs, Đàn T’rưng, K’lông pút, and prehistoric lithophones (Đàn Đá).'
    }
  },
  {
    id: 'nam-bo',
    name: { vi: 'Đồng bằng Sông Cửu Long', en: 'Mekong Delta & Southern' },
    tradition: { vi: 'Đờn ca tài tử & Cải lương', en: 'Đờn ca tài tử & Cải lương' },
    summary: {
      vi: 'Tứ tuyệt tài tử với Đàn Kìm, Đàn Tranh, Đàn Cò, Song Loan và kỹ thuật rung nhấn đặc trưng.',
      en: 'Chamber ensembles led by Đàn Kìm, Đàn Tranh, Đàn Cò, and Song Loan with expressive ornamentation.'
    }
  }
];

export const MUSIC_LAB_SCALES: ScalePreview[] = [
  {
    id: 'hoi-bac',
    name: { vi: 'Điệu Bắc (Hơi Bắc)', en: 'Bắc Mode (Hơi Bắc)' },
    systemNote: {
      vi: 'Thang âm ngũ cung sáng, trang trọng; cao độ thực tế có độ lệch vi cung tùy vùng và hơi.',
      en: 'Bright pentatonic framework; actual intonation varies regionally beyond strict 12-TET.'
    },
    intervals: [
      { label: 'Hò', ratio: '1:1', freqHz: 220 },
      { label: 'Xự', ratio: '9:8', freqHz: 247.5 },
      { label: 'Xang', ratio: '4:3', freqHz: 293.3 },
      { label: 'Xê', ratio: '3:2', freqHz: 330 },
      { label: 'Cống', ratio: '5:3', freqHz: 366.7 }
    ]
  },
  {
    id: 'hoi-nam',
    name: { vi: 'Điệu Nam (Hơi Nam)', en: 'Nam Mode (Hơi Nam)' },
    systemNote: {
      vi: 'Sắc thái trầm lắng, tự sự; nổi bật với quãng 3 non và kỹ thuật rung nhấn (non-12-TET).',
      en: 'Lyrical, introspective mode characterized by neutral thirds and expressive pitch bending.'
    },
    intervals: [
      { label: 'Hò', ratio: '1:1', freqHz: 220 },
      { label: 'Xự (non)', ratio: '11:10', freqHz: 242 },
      { label: 'Xang', ratio: '4:3', freqHz: 293.3 },
      { label: 'Xê', ratio: '3:2', freqHz: 330 },
      { label: 'Phan', ratio: '16:9', freqHz: 391.1 }
    ]
  },
  {
    id: 'dan-bau-harmonics',
    name: { vi: 'Chuỗi Bồi Âm Đàn Bầu', en: 'Đàn Bầu Harmonic Series' },
    systemNote: {
      vi: 'Các điểm gảy tự nhiên trên dây buông (1/2, 1/3, 1/4, 1/5, 1/6 chiều dài dây).',
      en: 'Natural nodal points along the open string (1/2, 1/3, 1/4, 1/5, 1/6 string length).'
    },
    intervals: [
      { label: 'f₀ (Nền)', ratio: '1:1', freqHz: 146.8 },
      { label: 'f₂ (1/2)', ratio: '2:1', freqHz: 293.7 },
      { label: 'f₃ (1/3)', ratio: '3:1', freqHz: 440.5 },
      { label: 'f₄ (1/4)', ratio: '4:1', freqHz: 587.3 },
      { label: 'f₅ (1/5)', ratio: '5:1', freqHz: 734.2 }
    ]
  }
];
