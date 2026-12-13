enum AppLocale { vi, en }

class LocalizedText {
  final String vi;
  final String en;

  const LocalizedText({required this.vi, required this.en});

  String resolve(AppLocale locale) => locale == AppLocale.vi ? vi : en;
}

enum InstrumentMotif { danBau, danTranh, danTinh, khenMong, congChieng, danTrung }

class FeaturedInstrument {
  final String id;
  final String catalogCode;
  final LocalizedText name;
  final String englishSubtitle;
  final LocalizedText family;
  final LocalizedText origin;
  final LocalizedText ethnicGroup;
  final LocalizedText region;
  final LocalizedText description;
  final LocalizedText introduction;
  final LocalizedText acousticHighlight;
  final InstrumentMotif motif;

  const FeaturedInstrument({
    required this.id,
    required this.catalogCode,
    required this.name,
    required this.englishSubtitle,
    required this.family,
    required this.origin,
    required this.ethnicGroup,
    required this.region,
    required this.description,
    required this.introduction,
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
    name: LocalizedText(vi: 'Đàn bầu', en: 'Đàn bầu'),
    englishSubtitle: 'Vietnamese Monochord / Độc huyền cầm',
    family: LocalizedText(vi: 'Bộ Dây (Gảy)', en: 'Chordophone (Plucked)'),
    origin: LocalizedText(
      vi: 'Nhạc cụ thuần Việt ra đời sớm trong đời sống nông nghiệp cư dân Đồng bằng Bắc Bộ, được ghi chép rộng rãi trong sử liệu từ khoảng thế kỷ XVIII.',
      en: 'A purely Vietnamese instrument that originated early in the agricultural life of communities in the Northern Delta, widely documented in historical records since around the 18th century.',
    ),
    ethnicGroup: LocalizedText(
      vi: 'Chủ yếu là người Kinh (Việt).',
      en: 'Primarily the Kinh (Viet) people.',
    ),
    region: LocalizedText(
      vi: 'Khởi nguồn từ Đồng bằng sông Hồng (Hà Nội, Bắc Ninh, Nam Định, Thái Bình, Ninh Bình...) và hiện phổ biến trên toàn quốc.',
      en: 'Originated in the Red River Delta (Hanoi, Bac Ninh, Nam Dinh, Thai Binh, Ninh Binh, etc.) and is now popular nationwide.',
    ),
    description: LocalizedText(
      vi: 'Nhạc cụ dây gảy độc đáo chỉ có một dây duy nhất, tạo bồi âm tự nhiên kết hợp cần đàn uốn dẻo cho âm thanh trong trẻo, sâu lắng như thanh điệu tiếng Việt.',
      en: "One of Vietnam's most unique plucked string instruments with a single string, producing clear, soulful harmonics and fluid pitch bends likened to Vietnamese tonal speech.",
    ),
    introduction: LocalizedText(
      vi: 'Đàn bầu là một trong những nhạc cụ dây gảy độc đáo nhất của Việt Nam vì toàn bộ cây đàn chỉ có duy nhất một dây. Cấu tạo truyền thống gồm hộp cộng hưởng hình chữ nhật bằng gỗ, cần đàn mảnh uốn cong làm từ sừng trâu hoặc tre già, và bầu cộng hưởng thường chế tác từ vỏ quả bầu khô. Nét đặc sắc nhất nằm ở kỹ thuật gảy bồi âm: nghệ nhân dùng que gảy tay phải bật dây, đồng thời tay trái kéo hoặc đẩy cần đàn mềm dẻo để thay đổi cao độ. Nhờ độ căng nhạy của dây, chỉ một dây đàn có thể tạo ra đầy đủ các sắc thái luyến láy, rung, nhấn nhá uyển chuyển. Âm thanh đàn bầu trong trẻo, da diết và giàu tự sự đến mức thường được ví như tiếng lòng hay thanh điệu giàu nhạc tính của người Việt. Đàn bầu tỏa sáng cả khi độc tấu lẫn hòa tấu trong các loại hình nghệ thuật truyền thống như chèo, cải lương, ca Huế và hát xẩm. Qua nhiều thế kỷ, tiếng đàn bầu đã vượt xa lũy tre làng để trở thành biểu tượng văn hóa tiêu biểu của âm nhạc Việt Nam trên sân khấu quốc tế.',
      en: "The đàn bầu is one of Vietnam's most unique plucked string instruments because the entire instrument has only a single string. Its traditional structure consists of a rectangular wooden soundbox, a slender curved rod made of buffalo horn or hardened bamboo, and a resonator typically crafted from a dried gourd shell. Its most remarkable feature lies in the harmonic playing technique, where the musician plucks the string with a pick in the right hand while pulling or pushing the flexible rod with the left hand to alter the pitch. Thanks to the string's responsive tension, this single string can produce a full range of fluid pitch bends, vibrato, and ornamentations. Its sound is so clear, soulful, and poignant that it is often likened to the inner voice or the richly tonal speech of the Vietnamese people. The đàn bầu shines both as an expressive solo instrument and in ensembles for traditional art forms such as chèo, cải lương, ca Huế, and hát xẩm. Over the centuries, its melody has traveled far beyond rural villages to become an iconic cultural emblem of Vietnamese music on the international stage.",
    ),
    acousticHighlight: LocalizedText(
      vi: '1 dây độc huyền · Bồi âm tự nhiên & cần uốn vi cung',
      en: 'Single-string monochord · Natural harmonics & pitch-bending rod',
    ),
    motif: InstrumentMotif.danBau,
  ),
  FeaturedInstrument(
    id: 'dan-tranh',
    catalogCode: 'BS-CHORD-02',
    name: LocalizedText(vi: 'Đàn tranh', en: 'Đàn tranh'),
    englishSubtitle: 'Sixteen-String Zither / Đàn thập lục',
    family: LocalizedText(vi: 'Bộ Dây (Gảy)', en: 'Chordophone (Plucked)'),
    origin: LocalizedText(
      vi: 'Có nguồn gốc từ đàn cổ tranh Trung Hoa, du nhập vào Việt Nam khoảng thời Trần (thế kỷ XIII–XIV), sau được nghệ nhân Việt cải biên về kích thước, cấu tạo và kỹ thuật nhấn nhá mang đậm bản sắc Việt.',
      en: 'Derived from the Chinese guzheng, introduced to Vietnam around the Tran Dynasty (13th–14th centuries), and later adapted by Vietnamese artisans in size, construction, and pitch-bending techniques to reflect a distinct Vietnamese identity.',
    ),
    ethnicGroup: LocalizedText(
      vi: 'Chủ yếu là người Kinh (Việt).',
      en: 'Primarily the Kinh (Viet) people.',
    ),
    region: LocalizedText(
      vi: 'Phổ biến khắp ba miền, đặc biệt gắn liền với Thừa Thiên Huế (Ca Huế, Nhã nhạc cung đình) và các tỉnh Nam Bộ (TP. Hồ Chí Minh, Cần Thơ, Bạc Liêu, Tiền Giang, Vĩnh Long...) trong Đờn ca tài tử và Cải lương.',
      en: 'Popular across all three regions, especially tied to Thua Thien Hue (Ca Huế, Royal Court Music) and the Southern provinces (Ho Chi Minh City, Can Tho, Bac Lieu, Tien Giang, Vinh Long, etc.) in Đờn ca tài tử and Cải lương.',
    ),
    description: LocalizedText(
      vi: 'Đàn hộp dây gảy truyền thống 16 dây kim loại với các con nhạn di động, âm sắc trong sáng thánh thót, trụ cột trong Nhã nhạc Huế và Đờn ca tài tử Nam Bộ.',
      en: 'A plucked box zither traditionally featuring 16 metal strings on movable bridges (con nhạn), producing a bright, rippling timbre central to Hue Royal Court Music and Southern Đờn ca tài tử.',
    ),
    introduction: LocalizedText(
      vi: 'Đàn tranh là nhạc cụ dây gảy dạng hộp truyền thống có 16 dây kim loại, nên còn quen thuộc với tên gọi đàn thập lục. Thân đàn dài hơn một mét, chế tác từ gỗ ngô đồng với mặt đàn hơi vồng nhẹ, các dây được đỡ bởi những con nhạn di động bằng gỗ hoặc xương dùng để lên dây. Khi diễn tấu, người chơi đeo ba móng gảy bằng đồi mồi, sừng hoặc inox ở tay phải để gảy dây, trong khi tay trái nhấn, rung và vuốt trên dây tạo nên các sắc thái ngân vang tinh tế. Đàn mang âm sắc trong sáng, thánh thót và mềm mại, phù hợp cả những giai điệu trữ tình sâu lắng lẫn tiết tấu rộn ràng tươi vui. Trong lịch sử âm nhạc Việt Nam, đàn tranh từng giữ vị trí trang trọng trong dàn Nhã nhạc cung đình Huế trước khi hòa quyện sâu rộng vào đời sống dân gian. Ở Nam Bộ, đây là nhạc cụ trụ cột không thể thiếu của ban nhạc Đờn ca tài tử và sân khấu cải lương. Ngày nay, để đáp ứng nhu cầu hòa âm hiện đại, các nghệ nhân đã mở rộng đàn tranh lên 17, 19, 21 hoặc thậm chí 25 dây, đem lại âm vực phong phú hơn nhiều.',
      en: 'The đàn tranh is a plucked box zither that traditionally features 16 metal strings, earning it the familiar name đàn thập lục (sixteen-string zither). Its body is over a meter long, crafted from paulownia wood with a slightly arched soundboard, and its strings are supported by movable wooden or bone bridges (con nhạn) used for tuning. To play, the musician wears three picks made of tortoiseshell, horn, or stainless steel on the right hand to pluck the strings, while the left hand presses, vibrates, and glides along them to create resonant nuances. The instrument produces a bright, rippling, and graceful timbre, well suited for both lyrical, gentle melodies and lively, joyful tunes. In Vietnamese musical history, the đàn tranh once held a prestigious place in the Hue Royal Court Music ensemble (Nhã nhạc) before blending deeply into folk musical life. In Southern Vietnam, it is an indispensable core instrument of Đờn ca tài tử ensembles and cải lương theater. Today, to meet modern harmonic demands, artisans have expanded the đàn tranh to 17, 19, 21, or even 25 strings, giving it a much wider musical range.',
    ),
    acousticHighlight: LocalizedText(
      vi: '16–25 dây kim loại · Con nhạn di động & rung nhấn tay trái',
      en: '16–25 metal strings · Movable bridges (con nhạn) & left-hand vibrato',
    ),
    motif: InstrumentMotif.danTranh,
  ),
  FeaturedInstrument(
    id: 'dan-tinh',
    catalogCode: 'BS-CHORD-03',
    name: LocalizedText(vi: 'Đàn tính', en: 'Đàn tính'),
    englishSubtitle: 'Tính tẩu Lute',
    family: LocalizedText(vi: 'Bộ Dây (Gảy)', en: 'Chordophone (Plucked)'),
    origin: LocalizedText(
      vi: 'Nhạc cụ dây gảy truyền thống lâu đời của nhóm ngôn ngữ Tày – Thái, gắn bó mật thiết với tín ngưỡng tâm linh và nghệ thuật diễn xướng Hát Then.',
      en: 'An ancient traditional plucked string instrument of the Tay–Thai language group, closely linked to spiritual beliefs and the performing art of Hát Then (Then singing).',
    ),
    ethnicGroup: LocalizedText(
      vi: 'Các dân tộc Tày, Nùng và Thái.',
      en: 'The Tay, Nung, and Thai peoples.',
    ),
    region: LocalizedText(
      vi: 'Các tỉnh miền núi phía Bắc như Cao Bằng, Lạng Sơn, Tuyên Quang, Bắc Kạn, Hà Giang (Đông Bắc) cùng Lai Châu, Sơn La, Điện Biên (Tây Bắc).',
      en: 'Northern mountainous provinces such as Cao Bang, Lang Son, Tuyen Quang, Bac Kan, and Ha Giang (Northeast), as well as Lai Chau, Son La, and Dien Bien (Northwest).',
    ),
    description: LocalizedText(
      vi: 'Đàn bầu khô mặt gỗ vông cần dài 2–3 dây, âm sắc trầm ấm mộc mạc như suối rừng, gắn liền với nghi lễ Hát Then và lễ hội Lồng Tồng vùng núi phía Bắc.',
      en: 'A rustic gourd-resonator lute with 2–3 strings emitting a warm, earthy tone reminiscent of a forest stream, deeply intertwined with Hát Then rituals and Lồng Tồng festivals.',
    ),
    introduction: LocalizedText(
      vi: 'Đàn tính — hay còn gọi là tính tẩu trong tiếng Tày – Nùng — là nhạc cụ dây gảy mang dáng vẻ mộc mạc nhưng giữ vị trí thiêng liêng trong đời sống tinh thần vùng núi phía Bắc Việt Nam. Bầu cộng hưởng được làm từ nửa quả bầu già phơi khô có trổ lỗ thoát âm phía sau và mặt đàn mỏng bằng gỗ vông, nối liền với cần đàn dài chế tác từ gỗ dâu hoặc gỗ khảo. Tùy từng vùng và dân tộc, đàn thường mắc hai hoặc ba dây bằng tơ se hoặc cước. Khi gảy, đàn tính ngân lên âm sắc trầm ấm, mộc mạc và dịu dàng như tiếng suối rừng chảy giữa đại ngàn. Nhạc cụ này gắn bó sâu sắc với các nghi lễ Hát Then của người Tày, Nùng — nơi tiếng đàn được xem như nhịp cầu kết nối con người với thần linh và tổ tiên. Bên cạnh những lễ cầu an, cầu mùa, tiếng đàn tính còn rộn rã trong hát giao duyên, lễ hội Lồng Tồng và những buổi sinh hoạt văn hóa bản làng.',
      en: "The đàn tính—also called tính tẩu in the Tay–Nung language—is a plucked lute with a rustic form that holds a sacred place in the spiritual life of Vietnam's northern highlands. Its soundbox is made from half of a mature, dried bottle gourd with sound holes carved in the back and a thin coral-tree wood (gỗ vông) soundboard, joined to a long neck made of mulberry or khảo wood. Depending on the region and ethnic group, the lute is typically strung with two or three strings made of twisted silk or nylon. When plucked, the đàn tính emits a warm, earthy, and gentle tone reminiscent of a forest stream flowing through the mountains. The instrument is deeply intertwined with the Hát Then rituals of the Tay and Nung peoples, where its sound is seen as a bridge connecting humans to spirits and ancestors. Beyond ceremonies praying for peace and good harvests, the đàn tính also rings out cheerfully during courtship singing, the Lồng Tồng festival, and village cultural gatherings.",
    ),
    acousticHighlight: LocalizedText(
      vi: 'Bầu cộng hưởng vỏ bầu khô · 2–3 dây tơ/cước & âm sắc trầm ấm',
      en: 'Dried bottle-gourd soundbox · 2–3 silk/nylon strings & warm tone',
    ),
    motif: InstrumentMotif.danTinh,
  ),
  FeaturedInstrument(
    id: 'khen-mong',
    catalogCode: 'BS-AERO-01',
    name: LocalizedText(vi: 'Khèn Mông', en: 'Khèn Mông'),
    englishSubtitle: "H'Mông Mouth Organ",
    family: LocalizedText(vi: 'Bộ Hơi (Đa âm)', en: 'Aerophone (Polyphonic Wind)'),
    origin: LocalizedText(
      vi: "Nhạc cụ hơi đa âm truyền thống lâu đời của người H'Mông, gắn liền với lịch sử định cư, tín ngưỡng tâm linh và đời sống trên vùng núi cao.",
      en: "An ancient traditional polyphonic wind instrument of the H'Mông people, tied to their history of settlement, spiritual beliefs, and life in the high mountains.",
    ),
    ethnicGroup: LocalizedText(
      vi: "Dân tộc H'Mông.",
      en: "The H'Mông people.",
    ),
    region: LocalizedText(
      vi: 'Các tỉnh vùng cao phía Bắc như Hà Giang, Lào Cai, Yên Bái, Sơn La, Lai Châu, Điện Biên cùng một số huyện miền núi Nghệ An và Thanh Hóa.',
      en: 'Northern highland provinces such as Ha Giang, Lao Cai, Yen Bai, Son La, Lai Chau, and Dien Bien, along with several mountainous districts of Nghe An and Thanh Hoa.',
    ),
    description: LocalizedText(
      vi: "Nhạc cụ hơi đa âm 6 ống trúc xuyên bầu gỗ lắp lưỡi gà đồng, vừa thổi vừa hít kết hợp vũ đạo múa khèn mạnh mẽ của người H'Mông.",
      en: "A polyphonic 6-pipe bamboo mouth organ with brass free reeds played while blowing and inhaling alongside acrobatic dances, revered as the soul of H'Mông heritage.",
    ),
    introduction: LocalizedText(
      vi: "Khèn Mông là nhạc cụ hơi đa âm độc đáo, được tôn vinh như linh hồn và niềm tự hào của người đàn ông H'Mông khắp núi rừng Tây Bắc. Khèn gồm sáu ống trúc rỗng độ dài khác nhau xuyên qua bầu gỗ khoét rỗng — thường làm từ gỗ thông hoặc gỗ pơ mu — bên trong lắp các lưỡi gà bằng đồng để phát âm. Nhờ kỹ thuật vừa thổi vừa hít kết hợp đóng mở lỗ bấm trên các ống, nghệ nhân có thể tạo ra cả giai điệu lẫn những hợp âm vang dội, hùng tráng. Nét cuốn hút nhất của nghệ thuật khèn Mông là người thổi không đứng yên mà vừa thổi vừa thực hiện các động tác múa điêu luyện như xoay vòng, lộn người, đá chân và bật nhảy. Trong đời sống cộng đồng, tiếng khèn hiện diện từ những dịp vui như lễ hội Gầu Tào, phiên chợ tình vùng cao cho đến các nghi lễ tang ma trang nghiêm đưa tiễn người đã khuất về với tổ tiên. Với người H'Mông, chiếc khèn vượt xa một nhạc cụ giải trí — đó là vật thiêng gửi gắm tình cảm, lòng dũng cảm và sợi dây gắn kết bền chặt của dòng tộc.",
      en: "The khèn Mông is a distinctive polyphonic wind instrument revered as the soul and pride of H'Mông men across the northwestern mountains. It consists of six hollow bamboo pipes of varying lengths passing through a hollowed-out wooden windchest—usually made of pine or pơ mu wood—with brass free reeds fitted inside to generate sound. By both blowing and inhaling while opening and closing finger holes on the pipes, the player can produce both melodies and resonant, powerful chords. The most striking aspect of khèn Mông artistry is that performers do not stand still; they play while executing acrobatic dances involving spins, rolls, kicks, and leaps. In community life, the sound of the khèn is present at joyous occasions like the Gầu Tào festival and highland markets for courtship, as well as solemn funeral rites guiding the deceased back to their ancestors. To the H'Mông people, the khèn is far more than an instrument of entertainment—it is a sacred object that carries their emotions, courage, and the enduring bond of their clan.",
    ),
    acousticHighlight: LocalizedText(
      vi: '6 ống trúc lưỡi gà đồng · Thổi & hít đa âm kết hợp vũ đạo',
      en: '6 bamboo pipes with brass free reeds · Blow/inhale polyphony & dance',
    ),
    motif: InstrumentMotif.khenMong,
  ),
  FeaturedInstrument(
    id: 'cong-chieng',
    catalogCode: 'BS-IDIO-01',
    name: LocalizedText(vi: 'Cồng chiêng Tây Nguyên', en: 'Central Highlands Gongs'),
    englishSubtitle: 'Cồng chiêng Tây Nguyên · Bronze Gong Ensemble',
    family: LocalizedText(vi: 'Bộ Gõ (Tự thân vang)', en: 'Idiophone (Struck Bronze)'),
    origin: LocalizedText(
      vi: 'Bắt nguồn từ thời đại đồ đồng và phát triển rực rỡ trong văn hóa bản địa Tây Nguyên, gắn với tín ngưỡng vạn vật hữu linh (được UNESCO ghi danh là Di sản Văn hóa Phi vật thể Đại diện của Nhân loại).',
      en: 'Tracing back to the Bronze Age and flourishing within indigenous Central Highlands culture, rooted in animist beliefs (recognized by UNESCO as a Representative Intangible Cultural Heritage of Humanity).',
    ),
    ethnicGroup: LocalizedText(
      vi: "Các dân tộc bản địa Tây Nguyên gồm Gia Rai, Ba Na, Ê Đê, M'nông, Cơ Ho, Xơ Đăng, Giẻ Triêng, Brâu, Rơ Măm...",
      en: "Indigenous ethnic groups of the Central Highlands, including the Gia Rai, Ba Na, E De, M'nong, Co Ho, Xo Dang, Gie Trieng, Brau, Ro Mam, and others.",
    ),
    region: LocalizedText(
      vi: 'Năm tỉnh Tây Nguyên: Kon Tum, Gia Lai, Đắk Lắk, Đắk Nông và Lâm Đồng.',
      en: 'The five Central Highlands provinces: Kon Tum, Gia Lai, Dak Lak, Dak Nong, and Lam Dong.',
    ),
    description: LocalizedText(
      vi: 'Dàn nhạc cụ gõ đúc từ hợp kim đồng (cồng có núm, chiêng bằng), diễn tấu tập thể đa thanh hùng tráng gắn liền trọn vòng đời và tín ngưỡng vạn vật hữu linh Tây Nguyên.',
      en: 'Bronze-alloy percussion ensembles (bossed cồng and flat chiêng) performed collectively in rich polyphony accompanying the entire life cycle of Central Highlands communities.',
    ),
    introduction: LocalizedText(
      vi: 'Cồng chiêng Tây Nguyên là nhạc cụ gõ đúc từ hợp kim đồng, trong đó loại có núm nổi ở giữa gọi là cồng còn loại mặt phẳng gọi là chiêng. Khác với nhiều nhạc cụ độc tấu, cồng chiêng luôn được diễn tấu theo dàn từ vài chiếc đến hơn chục chiếc với kích cỡ khác nhau; mỗi nghệ nhân đảm nhiệm một chiếc để đan dệt nên hòa âm đa thanh giàu sức sống. Người chơi đánh vào mặt chiêng bằng dùi gỗ bọc vải hoặc bằng nắm tay trần, đồng thời dùng tay còn lại bịt hoặc thả mặt sau để điều tiết độ ngân. Âm thanh cồng chiêng trầm hùng, vang vọng và uy nghiêm, ngân dài khắp núi rừng như tiếng gọi của đại ngàn và thần linh. Theo quan niệm truyền thống của người Tây Nguyên, trong mỗi chiếc chiêng đều có một vị thần ngự trị, chiêng càng cổ thì linh lực càng lớn. Tiếng cồng chiêng đồng hành cùng trọn vòng đời con người — từ lễ thổi tai đón trẻ sơ sinh, lễ mừng lúa mới cho đến lễ bỏ mả tiễn biệt người đã khuất.',
      en: 'Central Highlands gongs are percussion instruments cast from bronze alloy, with bossed gongs (having a raised central knob) called cồng and flat-faced gongs called chiêng. Unlike many solo instruments, gongs are always performed in ensembles ranging from several to over a dozen pieces of varying sizes, with each player responsible for a single gong to weave a rich polyphonic harmony. Musicians strike the gong face using cloth-wrapped wooden mallets or their bare fists, while using the other hand to dampen or release the back to control the resonance. The sound of the gongs is deep, majestic, and commanding, echoing across the vast forests like the call of the mountains and spirits. According to traditional Central Highlands beliefs, a deity resides within every gong, and the older the gong, the greater its spiritual power. Their music accompanies the entire human life cycle, from the ear-blowing ceremony welcoming a newborn and the new rice harvest festival to the grave-abandonment ritual bidding farewell to the departed.',
    ),
    acousticHighlight: LocalizedText(
      vi: 'Hợp kim đồng (cồng núm & chiêng bằng) · Hòa âm đa thanh tập thể',
      en: 'Cast bronze alloy (bossed cồng & flat chiêng) · Collective polyphony',
    ),
    motif: InstrumentMotif.congChieng,
  ),
  FeaturedInstrument(
    id: 'dan-trung',
    catalogCode: 'BS-IDIO-02',
    name: LocalizedText(vi: "Đàn T'rưng", en: "Đàn T'rưng"),
    englishSubtitle: 'Bamboo Xylophone',
    family: LocalizedText(vi: 'Bộ Gõ (Tự thân vang)', en: 'Idiophone (Bamboo Percussion)'),
    origin: LocalizedText(
      vi: 'Nhạc cụ gõ tự thân vang sơ khai của cư dân Tây Nguyên, vốn hình thành từ những ống tre nứa treo ở chòi rẫy để đuổi chim thú và giải khuây sau giờ lao động.',
      en: 'A primitive idiophone percussion instrument of the Central Highlands people, originally created from bamboo tubes hung in upland field huts to scare away birds and wild animals and to unwind after farm work.',
    ),
    ethnicGroup: LocalizedText(
      vi: 'Phổ biến nhất ở các dân tộc Gia Rai và Ba Na.',
      en: 'Most common among the Gia Rai and Ba Na peoples.',
    ),
    region: LocalizedText(
      vi: 'Chủ yếu tại Gia Lai, Kon Tum và một phần tỉnh Đắk Lắk.',
      en: 'Primarily in Gia Lai, Kon Tum, and parts of Dak Lak.',
    ),
    description: LocalizedText(
      vi: 'Nhạc cụ gõ truyền thống chế tác hoàn toàn từ các ống tre nứa già phơi khô vát đầu, gõ bằng hai dùi gỗ tạo âm thanh lảnh lót tựa tiếng suối reo, thác đổ giữa đại ngàn.',
      en: 'A traditional percussion xylophone crafted from mature sun-dried bamboo or nứa tubes struck with wooden mallets, creating a sparkling cascade akin to brooks and waterfalls.',
    ),
    introduction: LocalizedText(
      vi: "Đàn T'rưng là nhạc cụ gõ truyền thống được chế tác hoàn toàn từ những ống tre hoặc nứa già phơi khô, mang đậm hơi thở núi rừng Tây Nguyên. Các ống có độ dài và đường kính khác nhau — một đầu giữ nguyên mấu kín tự nhiên, đầu kia vát chéo để tạo cộng hưởng và định cao độ — rồi được xâu dây thành hàng trên giá đỡ. Ống dài, lớn cho âm trầm ấm, còn ống ngắn, nhỏ cho âm cao, giòn và trong trẻo. Khi diễn tấu, nghệ nhân dùng hai dùi gỗ gõ nhịp nhàng lên các ống tre, tạo nên chuỗi âm thanh lảnh lót tựa tiếng suối róc rách, thác nước tuôn trào hay gió xào xạc qua rặng tre. Trong tập quán xưa, đàn T'rưng chỉ được đánh ngoài nương rẫy để gửi gắm tâm tư và kiêng mang vào làng do những điều cấm kỵ tâm linh. Ngày nay, đàn đã được cải tiến với khung gỗ vững chắc và nhiều hàng ống cho sân khấu chuyên nghiệp, trở thành một trong những nhạc cụ dân tộc Việt Nam được khán giả trong và ngoài nước yêu thích nhất.",
      en: "The đàn T'rưng is a traditional percussion instrument crafted entirely from mature, sun-dried bamboo or nứa tubes, embodying the spirit of the Central Highlands forests. The tubes vary in length and diameter—one end remains closed at the natural node while the other is cut at an angle to create resonance and determine pitch—and are strung together in rows on a frame. Longer, wider tubes produce warm low tones, while shorter, thinner ones yield high, crisp, and bright notes. When played, the musician strikes the bamboo tubes rhythmically with two wooden mallets, creating a sparkling cascade of sounds akin to babbling brooks, rushing waterfalls, or wind rustling through bamboo groves. In ancient tradition, the đàn T'rưng was played only out in the upland fields to express personal feelings and was kept out of villages due to spiritual taboos. Today, it has been modernized with sturdy wooden frames and multiple rows of tubes for the professional stage, becoming one of the most beloved Vietnamese folk instruments among audiences both at home and abroad.",
    ),
    acousticHighlight: LocalizedText(
      vi: 'Ống tre/nứa già vát chéo · Âm sắc giòn trong như tiếng suối rừng',
      en: 'Angled sun-dried bamboo/nứa tubes · Crisp cascading forest timbre',
    ),
    motif: InstrumentMotif.danTrung,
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
