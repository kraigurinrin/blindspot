import type { LocalizedText } from '$lib/i18n/types';
import type { RegionId } from './ethnic54';

export type SynthInstrumentKey =
  | 'dan-bau'
  | 'dan-tranh'
  | 'dan-tinh'
  | 'khen-mong'
  | 'cong-chieng'
  | 'dan-trung';

export interface InstrumentAssetSlot {
  instrumentId: SynthInstrumentKey;
  /** Drop-in paths for teammate's pushed assets under apps/web/static/assets/instruments/<id>/ */
  audioLayers: {
    oneShotUrl: string;
    techniqueUrl: string;
    soloUrl: string;
  };
  model3dUrl: string;
  photos360Dir: string;
  hotspots: {
    id: string;
    x: number;
    y: number;
    label: LocalizedText;
    detail: LocalizedText;
    freqHz: number;
  }[];
}

export interface Model3dEntry {
  id: string;
  label: string;
  audioKey: SynthInstrumentKey;
}

export const MODELS_3D_CATALOG: Model3dEntry[] = [
  { id: 'dan-bau', label: 'Đàn bầu', audioKey: 'dan-bau' },
  { id: 'dan-tranh', label: 'Đàn tranh', audioKey: 'dan-tranh' },
  { id: 'dan-tinh', label: 'Đàn tính', audioKey: 'dan-tinh' },
  { id: 'khen-mong', label: 'Khèn Mông', audioKey: 'khen-mong' },
  { id: 'cong-chieng', label: 'Cồng chiêng', audioKey: 'cong-chieng' },
  { id: 'dan-trung', label: "Đàn T'rưng", audioKey: 'dan-trung' },
  { id: 'sao-truc', label: 'Sáo trúc', audioKey: 'khen-mong' },
  { id: 'dan-da', label: 'Đàn đá', audioKey: 'cong-chieng' },
  { id: 'dan-nhi', label: 'Đàn nhị', audioKey: 'dan-bau' },
  { id: 'dan-ty-ba', label: 'Đàn tỳ bà', audioKey: 'dan-tranh' },
  { id: 'dan-klong-put', label: "Đàn K'lông pút", audioKey: 'dan-trung' },
  { id: 'dan-chapi', label: 'Đàn Chapi', audioKey: 'dan-tinh' },
  { id: 'dan-bro', label: 'Đàn Bró', audioKey: 'dan-tinh' },
  { id: 'dan-ro-niet', label: 'Đàn Rô-niết', audioKey: 'dan-trung' },
  { id: 'dan-ta-lu', label: 'Đàn Ta-lư', audioKey: 'dan-tinh' },
  { id: 'dan-goong-cla', label: 'Đàn Goong Cla', audioKey: 'dan-tinh' },
  { id: 'dan-ho-to', label: 'Đàn Hó Tơ', audioKey: 'dan-tinh' },
  { id: 'chieng-tha', label: 'Chiêng Tha (Brâu)', audioKey: 'cong-chieng' },
  { id: 'khen-be', label: 'Khèn bè', audioKey: 'khen-mong' },
  { id: 'ding-nam', label: 'Đing năm', audioKey: 'khen-mong' },
  { id: 'ding-tut', label: 'Đing-tút', audioKey: 'khen-mong' },
  { id: 'ken-la', label: 'Kèn lá', audioKey: 'khen-mong' },
  { id: 'ken-pi-le', label: 'Kèn Pí lè', audioKey: 'khen-mong' },
  { id: 'sao-cuc-ke', label: 'Sáo Cúc kẹ', audioKey: 'khen-mong' },
  { id: 'tang-bu', label: 'Tăng-bu', audioKey: 'dan-trung' },
  { id: 'duong-tho', label: 'Đuống Thổ', audioKey: 'cong-chieng' },
  { id: 'trong-dong-lo-lo', label: 'Trống đồng Lô Lô', audioKey: 'cong-chieng' },
  { id: 'trong-ghi-nang', label: 'Trống Ghi-năng', audioKey: 'cong-chieng' },
  { id: 'trong-tang-sanh', label: 'Trống tang sành', audioKey: 'cong-chieng' },
  { id: 'trong-thanh-la', label: 'Trống & Thanh la', audioKey: 'cong-chieng' },
  { id: 'tu-va', label: 'Tù và', audioKey: 'khen-mong' }
];

export const INSTRUMENT_ASSET_SLOTS: Record<SynthInstrumentKey, InstrumentAssetSlot> = {
  'dan-bau': {
    instrumentId: 'dan-bau',
    audioLayers: {
      oneShotUrl: '/assets/instruments/dan-bau/one-shot.wav',
      techniqueUrl: '/assets/instruments/dan-bau/technique.wav',
      soloUrl: '/assets/instruments/dan-bau/solo.mp3'
    },
    model3dUrl: '/assets/instruments/dan-bau/model.glb',
    photos360Dir: '/assets/instruments/dan-bau/360/',
    hotspots: [
      { id: 'bau-can', x: 24, y: 28, label: { vi: 'Cần đàn (Vòi đàn)', en: 'Flexible Bending Rod' }, detail: { vi: 'Làm từ sừng trâu hoặc tre già uốn cong; tay trái đẩy/kéo để luyến vi cung (nhấn, rung).', en: 'Buffalo horn or hardened bamboo rod pushed/pulled with the left hand for microtonal pitch bends.' }, freqHz: 440 },
      { id: 'bau-gourd', x: 28, y: 48, label: { vi: 'Bầu cộng hưởng', en: 'Dried Gourd Resonator' }, detail: { vi: 'Vỏ quả bầu khô gắn quanh gốc cần đàn giúp khuếch đại dải bồi âm tự nhiên mềm mại.', en: 'Dried gourd shell mounted at the rod base shaping the warm overtone resonance.' }, freqHz: 293.7 },
      { id: 'bau-string', x: 58, y: 54, label: { vi: 'Dây đàn duy nhất', en: 'Single Steel String' }, detail: { vi: 'Bật bằng que gảy ở các nút chia 1/2, 1/3, 1/4, 1/5, 1/6 để phát bồi âm tinh khiết.', en: 'Plucked at harmonic nodes (1/2, 1/3, 1/4, 1/5, 1/6) to isolate pure harmonics.' }, freqHz: 587.3 },
      { id: 'bau-box', x: 74, y: 74, label: { vi: 'Thân hộp cộng hưởng', en: 'Wooden Soundbox' }, detail: { vi: 'Thùng gỗ hình chữ nhật mặt ngô đồng tạo độ ngân dài và âm trầm nền.', en: 'Rectangular paulownia-topped soundbox providing sustain and acoustic projection.' }, freqHz: 220 }
    ]
  },
  'dan-tranh': {
    instrumentId: 'dan-tranh',
    audioLayers: {
      oneShotUrl: '/assets/instruments/dan-tranh/one-shot.wav',
      techniqueUrl: '/assets/instruments/dan-tranh/technique.wav',
      soloUrl: '/assets/instruments/dan-tranh/solo.mp3'
    },
    model3dUrl: '/assets/instruments/dan-tranh/model.glb',
    photos360Dir: '/assets/instruments/dan-tranh/360/',
    hotspots: [
      { id: 'tranh-nhan', x: 52, y: 44, label: { vi: 'Con nhạn di động', en: 'Movable Bridges (Con nhạn)' }, detail: { vi: 'Gỗ hoặc xương chữ V giúp điều chỉnh linh hoạt thang âm Ngũ cung Hơi Bắc, Hơi Nam, Oán.', en: 'Movable wooden/bone bridges tuning the strings to regional pentatonic modes.' }, freqHz: 392 },
      { id: 'tranh-right', x: 74, y: 52, label: { vi: 'Vùng gảy tay phải', en: 'Right-Hand Plucking Zone' }, detail: { vi: 'Gảy bằng 3 móng đồi mồi/inox tạo âm thanh trong sáng, thánh thót, á (glissando).', en: 'Plucked with three picks for bright, rippling melodies and sweeping glissandos.' }, freqHz: 523.3 },
      { id: 'tranh-left', x: 30, y: 56, label: { vi: 'Vùng nhấn rung tay trái', en: 'Left-Hand Vibrato Zone' }, detail: { vi: 'Ấn dây phía trái con nhạn để tạo các quãng trung tính và luyến láy sâu lắng.', en: 'Pressed left of the bridges to produce expressive vibrato and neutral intervals.' }, freqHz: 330 }
    ]
  },
  'dan-tinh': {
    instrumentId: 'dan-tinh',
    audioLayers: {
      oneShotUrl: '/assets/instruments/dan-tinh/one-shot.wav',
      techniqueUrl: '/assets/instruments/dan-tinh/technique.wav',
      soloUrl: '/assets/instruments/dan-tinh/solo.mp3'
    },
    model3dUrl: '/assets/instruments/dan-tinh/model.glb',
    photos360Dir: '/assets/instruments/dan-tinh/360/',
    hotspots: [
      { id: 'tinh-gourd', x: 26, y: 56, label: { vi: 'Bầu vỏ quả bầu khô', en: 'Dried Bottle-Gourd Body' }, detail: { vi: 'Nửa quả bầu già phơi khô trổ hoa văn thoát âm sau lưng, mặt gỗ vông mỏng.', en: 'Half mature dried bottle gourd with carved back vents and thin gỗ vông soundboard.' }, freqHz: 196 },
      { id: 'tinh-neck', x: 64, y: 50, label: { vi: 'Cần đàn gỗ dâu / khảo', en: 'Long Mulberry/Khảo Neck' }, detail: { vi: 'Cần mảnh không phím dài khoảng 70–80 cm cho phép vuốt cao độ tự do.', en: 'Slender fretless neck enabling smooth slides across Hát Then melodies.' }, freqHz: 293.7 },
      { id: 'tinh-pegs', x: 86, y: 42, label: { vi: 'Trục lên dây (2–3 dây)', en: 'Tuning Pegs (2–3 Strings)' }, detail: { vi: 'Mắc 2 dây (Tày Đông Bắc) hoặc 3 dây (Thái Tây Bắc) bằng tơ se hoặc cước.', en: 'Strung with 2 (Tay/Nung) or 3 (Thai) silk or nylon strings.' }, freqHz: 330 }
    ]
  },
  'khen-mong': {
    instrumentId: 'khen-mong',
    audioLayers: {
      oneShotUrl: '/assets/instruments/khen-mong/one-shot.wav',
      techniqueUrl: '/assets/instruments/khen-mong/technique.wav',
      soloUrl: '/assets/instruments/khen-mong/solo.mp3'
    },
    model3dUrl: '/assets/instruments/khen-mong/model.glb',
    photos360Dir: '/assets/instruments/khen-mong/360/',
    hotspots: [
      { id: 'khen-windchest', x: 32, y: 60, label: { vi: 'Bầu khèn gỗ pơ mu', en: 'Pơ Mu Wood Windchest' }, detail: { vi: 'Khoét rỗng dẫn luồng hơi thổi và hít đều qua cả 6 ống trúc.', en: 'Hollowed pine/pơ mu windchest channeling both exhaled and inhaled airflow.' }, freqHz: 261.6 },
      { id: 'khen-pipes', x: 58, y: 36, label: { vi: '6 ống trúc đa âm', en: 'Six Polyphonic Bamboo Pipes' }, detail: { vi: '6 ống dài ngắn khác nhau tạo hòa âm đa thanh hùng tráng khi vừa thổi vừa múa.', en: 'Six graduated bamboo pipes voicing simultaneous chords and melodies.' }, freqHz: 392 },
      { id: 'khen-reeds', x: 48, y: 58, label: { vi: 'Lưỡi gà đồng tự do', en: 'Brass Free Reeds' }, detail: { vi: 'Gắn bên trong mỗi ống cho phép phát âm liên tục cả chiều thổi lẫn chiều hít.', en: 'Internal brass free reeds vibrating on both inhale and exhale.' }, freqHz: 329.6 }
    ]
  },
  'cong-chieng': {
    instrumentId: 'cong-chieng',
    audioLayers: {
      oneShotUrl: '/assets/instruments/cong-chieng/one-shot.wav',
      techniqueUrl: '/assets/instruments/cong-chieng/technique.wav',
      soloUrl: '/assets/instruments/cong-chieng/solo.mp3'
    },
    model3dUrl: '/assets/instruments/cong-chieng/model.glb',
    photos360Dir: '/assets/instruments/cong-chieng/360/',
    hotspots: [
      { id: 'gong-boss', x: 36, y: 50, label: { vi: 'Núm cồng (Cồng có núm)', en: 'Raised Central Boss (Cồng)' }, detail: { vi: 'Gõ bằng dùi bọc vải vào núm nổi cho âm trầm sâu, uy nghiêm ngân xa.', en: 'Struck with a padded mallet for deep, commanding fundamental resonance.' }, freqHz: 146.8 },
      { id: 'gong-flat', x: 66, y: 54, label: { vi: 'Mặt chiêng bằng', en: 'Flat Gong Face (Chiêng)' }, detail: { vi: 'Đánh bằng nắm tay trần và bịt mặt sau để ngắt/nhả bồi âm phi tuyến.', en: 'Struck with bare fist while the back hand damps or releases bronze overtones.' }, freqHz: 220 },
      { id: 'gong-rim', x: 36, y: 24, label: { vi: 'Thành chiêng đồng hợp kim', en: 'Cast Bronze Rim' }, detail: { vi: 'Hợp kim đồng thau chỉnh âm thủ công theo cảm thụ riêng của từng buôn làng.', en: 'Hand-tuned bronze alloy voiced uniquely to each village ensemble.' }, freqHz: 293.7 }
    ]
  },
  'dan-trung': {
    instrumentId: 'dan-trung',
    audioLayers: {
      oneShotUrl: '/assets/instruments/dan-trung/one-shot.wav',
      techniqueUrl: '/assets/instruments/dan-trung/technique.wav',
      soloUrl: '/assets/instruments/dan-trung/solo.mp3'
    },
    model3dUrl: '/assets/instruments/dan-trung/model.glb',
    photos360Dir: '/assets/instruments/dan-trung/360/',
    hotspots: [
      { id: 'trung-low', x: 26, y: 48, label: { vi: 'Ống nứa trầm (dài & lớn)', en: 'Long Low-Pitch Tubes' }, detail: { vi: 'Ống tre già phơi khô giữ mấu kín một đầu cho âm trầm ấm tựa suối sâu.', en: 'Longer, wider sun-dried bamboo tubes producing warm low fundamentals.' }, freqHz: 261.6 },
      { id: 'trung-bevel', x: 54, y: 36, label: { vi: 'Miệng vát chéo định âm', en: 'Angled Resonator Cut' }, detail: { vi: 'Góc vát quyết định cao độ và độ giòn trong đặc trưng của từng ống tre.', en: 'Diagonal mouth cut shaping exact pitch and bright percussive attack.' }, freqHz: 440 },
      { id: 'trung-high', x: 80, y: 52, label: { vi: 'Ống cao & dùi gỗ gõ', en: 'High Tubes & Mallets' }, detail: { vi: 'Gõ nhịp nhàng bằng hai dùi gỗ tạo hiệu ứng lảnh lót như thác đổ rừng tre.', en: 'Struck rapidly with two wooden mallets for sparkling waterfall cascades.' }, freqHz: 659.3 }
    ]
  }
};

export interface SoundscapeTrack {
  id: string;
  kind: 'heritage-art' | 'living-soundscape';
  title: LocalizedText;
  regionId: RegionId;
  durationSec: number;
  bpm: number;
  keySig: string;
  synthInstrument: SynthInstrumentKey;
  summary: LocalizedText;
  archaicGlossary?: { term: string; meaning: LocalizedText }[];
  traditionalAssetUrl: string;
  modernRemixAssetUrl: string;
}

export const SOUNDSCAPE_TRACKS: SoundscapeTrack[] = [
  {
    id: 'nha-nhac-hue',
    kind: 'heritage-art',
    title: { vi: 'Nhã nhạc cung đình Huế — Lưu Thủy · Kim Tiền', en: 'Huế Royal Court Music (Nhã nhạc)' },
    regionId: 'bac-trung-bo',
    durationSec: 45,
    bpm: 88,
    keySig: 'D Hơi Bắc',
    synthInstrument: 'dan-tranh',
    summary: {
      vi: 'Trích đoạn Tiểu nhạc cung đình với Đàn tranh, Đàn tỳ bà, Sáo trúc và Phách tiền trang trọng.',
      en: 'Chamber royal court excerpt featuring Đàn tranh, Đàn tỳ bà, bamboo flute, and coin clappers.'
    },
    archaicGlossary: [
      { term: 'Nhã nhạc', meaning: { vi: 'Âm nhạc tao nhã, chuẩn mực dùng trong đại lễ triều đình nhà Nguyễn.', en: 'Refined, formal ceremonial music of the Nguyễn royal court.' } },
      { term: 'Hơi Bắc', meaning: { vi: 'Hệ thống điệu thức ngũ cung mang sắc thái trang nghiêm, tươi sáng.', en: 'Bright, dignified pentatonic modal coloration.' } }
    ],
    traditionalAssetUrl: '/assets/soundscapes/nha-nhac-original.mp3',
    modernRemixAssetUrl: '/assets/soundscapes/nha-nhac-original.mp3'
  },
  {
    id: 'quan-ho-ca-tru',
    kind: 'heritage-art',
    title: { vi: 'Quan họ Kinh Bắc & Ca trù — Phách · Đàn đáy', en: 'Kinh Bắc Quan họ & Ca trù' },
    regionId: 'dong-bang-bac-bo',
    durationSec: 42,
    bpm: 76,
    keySig: 'A Điệu Cổ',
    synthInstrument: 'dan-bau',
    summary: {
      vi: 'Giai điệu vang rền nền nảy của Quan họ và nhịp phách trúc khoan thai kết hợp Đàn bầu, Đàn đáy.',
      en: 'Resonant Quan họ antiphonal phrasing paired with Ca trù bamboo clappers and Đàn bầu.'
    },
    archaicGlossary: [
      { term: 'Vang · Rền · Nền · Nảy', meaning: { vi: 'Bốn chuẩn mực thanh nhạc cổ truyền của liền anh, liền chị Quan họ.', en: 'Four classical vocal aesthetics: resonant, ringing, grounded, and sparkling.' } },
      { term: 'Chầu văn / Cầm chầu', meaning: { vi: 'Nghệ thuật đánh trống chầu chấm câu, khen thưởng đào nương trong Ca trù.', en: 'The ceremonial drum commentary praising the singer in Ca trù.' } }
    ],
    traditionalAssetUrl: '/assets/soundscapes/quan-ho-original.mp3',
    modernRemixAssetUrl: '/assets/soundscapes/quan-ho-original.mp3'
  },
  {
    id: 'hat-then-tinh-tau',
    kind: 'heritage-art',
    title: { vi: 'Hát Then Tày – Nùng & Chùm xóc nhạc', en: 'Tay–Nung Hát Then & Tính tẩu' },
    regionId: 'dong-bac',
    durationSec: 48,
    bpm: 94,
    keySig: 'G Ngũ cung',
    synthInstrument: 'dan-tinh',
    summary: {
      vi: 'Tiếng đàn tính tẩu trầm ấm hòa cùng chùm xóc nhạc dẫn lối nghi lễ cầu an, cầu mùa.',
      en: 'Warm gourd-lute plucks and ceremonial rattle bells guiding sacred Then journeys.'
    },
    archaicGlossary: [
      { term: 'Then', meaning: { vi: 'Nghĩa gốc là "Trời" (Thiên) — nghệ thuật diễn xướng kết nối con người với thần linh.', en: 'Derived from "Heaven" — sacred storytelling linking community and ancestors.' } },
      { term: 'Lồng Tồng', meaning: { vi: 'Lễ hội xuống đồng đầu xuân cầu mưa thuận gió hòa của người Tày – Nùng.', en: 'Spring field-going festival praying for abundant harvests.' } }
    ],
    traditionalAssetUrl: '/assets/soundscapes/hat-then-original.mp3',
    modernRemixAssetUrl: '/assets/soundscapes/hat-then-original.mp3'
  },
  {
    id: 'don-ca-tai-tu',
    kind: 'heritage-art',
    title: { vi: 'Đờn ca tài tử & Cải lương Nam Bộ — Dạ Cổ Hoài Lang', en: 'Southern Đờn ca tài tử & Cải lương' },
    regionId: 'dong-bang-scl',
    durationSec: 50,
    bpm: 68,
    keySig: 'C Hơi Oán',
    synthInstrument: 'dan-tranh',
    summary: {
      vi: 'Tứ tuyệt Kìm – Tranh – Cò – Song loan với chữ đàn nhấn rung đặc trưng miền sông nước.',
      en: 'Chamber quartet featuring Đàn tranh and Song loan with deeply ornamented Hơi Oán phrasing.'
    },
    archaicGlossary: [
      { term: 'Rao đàn', meaning: { vi: 'Đoạn dạo đầu tự do không nhịp để định hơi điệu và cảm xúc bản nhạc.', en: 'Free-meter improvised prelude establishing mode and emotional color.' } },
      { term: 'Song loan', meaning: { vi: 'Mõ gỗ nhỏ gõ bằng chân giữ nhịp phách chuẩn cho cả ban tài tử.', en: 'Small foot-struck wooden clapper anchoring rhythmic cadences.' } }
    ],
    traditionalAssetUrl: '/assets/soundscapes/tai-tu-original.mp3',
    modernRemixAssetUrl: '/assets/soundscapes/tai-tu-original.mp3'
  },
  {
    id: 'cong-chieng-le-hoi',
    kind: 'living-soundscape',
    title: { vi: 'Âm thanh Bản địa — Cồng chiêng lễ hội & Chày giã gạo', en: 'Living Soundscape — Festival Gongs & Rice Pounding' },
    regionId: 'tay-nguyen',
    durationSec: 40,
    bpm: 102,
    keySig: 'D Pentatonic',
    synthInstrument: 'cong-chieng',
    summary: {
      vi: 'Không gian lễ mừng lúa mới Tây Nguyên: nhịp chiêng đồng ngân vang hòa tiếng chày giã gạo đêm lửa trại.',
      en: 'Central Highlands new-rice festival: interlocking bronze gongs layered with rhythmic wooden pestles.'
    },
    traditionalAssetUrl: '/assets/soundscapes/cong-chieng-original.mp3',
    modernRemixAssetUrl: '/assets/soundscapes/cong-chieng-original.mp3'
  },
  {
    id: 'khen-goi-ban-rao-dem',
    kind: 'living-soundscape',
    title: { vi: 'Âm thanh Đời sống — Khèn gọi bạn Tây Bắc & Làng nghề', en: 'Living Soundscape — Highland Khèn & Craft Village' },
    regionId: 'tay-bac',
    durationSec: 36,
    bpm: 96,
    keySig: 'C Minor Pentatonic',
    synthInstrument: 'khen-mong',
    summary: {
      vi: 'Tiếng khèn Mông phiên chợ sớm vùng cao, hòa nhịp khung cửi dệt thổ cẩm và tiếng rao đêm phố cổ.',
      en: 'Early-morning H’Mông courtship khèn interwoven with handloom rhythms and urban night vendor calls.'
    },
    traditionalAssetUrl: '/assets/soundscapes/khen-life-original.mp3',
    modernRemixAssetUrl: '/assets/soundscapes/khen-life-original.mp3'
  }
];

export interface MicroStory {
  id: string;
  tag: LocalizedText;
  duration: string;
  title: LocalizedText;
  hook: LocalizedText;
  takeaway: LocalizedText;
  relatedInstrument: SynthInstrumentKey;
}

export const MICRO_STORIES: MicroStory[] = [
  {
    id: 'story-dan-bau-1-string',
    tag: { vi: 'Góc nhìn trẻ · 60s', en: 'Youth Micro-Content · 60s' },
    duration: '60s',
    title: {
      vi: 'Tại sao Đàn bầu chỉ có 1 dây nhưng diễn tả được đủ mọi cung bậc cảm xúc?',
      en: 'How can a 1-string Đàn bầu express every nuance of human emotion?'
    },
    hook: {
      vi: 'Thay vì bấm phím như guitar, nghệ nhân chạm nhẹ vào các điểm chia toán học (1/2, 1/3, 1/4, 1/5, 1/6) để đánh thức chuỗi bồi âm thuần khiết, rồi uốn cần đàn mềm bằng tay trái.',
      en: 'Instead of fretting, players touch harmonic nodes (1/2 to 1/6) to isolate pure overtones, then bend string tension continuously with the left-hand rod.'
    },
    takeaway: {
      vi: 'Độ lệch cao độ mượt không bậc giúp Đàn bầu mô phỏng trọn vẹn 6 thanh điệu tiếng Việt — điều nhạc cụ 12 bán cung phương Tây khó làm được.',
      en: 'Continuous pitch bending mirrors all six Vietnamese lexical tones—something rigid 12-TET fretted instruments cannot naturally reproduce.'
    },
    relatedInstrument: 'dan-bau'
  },
  {
    id: 'story-trung-taboo',
    tag: { vi: 'Giải mã Văn hóa · 75s', en: 'Cultural Decode · 75s' },
    duration: '75s',
    title: {
      vi: 'Vì sao xưa kia Đàn T’rưng chỉ được đánh ngoài nương rẫy chứ không mang vào làng?',
      en: 'Why was Đàn T’rưng historically played only in upland fields, never inside villages?'
    },
    hook: {
      vi: 'Khởi nguyên của Đàn T’rưng là những ống nứa treo chòi rẫy đuổi chim thú. Người Gia-rai và Ba-na tin rằng âm thanh của nó thuộc về không gian rừng rẫy và linh hồn mùa màng.',
      en: 'Born from bamboo tubes hung in field huts to ward off birds, Gia-rai and Ba-na tradition reserved its resonance for forest fields and harvest spirits.'
    },
    takeaway: {
      vi: 'Khi bước lên sân khấu hiện đại với khung nhiều hàng ống, T’rưng vẫn giữ nguyên "chất suối reo" của đại ngàn Tây Nguyên.',
      en: 'Even on modern multi-row concert frames, T’rưng preserves the sparkling brook-and-waterfall acoustics of the Central Highlands.'
    },
    relatedInstrument: 'dan-trung'
  },
  {
    id: 'story-gong-soul',
    tag: { vi: 'Âm học · 90s', en: 'Acoustics · 90s' },
    duration: '90s',
    title: {
      vi: 'Mỗi nghệ nhân chỉ cầm 1 chiếc chiêng — bí mật của hòa âm đa thanh Tây Nguyên',
      en: 'One player, one gong — the secret behind Central Highlands interlocking polyphony'
    },
    hook: {
      vi: 'Không có nhạc trưởng hay tổng phổ giấy: 6 đến 12 nghệ nhân tự nghe nhau, mỗi người gõ đúng một cao độ xen kẽ để tạo thành dòng giai điệu liên hoàn.',
      en: 'With no paper score, 6–12 players interlock single-pitch strikes by ear, weaving a continuous polyphonic melody.'
    },
    takeaway: {
      vi: 'Chiêng càng cổ, hợp kim đồng càng ổn định cấu trúc tinh thể nên âm ngân càng trầm sâu — đó là lý do cộng đồng tin có "thần chiêng" ngự trị.',
      en: 'Older bronze gongs settle into richer overtone spectra, inspiring the animist belief that an ancestral spirit dwells inside each gong.'
    },
    relatedInstrument: 'cong-chieng'
  }
];

export interface ArtisanPortrait {
  id: string;
  name: string;
  craft: LocalizedText;
  location: string;
  quote: LocalizedText;
  story: LocalizedText;
}

export const ARTISAN_PORTRAITS: ArtisanPortrait[] = [
  {
    id: 'artisan-tranh-bau',
    name: 'Làng nghề Đào Xá (Ứng Hòa)',
    craft: { vi: 'Chế tác Đàn bầu · Đàn tranh · Đàn nguyệt', en: 'Luthier Heritage — Đàn bầu & Đàn tranh' },
    location: 'Hà Nội · Hơn 200 năm giữ nghề',
    quote: {
      vi: '"Mặt gỗ ngô đồng phải phơi đủ nắng gió, gõ nghe tiếng trong như chuông đất mới dám đóng thùng đàn."',
      en: '"Paulownia soundboards must season naturally until a fingertip knock rings clear before a single box is assembled."'
    },
    story: {
      vi: 'Từ khâu chọn gỗ ngô đồng, uốn cần sừng trâu đến tiện con nhạn, mỗi cây đàn đòi hỏi đôi tai thẩm âm của người thợ để giữ đúng độ nhạy bồi âm truyền thống.',
      en: 'From seasoning paulownia to shaping buffalo-horn rods and movable bridges, luthiers tune every soundbox by ear to preserve authentic harmonic response.'
    }
  },
  {
    id: 'artisan-khen-mong',
    name: 'Nghệ nhân Chế tác Khèn Tây Bắc',
    craft: { vi: 'Chế tác Khèn Mông 6 ống & Lưỡi gà đồng', en: 'H’Mông 6-Pipe Khèn & Brass Reed Crafting' },
    location: 'Hà Giang · Lào Cai · Yên Bái',
    quote: {
      vi: '"Lưỡi gà đồng mỏng hơn sợi tóc mà phải kêu tròn tiếng cả lúc thổi ra lẫn lúc hít vào."',
      en: '"Each hand-hammered brass reed must speak cleanly on both exhale and inhale."'
    },
    story: {
      vi: 'Thợ làm khèn chọn gỗ pơ mu thơm không nứt nẻ, khoan xuyên 6 ống trúc già theo tỷ lệ truyền miệng và rèn tay từng lá đồng tạo hợp âm chuẩn bản làng.',
      en: 'Makers hollow aromatic pơ mu windchests, bore six seasoned bamboo pipes by traditional proportion, and hand-file brass reeds for village tuning.'
    }
  },
  {
    id: 'artisan-chinh-chieng',
    name: 'Nghệ nhân Chỉnh chiêng Tây Nguyên',
    craft: { vi: 'Chỉnh âm Cồng chiêng đồng thủ công', en: 'Master Bronze Gong Tuning' },
    location: 'Gia Lai · Kon Tum · Đắk Lắk',
    quote: {
      vi: '"Chỉnh chiêng là dạy lại giọng nói cho đồng — chỉ cần lệch một búa là mất hồn cả dàn."',
      en: '"Tuning a gong means teaching bronze its voice again—one misplaced hammer strike shifts the entire ensemble."'
    },
    story: {
      vi: 'Không dùng máy đo điện tử, nghệ nhân gõ búa gỗ và búa sắt hàng trăm nhịp tinh tế lên mặt chiêng để đưa từng chiếc hòa vào thang âm cổ truyền của buôn làng.',
      en: 'Relying solely on trained ears and rhythmic hammer taps, gong tuners align each bronze plate into their community’s ancestral scale.'
    }
  }
];

export interface CreatorSamplePack {
  id: string;
  title: LocalizedText;
  instrumentKey: SynthInstrumentKey;
  bpm: number;
  musicalKey: string;
  stemsCount: number;
  format: string;
  license: string;
  tags: string[];
  assetZipUrl: string;
  previewNotes: number[];
}

export const CREATOR_PACKS: CreatorSamplePack[] = [
  {
    id: 'pack-dan-bau-lofi',
    title: { vi: 'Đàn bầu — Harmonics & Lo-fi Melodies Vol.1', en: 'Đàn bầu — Harmonics & Lo-fi Melodies Vol.1' },
    instrumentKey: 'dan-bau',
    bpm: 84,
    musicalKey: 'D Minor Pentatonic',
    stemsCount: 24,
    format: '24-bit / 48kHz WAV',
    license: 'CC BY 4.0 Open Creator',
    tags: ['One-shots', 'Pitch-bend Loops', 'Lo-fi', 'Film Score'],
    assetZipUrl: '/assets/creator-packs/dan-bau-vol1.zip',
    previewNotes: [293.66, 349.23, 440, 523.25, 440, 392]
  },
  {
    id: 'pack-dan-tranh-cinematic',
    title: { vi: 'Đàn tranh — Plucks, Glissando & Hip-hop Chops', en: 'Đàn tranh — Plucks, Glissando & Hip-hop Chops' },
    instrumentKey: 'dan-tranh',
    bpm: 96,
    musicalKey: 'A Hơi Bắc',
    stemsCount: 32,
    format: '24-bit / 48kHz WAV',
    license: 'CC BY 4.0 Open Creator',
    tags: ['Glissando', 'Arp Loops', 'Hip-hop', 'Game OST'],
    assetZipUrl: '/assets/creator-packs/dan-tranh-vol1.zip',
    previewNotes: [440, 493.88, 587.33, 659.25, 739.99, 880]
  },
  {
    id: 'pack-cong-chieng-epic',
    title: { vi: 'Cồng chiêng & T’rưng — Highlands Percussion Pack', en: 'Gongs & Đàn T’rưng — Highlands Percussion Pack' },
    instrumentKey: 'cong-chieng',
    bpm: 118,
    musicalKey: 'E Dorian / Tribal',
    stemsCount: 28,
    format: '24-bit / 48kHz WAV',
    license: 'CC BY 4.0 Open Creator',
    tags: ['Gong Hits', 'Bamboo Polyrhythm', 'EDM', 'Trailer'],
    assetZipUrl: '/assets/creator-packs/highlands-percussion-vol1.zip',
    previewNotes: [164.81, 220, 246.94, 329.63, 246.94, 164.81]
  },
  {
    id: 'pack-khen-tinh-folk',
    title: { vi: 'Khèn Mông & Đàn tính — Mountain Grooves', en: 'Khèn Mông & Đàn tính — Mountain Grooves' },
    instrumentKey: 'khen-mong',
    bpm: 108,
    musicalKey: 'G Pentatonic',
    stemsCount: 20,
    format: '24-bit / 48kHz WAV',
    license: 'CC BY 4.0 Open Creator',
    tags: ['Free-Reed Chords', 'Gourd Lute', 'TikTok/Shorts', 'Indie'],
    assetZipUrl: '/assets/creator-packs/mountain-grooves-vol1.zip',
    previewNotes: [196, 220, 293.66, 329.63, 392, 293.66]
  }
];

export interface PassportBadge {
  id: string;
  regionId?: RegionId;
  title: LocalizedText;
  requirement: LocalizedText;
  requiredCount: number;
  iconCode: string;
}

export const PASSPORT_BADGES: PassportBadge[] = [
  {
    id: 'badge-tay-nguyen',
    regionId: 'tay-nguyen',
    title: { vi: 'Người giữ lửa Tây Nguyên', en: 'Central Highlands Flamekeeper' },
    requirement: { vi: 'Khám phá vùng Tây Nguyên & thử Cồng chiêng / T’rưng', en: 'Explore Central Highlands & try Gongs / Đàn T’rưng' },
    requiredCount: 1,
    iconCode: 'TN-01'
  },
  {
    id: 'badge-kinh-bac',
    regionId: 'dong-bang-bac-bo',
    title: { vi: 'Lữ khách Kinh Bắc', en: 'Kinh Bắc Wayfarer' },
    requirement: { vi: 'Khám phá Đồng bằng Bắc Bộ & lắng nghe Đàn bầu', en: 'Explore Red River Delta & listen to Đàn bầu' },
    requiredCount: 1,
    iconCode: 'KB-02'
  },
  {
    id: 'badge-tay-bac',
    regionId: 'tay-bac',
    title: { vi: 'Hồn núi Tây Bắc', en: 'Northwest Mountain Spirit' },
    requirement: { vi: 'Khám phá Tây Bắc & tìm hiểu Khèn Mông / Khèn bè', en: 'Explore Northwest & discover Khèn Mông / Khèn bè' },
    requiredCount: 1,
    iconCode: 'TB-03'
  },
  {
    id: 'badge-dong-bac',
    regionId: 'dong-bac',
    title: { vi: 'Nhịp đàn Hát Then', en: 'Hát Then Keeper' },
    requirement: { vi: 'Khám phá Đông Bắc & Đàn tính Tày – Nùng', en: 'Explore Northeast & Tay–Nung Đàn tính' },
    requiredCount: 1,
    iconCode: 'DB-04'
  },
  {
    id: 'badge-phuong-nam',
    regionId: 'dong-bang-scl',
    title: { vi: 'Tài tử Phương Nam', en: 'Southern Chamber Virtuoso' },
    requirement: { vi: 'Khám phá Nam Bộ & Đàn tranh / Đờn ca tài tử', en: 'Explore Mekong Delta & Đàn tranh / Đờn ca tài tử' },
    requiredCount: 1,
    iconCode: 'PN-05'
  },
  {
    id: 'badge-54-ambassador',
    title: { vi: 'Đại sứ Di sản 54 Dân tộc', en: '54 Ethnicities Ambassador' },
    requirement: { vi: 'Mở khóa từ 4 vùng miền hoặc hoàn thành Quiz Âm thanh', en: 'Unlock 4+ regions or complete the Audio Quiz' },
    requiredCount: 4,
    iconCode: 'VN-54'
  }
];

export interface MicroLesson {
  id: string;
  duration: string;
  level: LocalizedText;
  title: LocalizedText;
  summary: LocalizedText;
  steps: LocalizedText[];
  demoInstrument: SynthInstrumentKey;
}

export const MICRO_LESSONS: MicroLesson[] = [
  {
    id: 'lesson-ngu-cung',
    duration: '3 phút',
    level: { vi: 'Nhập môn Cảm thụ', en: 'Beginner Listening' },
    title: { vi: 'Nghe hiểu Ngũ cung Việt Nam trong 3 phút', en: 'Understand Vietnamese Pentatonic Modes in 3 Minutes' },
    summary: {
      vi: 'Phân biệt nhanh Hơi Bắc (sáng, trang trọng) và Hơi Nam (sâu lắng, quãng 3 non) bằng tai thường.',
      en: 'Tell apart bright Hơi Bắc and introspective Hơi Nam neutral thirds by ear.'
    },
    steps: [
      { vi: 'Bước 1: Nghe 5 bậc cơ bản Hò – Xự – Xang – Xê – Cống (không cố ép vào piano 12 cung).', en: 'Step 1: Listen to the 5 anchor pitches Hò–Xự–Xang–Xê–Cống beyond rigid 12-TET.' },
      { vi: 'Bước 2: Để ý chữ "Xự" và "Cống" — chỉ cần nhấn mềm nửa cung là màu cảm xúc chuyển ngay từ vui sang da diết.', en: 'Step 2: Notice how subtle microtonal bending shifts the mood from bright to deeply lyrical.' },
      { vi: 'Bước 3: Chuyển lên Phòng thử Đàn tranh bên trên và nhấn thử phím A → S → D → F → G.', en: 'Step 3: Try keys A → S → D → F → G on the Virtual Đàn tranh above.' }
    ],
    demoInstrument: 'dan-tranh'
  },
  {
    id: 'lesson-dan-bau-harmonics',
    duration: '4 phút',
    level: { vi: 'Kỹ thuật Nhập môn', en: 'Intro Technique' },
    title: { vi: 'Nguyên lý Bồi âm & Nhấn cần Đàn bầu', en: 'Đàn bầu Harmonics & Rod-Bending Basics' },
    summary: {
      vi: 'Cách nghệ nhân tạo ra cả 3 quãng tám từ một sợi dây duy nhất và mẹo giữ tiếng đàn không bị nghẹt.',
      en: 'How players unlock three octaves from one steel string without damping the chime.'
    },
    steps: [
      { vi: 'Bước 1: Cạnh bàn tay phải chạm hờ đúng điểm nút (1/2, 1/3, 1/4 dây) rồi nhấc ngay sau khi que gảy chạm dây.', en: 'Step 1: Lightly touch harmonic nodes (1/2, 1/3, 1/4) and lift immediately after plucking.' },
      { vi: 'Bước 2: Đẩy cần đàn về phía trước để nâng cao độ, kéo ngược về thân để hạ trầm.', en: 'Step 2: Push the flexible rod outward to raise pitch, pull inward to dip lower.' },
      { vi: 'Bước 3: Thực hành kéo thanh uốn cần trong Phòng thử Đàn bầu ảo để cảm nhận độ luyến.', en: 'Step 3: Experiment with the pitch-bend slider in the Virtual Đàn bầu studio.' }
    ],
    demoInstrument: 'dan-bau'
  },
  {
    id: 'lesson-gong-rhythm',
    duration: '5 phút',
    level: { vi: 'Tiết tấu Cộng đồng', en: 'Ensemble Rhythm' },
    title: { vi: 'Cảm nhịp hòa âm Cồng chiêng & Đàn T’rưng Tây Nguyên', en: 'Interlocking Rhythm in Highlands Gongs & T’rưng' },
    summary: {
      vi: 'Cách nhiều người đan nhịp xen kẽ (hocket) để tạo nên bức tường âm thanh sống động của đại ngàn.',
      en: 'How hocket interlocking creates the living polyphonic wall of sound in Highlands ensembles.'
    },
    steps: [
      { vi: 'Bước 1: Chiêng mẹ (cồng trầm) giữ nhịp nền đều đặn ở phách 1 và 3.', en: 'Step 1: Bass bossed gongs anchor beats 1 and 3 steadily.' },
      { vi: 'Bước 2: Các chiêng con xen vào phách nghịch (2, 4 và nửa phách) tạo hiệu ứng xoáy âm.', en: 'Step 2: Smaller flat gongs interlock on off-beats to weave melodic motion.' },
      { vi: 'Bước 3: Mở Bàn phối nhạc nhanh bên trên, bật track Cồng chiêng + Đàn T’rưng và thử biến tấu.', en: 'Step 3: Open the Mini Beatmaker above, toggle Gongs + T’rưng, and jam your own loop.' }
    ],
    demoInstrument: 'cong-chieng'
  }
];
