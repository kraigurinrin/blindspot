// Complete 54 Ethnic Groups of Vietnam (Many-to-Many with Traditional Instruments)
// Source: danh_s_ch_54_d_n_t_c_v_nh_c_c_ti_u_bi_u_vi_t_nam.md

export type RegionId =
  | 'tay-bac'
  | 'dong-bac'
  | 'dong-bang-bac-bo'
  | 'bac-trung-bo'
  | 'nam-trung-bo'
  | 'tay-nguyen'
  | 'dong-nam-bo'
  | 'dong-bang-scl';

export type FamilyId = 'bo-day' | 'bo-hoi' | 'bo-go' | 'bo-mang';
export type MaterialId = 'tre-nua' | 'go' | 'dong' | 'da';
export type MoodId = 'hao-hung' | 'tram-lang' | 'vui-tuoi' | 'ma-mi';
export type UsageContextId = 'nghi-le' | 'le-hoi' | 'sinh-hoat';

export interface EthnicGroupEntry {
  index: number;
  id: string;
  name: string;
  primaryInstrument: string;
  nativeNote: string;
  accompanying: string[];
  regionId: RegionId;
  family: FamilyId;
  material: MaterialId;
  mood: MoodId;
  context: UsageContextId;
  linkedInstrumentId?: 'dan-bau' | 'dan-tranh' | 'dan-tinh' | 'khen-mong' | 'cong-chieng' | 'dan-trung';
}

export interface EthnicInstrumentRelation {
  ethnicId: string;
  instrumentName: string;
  isPrimary: boolean;
  culturalNote: string;
}

export const ETHNOMUSICOLOGY_NOTE = {
  vi: 'Việt Nam không chia cứng 54 nhạc cụ theo tỷ lệ 1–1 cho 54 dân tộc. Cơ sở dữ liệu Blindspot thiết kế theo quan hệ Nhiều–Nhiều (Many-to-Many): nhiều dân tộc cùng ngữ hệ hoặc không gian văn hóa dùng chung Đàn tính, Cồng chiêng hay Khèn bè với bản sắc diễn tấu riêng.',
  en: 'Vietnam does not map 54 exclusive instruments 1-to-1 across 54 ethnic groups. Blindspot models EthnicGroup ↔ Instrument as Many-to-Many: neighboring communities share Đàn tính, Gongs, or Khèn bè while cultivating distinct local names and styles.'
};

export const REGION_META: Record<
  RegionId,
  { vi: string; en: string; provinces: string; soundscape: string; synthKey: 'dan-bau' | 'dan-tranh' | 'dan-tinh' | 'khen-mong' | 'cong-chieng' | 'dan-trung'; mapX: number; mapY: number }
> = {
  'tay-bac': {
    vi: 'Tây Bắc',
    en: 'Northwest Highlands',
    provinces: 'Lào Cai, Yên Bái, Điện Biên, Hòa Bình, Lai Châu, Sơn La',
    soundscape: 'Tiếng khèn Mông gọi bạn, múa xòe khèn bè, tăng-bu lễ hội',
    synthKey: 'khen-mong',
    mapX: 112,
    mapY: 74
  },
  'dong-bac': {
    vi: 'Đông Bắc',
    en: 'Northeast Mountains',
    provinces: 'Hà Giang, Cao Bằng, Bắc Kạn, Lạng Sơn, Tuyên Quang, Thái Nguyên, Quảng Ninh',
    soundscape: 'Tiếng đàn tính Hát Then, trống đồng Lô Lô, kèn Pí lè lễ Cấp sắc',
    synthKey: 'dan-tinh',
    mapX: 204,
    mapY: 64
  },
  'dong-bang-bac-bo': {
    vi: 'Đồng bằng Bắc Bộ',
    en: 'Red River Delta',
    provinces: 'Hà Nội, Bắc Ninh, Nam Định, Thái Bình, Ninh Bình, Hải Phòng',
    soundscape: 'Độc huyền đàn bầu, trống chầu Ca trù, Quan họ Kinh Bắc & tiếng rao đêm',
    synthKey: 'dan-bau',
    mapX: 184,
    mapY: 112
  },
  'bac-trung-bo': {
    vi: 'Bắc Trung Bộ',
    en: 'North Central & Huế',
    provinces: 'Thanh Hóa, Nghệ An, Hà Tĩnh, Quảng Bình, Quảng Trị, Thừa Thiên Huế',
    soundscape: 'Nhã nhạc cung đình Huế, Ca Huế sông Hương, chạm đuống & đàn Ta-lư',
    synthKey: 'dan-tranh',
    mapX: 196,
    mapY: 184
  },
  'nam-trung-bo': {
    vi: 'Duyên hải Nam Trung Bộ',
    en: 'South Central Coast',
    provinces: 'Đà Nẵng, Quảng Nam, Quảng Ngãi, Bình Định, Khánh Hòa, Ninh Thuận, Bình Thuận',
    soundscape: 'Bộ ba Ghi-năng · Paranưng · Saranai lễ hội Katê, đàn Chapi & đấu chiêng Co',
    synthKey: 'cong-chieng',
    mapX: 256,
    mapY: 268
  },
  'tay-nguyen': {
    vi: 'Tây Nguyên',
    en: 'Central Highlands',
    provinces: 'Kon Tum, Gia Lai, Đắk Lắk, Đắk Nông, Lâm Đồng',
    soundscape: 'Cồng chiêng đại ngàn, đàn T’rưng thác đổ, K’lông pút & đàn đá tiền sử',
    synthKey: 'dan-trung',
    mapX: 214,
    mapY: 288
  },
  'dong-nam-bo': {
    vi: 'Đông Nam Bộ',
    en: 'Southeast',
    provinces: 'TP. Hồ Chí Minh, Đồng Nai, Bình Dương, Bình Phước, Tây Ninh, Bà Rịa – Vũng Tàu',
    soundscape: 'Chiêng 6 Xtiêng, đàn tre Goong Cla Chơ-ro & nhạc lễ Tỳ bà – Nhị hồ',
    synthKey: 'dan-tranh',
    mapX: 198,
    mapY: 362
  },
  'dong-bang-scl': {
    vi: 'Đồng bằng Sông Cửu Long',
    en: 'Mekong Delta',
    provinces: 'Cần Thơ, Bạc Liêu, Tiền Giang, Vĩnh Long, Sóc Trăng, Trà Vinh, An Giang',
    soundscape: 'Đờn ca tài tử tứ tuyệt, dàn Ngũ âm Pinpeat chùa Khơ-me & ghe xuồng chợ nổi',
    synthKey: 'dan-tranh',
    mapX: 146,
    mapY: 408
  }
};

export const FAMILY_LABELS: Record<FamilyId, { vi: string; en: string }> = {
  'bo-day': { vi: 'Bộ Dây', en: 'Chordophones' },
  'bo-hoi': { vi: 'Bộ Hơi', en: 'Aerophones' },
  'bo-go': { vi: 'Bộ Gõ Tự Thân Vang', en: 'Idiophones' },
  'bo-mang': { vi: 'Bộ Màng Rung', en: 'Membranophones' }
};

export const MATERIAL_LABELS: Record<MaterialId, { vi: string; en: string }> = {
  'tre-nua': { vi: 'Tre nứa', en: 'Bamboo / Nứa' },
  go: { vi: 'Gỗ & Bầu khô', en: 'Wood & Gourd' },
  dong: { vi: 'Đồng hợp kim', en: 'Cast Bronze' },
  da: { vi: 'Đá & Đất nung', en: 'Stone & Terracotta' }
};

export const MOOD_LABELS: Record<MoodId, { vi: string; en: string }> = {
  'hao-hung': { vi: 'Hào hùng', en: 'Majestic / Heroic' },
  'tram-lang': { vi: 'Trầm lắng', en: 'Contemplative' },
  'vui-tuoi': { vi: 'Vui tươi', en: 'Festive / Joyful' },
  'ma-mi': { vi: 'Ma mị / Tâm linh', en: 'Mystical / Ritual' }
};

export const CONTEXT_LABELS: Record<UsageContextId, { vi: string; en: string }> = {
  'nghi-le': { vi: 'Nghi lễ tâm linh', en: 'Sacred Ritual' },
  'le-hoi': { vi: 'Lễ hội cộng đồng', en: 'Community Festival' },
  'sinh-hoat': { vi: 'Sinh hoạt & Giao duyên', en: 'Daily Life & Courtship' }
};

export const ETHNIC_54_LIST: EthnicGroupEntry[] = [
  { index: 1, id: 'kinh', name: 'Kinh (Việt)', primaryInstrument: 'Đàn bầu (Độc huyền cầm)', nativeNote: 'Kho nhạc cụ rất phong phú: đàn tranh, đàn nguyệt, đàn đáy, sáo trúc, trống đồng.', accompanying: ['Đàn tranh', 'Đàn nguyệt', 'Đàn đáy', 'Sáo trúc', 'Trống đồng'], regionId: 'dong-bang-bac-bo', family: 'bo-day', material: 'go', mood: 'tram-lang', context: 'sinh-hoat', linkedInstrumentId: 'dan-bau' },
  { index: 2, id: 'tay', name: 'Tày', primaryInstrument: 'Đàn tính (Tính tẩu)', nativeNote: 'Gắn liền với diễn xướng Hát Then, dùng chung với chùm xóc nhạc.', accompanying: ['Chùm xóc nhạc', 'Sáo'], regionId: 'dong-bac', family: 'bo-day', material: 'go', mood: 'tram-lang', context: 'nghi-le', linkedInstrumentId: 'dan-tinh' },
  { index: 3, id: 'thai', name: 'Thái', primaryInstrument: 'Khèn bè', nativeNote: 'Nổi tiếng cùng sáo Pí pặp, đàn Tính tẩu và trống, chiêng múa xòe.', accompanying: ['Sáo Pí pặp', 'Đàn Tính tẩu', 'Trống chiêng'], regionId: 'tay-bac', family: 'bo-hoi', material: 'tre-nua', mood: 'vui-tuoi', context: 'le-hoi', linkedInstrumentId: 'dan-tinh' },
  { index: 4, id: 'muong', name: 'Mường', primaryInstrument: 'Cồng chiêng Mường', nativeNote: 'Bộ 12 chiếc (4 chiêng Tlé, 4 chiêng Bồng, 4 chiêng Dàm), cùng trống đồng.', accompanying: ['Trống đồng', 'Sáo ôi'], regionId: 'tay-bac', family: 'bo-go', material: 'dong', mood: 'hao-hung', context: 'le-hoi', linkedInstrumentId: 'cong-chieng' },
  { index: 5, id: 'hoa', name: 'Hoa', primaryInstrument: 'Đàn tỳ bà / Đàn nhị hồ', nativeNote: 'Phổ biến trong nhạc lễ và nhạc tuồng, cùng trống đại, chũm chọe múa lân.', accompanying: ['Trống đại', 'Chũm chọe'], regionId: 'dong-nam-bo', family: 'bo-day', material: 'go', mood: 'vui-tuoi', context: 'le-hoi', linkedInstrumentId: 'dan-tranh' },
  { index: 6, id: 'kho-me', name: 'Khơ-me', primaryInstrument: 'Đàn thuyền Rô-niết (Roneat)', nativeNote: 'Thuộc dàn nhạc Ngũ âm (Pinpeat) đặc trưng trong lễ hội chùa Khơ-me.', accompanying: ['Dàn Ngũ âm Pinpeat', 'Trống Skor'], regionId: 'dong-bang-scl', family: 'bo-go', material: 'go', mood: 'vui-tuoi', context: 'nghi-le', linkedInstrumentId: 'dan-trung' },
  { index: 7, id: 'nung', name: 'Nùng', primaryInstrument: 'Đàn tính (Tính tẩu)', nativeNote: 'Dùng chung với người Tày trong Hát Then, cùng sáo và nhị.', accompanying: ['Sáo', 'Đàn nhị'], regionId: 'dong-bac', family: 'bo-day', material: 'go', mood: 'tram-lang', context: 'nghi-le', linkedInstrumentId: 'dan-tinh' },
  { index: 8, id: 'mong', name: "Mông (H'Mông)", primaryInstrument: 'Khèn Mông (Khềnh)', nativeNote: 'Vừa thổi vừa múa; ngoài ra có đàn môi (Giàng) và sáo Mông rất đặc trưng.', accompanying: ['Đàn môi (Giàng)', 'Sáo Mông'], regionId: 'tay-bac', family: 'bo-hoi', material: 'tre-nua', mood: 'hao-hung', context: 'le-hoi', linkedInstrumentId: 'khen-mong' },
  { index: 9, id: 'dao', name: 'Dao', primaryInstrument: 'Kèn Pí lè', nativeNote: 'Nhạc cụ chủ đạo trong lễ cưới và lễ Cấp sắc, đi kèm trống, thanh la, chuông lắc.', accompanying: ['Trống', 'Thanh la', 'Chuông lắc'], regionId: 'dong-bac', family: 'bo-hoi', material: 'go', mood: 'ma-mi', context: 'nghi-le', linkedInstrumentId: 'khen-mong' },
  { index: 10, id: 'gia-rai', name: 'Gia-rai', primaryInstrument: "Đàn T'rưng", nativeNote: "Nổi tiếng cùng đàn K'lông pút, đàn Goong và dàn cồng chiêng Gia-rai.", accompanying: ["Đàn K'lông pút", 'Đàn Goong', 'Cồng chiêng'], regionId: 'tay-nguyen', family: 'bo-go', material: 'tre-nua', mood: 'vui-tuoi', context: 'sinh-hoat', linkedInstrumentId: 'dan-trung' },
  { index: 11, id: 'e-de', name: 'Ê-đê', primaryInstrument: 'Đing năm (Kèn bầu 6 ống)', nativeNote: "Gắn với sử thi và lễ hội, cùng chiêng Knah, trống H'gơr, đàn Goong.", accompanying: ['Chiêng Knah', "Trống H'gơr", 'Đàn Goong'], regionId: 'tay-nguyen', family: 'bo-hoi', material: 'tre-nua', mood: 'tram-lang', context: 'le-hoi', linkedInstrumentId: 'cong-chieng' },
  { index: 12, id: 'ba-na', name: 'Ba-na', primaryInstrument: "Đàn K'lông pút", nativeNote: "Nhạc cụ vỗ tay đẩy hơi qua ống nứa, cùng đàn T'rưng và cồng chiêng.", accompanying: ["Đàn T'rưng", 'Cồng chiêng'], regionId: 'tay-nguyen', family: 'bo-hoi', material: 'tre-nua', mood: 'vui-tuoi', context: 'sinh-hoat', linkedInstrumentId: 'dan-trung' },
  { index: 13, id: 'san-chay', name: 'Sán Chay', primaryInstrument: 'Trống tang sành (Trống đất)', nativeNote: 'Đi kèm khèn ống tre, thanh la trong điệu múa cầu mùa Tắc xình.', accompanying: ['Khèn ống tre', 'Thanh la'], regionId: 'dong-bac', family: 'bo-mang', material: 'da', mood: 'vui-tuoi', context: 'le-hoi' },
  { index: 14, id: 'cham', name: 'Chăm', primaryInstrument: 'Trống Ghi-năng (Ginăng)', nativeNote: 'Hợp tấu bộ ba bất di bất dịch cùng trống Paranưng và kèn Saranai; có thêm đàn Kanhi.', accompanying: ['Trống Paranưng', 'Kèn Saranai', 'Đàn Kanhi'], regionId: 'nam-trung-bo', family: 'bo-mang', material: 'go', mood: 'hao-hung', context: 'nghi-le' },
  { index: 15, id: 'xo-dang', name: 'Xơ-đăng', primaryInstrument: "Đàn K'lông pút / Cồng chiêng", nativeNote: 'Dùng chung không gian nhạc cụ tre nứa và cồng chiêng Bắc Tây Nguyên.', accompanying: ['Cồng chiêng', "Đàn T'rưng"], regionId: 'tay-nguyen', family: 'bo-go', material: 'tre-nua', mood: 'hao-hung', context: 'le-hoi', linkedInstrumentId: 'cong-chieng' },
  { index: 16, id: 'san-diu', name: 'Sán Dìu', primaryInstrument: 'Tù và (Sừng trâu)', nativeNote: 'Dùng trong nghi lễ cùng trống, thanh la; mạnh nhất về hát dân ca Soọng cô.', accompanying: ['Trống', 'Thanh la'], regionId: 'dong-bac', family: 'bo-hoi', material: 'go', mood: 'ma-mi', context: 'nghi-le' },
  { index: 17, id: 'hre', name: 'Hrê', primaryInstrument: 'Đàn Vơ-roát', nativeNote: 'Đàn dây đặc trưng, cùng sáo Ta-lía, đàn Rơ-đong và bộ chiêng 3 chiếc.', accompanying: ['Sáo Ta-lía', 'Đàn Rơ-đong', 'Chiêng 3 chiếc'], regionId: 'nam-trung-bo', family: 'bo-day', material: 'tre-nua', mood: 'tram-lang', context: 'sinh-hoat' },
  { index: 18, id: 'co-ho', name: 'Cơ-ho', primaryInstrument: "Kèn M'buốt (Kèn bầu 6 ống)", nativeNote: 'Nhạc cụ hơi tiêu biểu cùng bộ chiêng 6 chiếc.', accompanying: ['Bộ chiêng 6 chiếc'], regionId: 'tay-nguyen', family: 'bo-hoi', material: 'tre-nua', mood: 'tram-lang', context: 'le-hoi', linkedInstrumentId: 'cong-chieng' },
  { index: 19, id: 'ra-glai', name: 'Ra-glai', primaryInstrument: 'Đàn Chapi', nativeNote: 'Đàn ống tre độc đáo, cùng bộ chiêng bằng Mã la và đàn đá.', accompanying: ['Chiêng Mã la', 'Đàn đá'], regionId: 'nam-trung-bo', family: 'bo-day', material: 'tre-nua', mood: 'tram-lang', context: 'sinh-hoat' },
  { index: 20, id: 'mnong', name: 'Mnông', primaryInstrument: 'Đàn đá', nativeNote: "Gắn với các bộ đàn đá cổ phát hiện tại Đắk Nông, cùng cồng chiêng và kèn M'buốt.", accompanying: ['Cồng chiêng', "Kèn M'buốt"], regionId: 'tay-nguyen', family: 'bo-go', material: 'da', mood: 'ma-mi', context: 'nghi-le', linkedInstrumentId: 'cong-chieng' },
  { index: 21, id: 'tho', name: 'Thổ', primaryInstrument: 'Đuống (Chạm đuống)', nativeNote: 'Dùng chày gõ vào cối gỗ tạo tiết tấu tập thể, cùng cồng chiêng và trống.', accompanying: ['Cồng chiêng', 'Trống'], regionId: 'bac-trung-bo', family: 'bo-go', material: 'go', mood: 'vui-tuoi', context: 'le-hoi' },
  { index: 22, id: 'xtieng', name: 'Xtiêng', primaryInstrument: 'Bộ chiêng 6 chiếc (Cồng chiêng)', nativeNote: "Dùng trong lễ hội đâm trâu, mừng lúa mới, cùng kèn bầu M'buốt.", accompanying: ["Kèn bầu M'buốt"], regionId: 'dong-nam-bo', family: 'bo-go', material: 'dong', mood: 'hao-hung', context: 'le-hoi', linkedInstrumentId: 'cong-chieng' },
  { index: 23, id: 'kho-mu', name: 'Khơ-mú', primaryInstrument: 'Tăng-bu', nativeNote: 'Ống nứa gõ nhịp giữ phách, đi kèm khèn bè, sáo tót và đàn môi.', accompanying: ['Khèn bè', 'Sáo tót', 'Đàn môi'], regionId: 'tay-bac', family: 'bo-go', material: 'tre-nua', mood: 'vui-tuoi', context: 'le-hoi' },
  { index: 24, id: 'bru-van-kieu', name: 'Bru - Vân Kiều', primaryInstrument: 'Đàn Ta-lư', nativeNote: 'Đàn 2 dây gảy, cùng đàn A-chưng, khèn Khơ-lui và sáo Sui.', accompanying: ['Đàn A-chưng', 'Khèn Khơ-lui', 'Sáo Sui'], regionId: 'bac-trung-bo', family: 'bo-day', material: 'go', mood: 'tram-lang', context: 'sinh-hoat' },
  { index: 25, id: 'giay', name: 'Giáy', primaryInstrument: 'Sáo ngang / Sáo lưỡi', nativeNote: 'Thường buộc dây vải đỏ cầu may, cùng sáo lá và kèn Pí lè.', accompanying: ['Sáo lá', 'Kèn Pí lè'], regionId: 'tay-bac', family: 'bo-hoi', material: 'tre-nua', mood: 'vui-tuoi', context: 'sinh-hoat' },
  { index: 26, id: 'co-tu', name: 'Cơ-tu', primaryInstrument: 'Đàn Bró', nativeNote: "Đàn ống nứa có bầu cộng hưởng, cùng chiêng, sáo A'luốt, đàn môi Abel.", accompanying: ['Chiêng', "Sáo A'luốt", 'Đàn môi Abel'], regionId: 'nam-trung-bo', family: 'bo-day', material: 'tre-nua', mood: 'tram-lang', context: 'sinh-hoat' },
  { index: 27, id: 'gie-trieng', name: 'Gié - Triêng', primaryInstrument: 'Đing-tút', nativeNote: 'Bộ ống nứa thổi theo dàn nhiều người, cùng cồng chiêng.', accompanying: ['Cồng chiêng'], regionId: 'tay-nguyen', family: 'bo-hoi', material: 'tre-nua', mood: 'vui-tuoi', context: 'le-hoi', linkedInstrumentId: 'cong-chieng' },
  { index: 28, id: 'ma', name: 'Mạ', primaryInstrument: 'Cồng chiêng Mạ (Bộ 6 chiếc)', nativeNote: "Dùng trong nghi lễ nông nghiệp, cùng kèn bầu M'buốt.", accompanying: ["Kèn bầu M'buốt"], regionId: 'tay-nguyen', family: 'bo-go', material: 'dong', mood: 'hao-hung', context: 'nghi-le', linkedInstrumentId: 'cong-chieng' },
  { index: 29, id: 'co', name: 'Co', primaryInstrument: 'Chiêng Co', nativeNote: 'Nổi tiếng với nghệ thuật "đấu chiêng", cùng đàn Bro và trống.', accompanying: ['Đàn Bro', 'Trống'], regionId: 'nam-trung-bo', family: 'bo-go', material: 'dong', mood: 'hao-hung', context: 'le-hoi', linkedInstrumentId: 'cong-chieng' },
  { index: 30, id: 'ta-oi', name: 'Tà-ôi', primaryInstrument: 'Khèn Khơ-lui', nativeNote: 'Cùng đàn môi A-bel, cồng chiêng và trống.', accompanying: ['Đàn môi A-bel', 'Cồng chiêng', 'Trống'], regionId: 'bac-trung-bo', family: 'bo-hoi', material: 'tre-nua', mood: 'tram-lang', context: 'le-hoi' },
  { index: 31, id: 'cho-ro', name: 'Chơ-ro', primaryInstrument: 'Đàn tre Goong Cla', nativeNote: 'Đàn ống tre tự tạo dây từ vỏ tre, cùng bộ chiêng 7 chiếc.', accompanying: ['Bộ chiêng 7 chiếc'], regionId: 'dong-nam-bo', family: 'bo-day', material: 'tre-nua', mood: 'tram-lang', context: 'sinh-hoat' },
  { index: 32, id: 'khang', name: 'Kháng', primaryInstrument: 'Tăng-bu / Cồng chiêng', nativeNote: 'Dùng trong lễ Tạ ơn (Pang Phoóng), giao thoa với người Thái và Khơ-mú.', accompanying: ['Cồng chiêng', 'Khèn bè'], regionId: 'tay-bac', family: 'bo-go', material: 'tre-nua', mood: 'vui-tuoi', context: 'nghi-le' },
  { index: 33, id: 'xinh-mun', name: 'Xinh-mun', primaryInstrument: 'Khèn bè / Tăng-bu', nativeNote: 'Giao thoa sâu sắc với kho nhạc cụ của người Thái và Khơ-mú tại Tây Bắc.', accompanying: ['Tăng-bu', 'Sáo'], regionId: 'tay-bac', family: 'bo-hoi', material: 'tre-nua', mood: 'vui-tuoi', context: 'le-hoi' },
  { index: 34, id: 'ha-nhi', name: 'Hà Nhì', primaryInstrument: 'Đàn Hó Tơ (Đàn tròn)', nativeNote: 'Đàn dây gảy đệm cho dân ca và múa Tết, cùng nhị và sáo dọc.', accompanying: ['Đàn nhị', 'Sáo dọc'], regionId: 'tay-bac', family: 'bo-day', material: 'go', mood: 'vui-tuoi', context: 'le-hoi' },
  { index: 35, id: 'chu-ru', name: 'Chu-ru', primaryInstrument: 'Kèn bầu Rơ-kel', nativeNote: 'Kèn 6 ống nứa cắm vào quả bầu khô, cùng trống và chiêng.', accompanying: ['Trống', 'Chiêng'], regionId: 'tay-nguyen', family: 'bo-hoi', material: 'tre-nua', mood: 'tram-lang', context: 'le-hoi' },
  { index: 36, id: 'lao', name: 'Lào', primaryInstrument: 'Khèn Lào', nativeNote: 'Khèn bè 14–16 ống đặc trưng, cùng trống và chũm chọe.', accompanying: ['Trống', 'Chũm chọe'], regionId: 'tay-bac', family: 'bo-hoi', material: 'tre-nua', mood: 'vui-tuoi', context: 'le-hoi' },
  { index: 37, id: 'la-chi', name: 'La Chí', primaryInstrument: 'Trống & Thanh la nghi lễ', nativeNote: 'Chủ yếu dùng trong lễ hội Khu Cù Tê, cùng đàn môi; mạnh về dân ca.', accompanying: ['Đàn môi'], regionId: 'dong-bac', family: 'bo-mang', material: 'dong', mood: 'ma-mi', context: 'nghi-le' },
  { index: 38, id: 'la-ha', name: 'La Ha', primaryInstrument: 'Trống & Chiêng (Lễ Pang A)', nativeNote: 'Phục vụ tín ngưỡng tâm linh, kết hợp sáo và khèn bè (giao thoa với người Thái).', accompanying: ['Sáo', 'Khèn bè'], regionId: 'tay-bac', family: 'bo-mang', material: 'dong', mood: 'ma-mi', context: 'nghi-le' },
  { index: 39, id: 'phu-la', name: 'Phù Lá', primaryInstrument: 'Sáo Cúc kẹ (Sáo mũi)', nativeNote: 'Thổi bằng hơi mũi rất độc đáo của nhóm Phù Lá (Xa Phó).', accompanying: ['Đàn môi', 'Trống'], regionId: 'tay-bac', family: 'bo-hoi', material: 'tre-nua', mood: 'ma-mi', context: 'sinh-hoat' },
  { index: 40, id: 'la-hu', name: 'La Hủ', primaryInstrument: 'Đàn tre / Khèn bầu', nativeNote: 'Dùng cùng sáo trúc trong sinh hoạt cộng đồng và giao duyên.', accompanying: ['Sáo trúc'], regionId: 'tay-bac', family: 'bo-day', material: 'tre-nua', mood: 'tram-lang', context: 'sinh-hoat' },
  { index: 41, id: 'lu', name: 'Lự', primaryInstrument: 'Sáo Pí / Đàn tính', nativeNote: 'Thuộc nhóm ngôn ngữ Tày – Thái, cùng trống và chiêng trong lễ hội.', accompanying: ['Đàn tính', 'Trống', 'Chiêng'], regionId: 'tay-bac', family: 'bo-hoi', material: 'tre-nua', mood: 'vui-tuoi', context: 'le-hoi', linkedInstrumentId: 'dan-tinh' },
  { index: 42, id: 'lo-lo', name: 'Lô Lô', primaryInstrument: 'Trống đồng Lô Lô', nativeNote: 'Di sản đặc trưng bậc nhất, luôn được đánh theo cặp trống đực – trống cái.', accompanying: ['Nhị', 'Sáo'], regionId: 'dong-bac', family: 'bo-go', material: 'dong', mood: 'hao-hung', context: 'nghi-le', linkedInstrumentId: 'cong-chieng' },
  { index: 43, id: 'chut', name: 'Chứt', primaryInstrument: 'Đàn ống', nativeNote: 'Đàn làm từ ống nứa có 2 dây, kéo bằng thanh nứa, gắn với tục chỉ kéo cho chồng nghe.', accompanying: ['Sáo nứa'], regionId: 'bac-trung-bo', family: 'bo-day', material: 'tre-nua', mood: 'tram-lang', context: 'sinh-hoat' },
  { index: 44, id: 'mang', name: 'Mảng', primaryInstrument: 'Trống, chiêng & Sáo nứa', nativeNote: 'Nhạc cụ mộc mạc dùng đệm cho múa xòe và các bài dân ca cổ.', accompanying: ['Sáo nứa', 'Chiêng'], regionId: 'tay-bac', family: 'bo-mang', material: 'go', mood: 'vui-tuoi', context: 'le-hoi' },
  { index: 45, id: 'pa-then', name: 'Pà Thẻn', primaryInstrument: 'Sáo trúc & Kèn lá', nativeNote: 'Đệm cho dân ca; ngoài ra thầy cúng dùng đàn gõ/chũm chọe trong lễ Nhảy lửa.', accompanying: ['Đàn gõ', 'Chũm chọe'], regionId: 'dong-bac', family: 'bo-hoi', material: 'tre-nua', mood: 'ma-mi', context: 'nghi-le' },
  { index: 46, id: 'co-lao', name: 'Cờ Lao', primaryInstrument: 'Kèn sáo thùng', nativeNote: 'Dùng kèm trống (Cu), thanh la (Lồ lồ), não bạt (Choa) và kèn lá.', accompanying: ['Trống (Cu)', 'Thanh la (Lồ lồ)', 'Não bạt (Choa)'], regionId: 'dong-bac', family: 'bo-hoi', material: 'go', mood: 'ma-mi', context: 'nghi-le' },
  { index: 47, id: 'cong', name: 'Cống', primaryInstrument: 'Trống, chiêng & Sáo', nativeNote: 'Sử dụng trong Tết Hoa mào gà, giao thoa nhiều với người Thái và Hà Nhì.', accompanying: ['Chiêng', 'Sáo'], regionId: 'tay-bac', family: 'bo-mang', material: 'dong', mood: 'vui-tuoi', context: 'le-hoi' },
  { index: 48, id: 'bo-y', name: 'Bố Y', primaryInstrument: 'Kèn lá & Sáo', nativeNote: 'Cùng đàn nhị và trống nghi lễ, mang nét tương đồng nhóm ngôn ngữ Tày – Thái.', accompanying: ['Đàn nhị', 'Trống nghi lễ'], regionId: 'dong-bac', family: 'bo-hoi', material: 'tre-nua', mood: 'tram-lang', context: 'sinh-hoat' },
  { index: 49, id: 'si-la', name: 'Si La', primaryInstrument: 'Đàn nắm (Tứ phè là thu)', nativeNote: 'Nhạc cụ dây truyền thống đi kèm sáo (Lạ pí) trong hát giao duyên.', accompanying: ['Sáo (Lạ pí)'], regionId: 'tay-bac', family: 'bo-day', material: 'go', mood: 'tram-lang', context: 'sinh-hoat' },
  { index: 50, id: 'pu-peo', name: 'Pu Péo', primaryInstrument: 'Kèn lá / Trống nghi lễ', nativeNote: 'Dân tộc rất ít người, di sản âm nhạc chủ yếu là hát đối đám cưới, ít nhạc cụ riêng.', accompanying: ['Trống nghi lễ'], regionId: 'dong-bac', family: 'bo-hoi', material: 'tre-nua', mood: 'tram-lang', context: 'nghi-le' },
  { index: 51, id: 'brau', name: 'Brâu', primaryInstrument: 'Chiêng Tha', nativeNote: 'Bộ chiêng cực quý chỉ gồm 2 chiếc (chiêng vợ và chiêng chồng), độc đáo nhất của người Brâu.', accompanying: ['Đàn ống tre'], regionId: 'tay-nguyen', family: 'bo-go', material: 'dong', mood: 'hao-hung', context: 'nghi-le', linkedInstrumentId: 'cong-chieng' },
  { index: 52, id: 'o-du', name: 'Ơ Đu', primaryInstrument: 'Cồng chiêng & Khèn bè', nativeNote: 'Dân tộc ít người nhất, sống xen kẽ và giao thoa văn hóa âm nhạc sâu với người Thái, Khơ-mú.', accompanying: ['Khèn bè', 'Tăng-bu'], regionId: 'bac-trung-bo', family: 'bo-go', material: 'dong', mood: 'tram-lang', context: 'le-hoi', linkedInstrumentId: 'cong-chieng' },
  { index: 53, id: 'ro-mam', name: 'Rơ-măm', primaryInstrument: 'Cồng chiêng Rơ-măm', nativeNote: 'Thuộc không gian văn hóa cồng chiêng Bắc Tây Nguyên, cùng đàn ống nứa.', accompanying: ['Đàn ống nứa'], regionId: 'tay-nguyen', family: 'bo-go', material: 'dong', mood: 'hao-hung', context: 'le-hoi', linkedInstrumentId: 'cong-chieng' },
  { index: 54, id: 'ngai', name: 'Ngái', primaryInstrument: 'Trống, thanh la & Kèn nghi lễ', nativeNote: 'Nhóm ngôn ngữ Hán, âm nhạc gần với người Hoa/Sán Dìu, nổi bật nhất là hát dân ca Sơn ca.', accompanying: ['Thanh la', 'Kèn nghi lễ'], regionId: 'dong-bac', family: 'bo-mang', material: 'dong', mood: 'tram-lang', context: 'nghi-le' }
];
