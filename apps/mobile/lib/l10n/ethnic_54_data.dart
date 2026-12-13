class EthnicGroupItem {
  final int index;
  final String id;
  final String name;
  final String primaryInstrument;
  final String notes;
  final String regionId;
  final String family;
  final String material;
  final String mood;
  final String context;

  const EthnicGroupItem({
    required this.index,
    required this.id,
    required this.name,
    required this.primaryInstrument,
    required this.notes,
    required this.regionId,
    required this.family,
    required this.material,
    required this.mood,
    required this.context,
  });
}

const regionLabelsVi = <String, String>{
  'all': 'Tất cả 8 vùng',
  'tay-bac': 'Tây Bắc',
  'dong-bac': 'Đông Bắc',
  'dong-bang-bac-bo': 'Đồng bằng Bắc Bộ',
  'bac-trung-bo': 'Bắc Trung Bộ',
  'nam-trung-bo': 'Nam Trung Bộ',
  'tay-nguyen': 'Tây Nguyên',
  'dong-nam-bo': 'Đông Nam Bộ',
  'dong-bang-scl': 'Đồng bằng SCL',
};

const ethnic54List = <EthnicGroupItem>[
  EthnicGroupItem(index: 1, id: 'kinh', name: 'Kinh (Việt)', primaryInstrument: 'Đàn bầu (Độc huyền cầm)', notes: 'Kho nhạc cụ rất phong phú: đàn tranh, đàn nguyệt, đàn đáy, sáo trúc, trống đồng.', regionId: 'dong-bang-bac-bo', family: 'Bộ Dây', material: 'Gỗ', mood: 'Trầm lắng', context: 'Sinh hoạt'),
  EthnicGroupItem(index: 2, id: 'tay', name: 'Tày', primaryInstrument: 'Đàn tính (Tính tẩu)', notes: 'Gắn liền với diễn xướng Hát Then, dùng chung với chùm xóc nhạc.', regionId: 'dong-bac', family: 'Bộ Dây', material: 'Gỗ & Bầu khô', mood: 'Trầm lắng', context: 'Nghi lễ'),
  EthnicGroupItem(index: 3, id: 'thai', name: 'Thái', primaryInstrument: 'Khèn bè', notes: 'Nổi tiếng cùng sáo Pí pặp, đàn Tính tẩu và trống, chiêng múa xòe.', regionId: 'tay-bac', family: 'Bộ Hơi', material: 'Tre nứa', mood: 'Vui tươi', context: 'Lễ hội'),
  EthnicGroupItem(index: 4, id: 'muong', name: 'Mường', primaryInstrument: 'Cồng chiêng Mường', notes: 'Bộ 12 chiếc (4 chiêng Tlé, 4 chiêng Bồng, 4 chiêng Dàm), cùng trống đồng.', regionId: 'tay-bac', family: 'Bộ Gõ', material: 'Đồng', mood: 'Hào hùng', context: 'Lễ hội'),
  EthnicGroupItem(index: 5, id: 'hoa', name: 'Hoa', primaryInstrument: 'Đàn tỳ bà / Đàn nhị hồ', notes: 'Phổ biến trong nhạc lễ và nhạc tuồng, cùng trống đại, chũm chọe múa lân.', regionId: 'dong-nam-bo', family: 'Bộ Dây', material: 'Gỗ', mood: 'Vui tươi', context: 'Lễ hội'),
  EthnicGroupItem(index: 6, id: 'kho-me', name: 'Khơ-me', primaryInstrument: 'Đàn thuyền Rô-niết (Roneat)', notes: 'Thuộc dàn nhạc Ngũ âm (Pinpeat) đặc trưng trong lễ hội chùa Khơ-me.', regionId: 'dong-bang-scl', family: 'Bộ Gõ', material: 'Gỗ', mood: 'Vui tươi', context: 'Nghi lễ'),
  EthnicGroupItem(index: 7, id: 'nung', name: 'Nùng', primaryInstrument: 'Đàn tính (Tính tẩu)', notes: 'Dùng chung với người Tày trong Hát Then, cùng sáo và nhị.', regionId: 'dong-bac', family: 'Bộ Dây', material: 'Gỗ & Bầu khô', mood: 'Trầm lắng', context: 'Nghi lễ'),
  EthnicGroupItem(index: 8, id: 'mong', name: "Mông (H'Mông)", primaryInstrument: 'Khèn Mông (Khềnh)', notes: 'Vừa thổi vừa múa; ngoài ra có đàn môi (Giàng) và sáo Mông rất đặc trưng.', regionId: 'tay-bac', family: 'Bộ Hơi', material: 'Tre nứa', mood: 'Hào hùng', context: 'Lễ hội'),
  EthnicGroupItem(index: 9, id: 'dao', name: 'Dao', primaryInstrument: 'Kèn Pí lè', notes: 'Nhạc cụ chủ đạo trong lễ cưới và lễ Cấp sắc, đi kèm trống, thanh la, chuông lắc.', regionId: 'dong-bac', family: 'Bộ Hơi', material: 'Gỗ', mood: 'Ma mị', context: 'Nghi lễ'),
  EthnicGroupItem(index: 10, id: 'gia-rai', name: 'Gia-rai', primaryInstrument: "Đàn T'rưng", notes: "Nổi tiếng cùng đàn K'lông pút, đàn Goong và dàn cồng chiêng Gia-rai.", regionId: 'tay-nguyen', family: 'Bộ Gõ', material: 'Tre nứa', mood: 'Vui tươi', context: 'Sinh hoạt'),
  EthnicGroupItem(index: 11, id: 'e-de', name: 'Ê-đê', primaryInstrument: 'Đing năm (Kèn bầu 6 ống)', notes: "Gắn với sử thi và lễ hội, cùng chiêng Knah, trống H'gơr, đàn Goong.", regionId: 'tay-nguyen', family: 'Bộ Hơi', material: 'Tre nứa', mood: 'Trầm lắng', context: 'Lễ hội'),
  EthnicGroupItem(index: 12, id: 'ba-na', name: 'Ba-na', primaryInstrument: "Đàn K'lông pút", notes: "Nhạc cụ vỗ tay đẩy hơi qua ống nứa, cùng đàn T'rưng và cồng chiêng.", regionId: 'tay-nguyen', family: 'Bộ Hơi', material: 'Tre nứa', mood: 'Vui tươi', context: 'Sinh hoạt'),
  EthnicGroupItem(index: 13, id: 'san-chay', name: 'Sán Chay', primaryInstrument: 'Trống tang sành (Trống đất)', notes: 'Đi kèm khèn ống tre, thanh la trong điệu múa cầu mùa Tắc xình.', regionId: 'dong-bac', family: 'Màng rung', material: 'Đất nung', mood: 'Vui tươi', context: 'Lễ hội'),
  EthnicGroupItem(index: 14, id: 'cham', name: 'Chăm', primaryInstrument: 'Trống Ghi-năng (Ginăng)', notes: 'Hợp tấu bộ ba bất di bất dịch cùng trống Paranưng và kèn Saranai; có thêm đàn Kanhi.', regionId: 'nam-trung-bo', family: 'Màng rung', material: 'Gỗ', mood: 'Hào hùng', context: 'Nghi lễ'),
  EthnicGroupItem(index: 15, id: 'xo-dang', name: 'Xơ-đăng', primaryInstrument: "Đàn K'lông pút / Cồng chiêng", notes: 'Dùng chung không gian nhạc cụ tre nứa và cồng chiêng Bắc Tây Nguyên.', regionId: 'tay-nguyen', family: 'Bộ Gõ', material: 'Tre nứa', mood: 'Hào hùng', context: 'Lễ hội'),
  EthnicGroupItem(index: 16, id: 'san-diu', name: 'Sán Dìu', primaryInstrument: 'Tù và (Sừng trâu)', notes: 'Dùng trong nghi lễ cùng trống, thanh la; mạnh nhất về hát dân ca Soọng cô.', regionId: 'dong-bac', family: 'Bộ Hơi', material: 'Sừng', mood: 'Ma mị', context: 'Nghi lễ'),
  EthnicGroupItem(index: 17, id: 'hre', name: 'Hrê', primaryInstrument: 'Đàn Vơ-roát', notes: 'Đàn dây đặc trưng, cùng sáo Ta-lía, đàn Rơ-đong và bộ chiêng 3 chiếc.', regionId: 'nam-trung-bo', family: 'Bộ Dây', material: 'Tre nứa', mood: 'Trầm lắng', context: 'Sinh hoạt'),
  EthnicGroupItem(index: 18, id: 'co-ho', name: 'Cơ-ho', primaryInstrument: "Kèn M'buốt (Kèn bầu 6 ống)", notes: 'Nhạc cụ hơi tiêu biểu cùng bộ chiêng 6 chiếc.', regionId: 'tay-nguyen', family: 'Bộ Hơi', material: 'Tre nứa', mood: 'Trầm lắng', context: 'Lễ hội'),
  EthnicGroupItem(index: 19, id: 'ra-glai', name: 'Ra-glai', primaryInstrument: 'Đàn Chapi', notes: 'Đàn ống tre độc đáo, cùng bộ chiêng bằng Mã la và đàn đá.', regionId: 'nam-trung-bo', family: 'Bộ Dây', material: 'Tre nứa', mood: 'Trầm lắng', context: 'Sinh hoạt'),
  EthnicGroupItem(index: 20, id: 'mnong', name: 'Mnông', primaryInstrument: 'Đàn đá', notes: "Gắn với các bộ đàn đá cổ phát hiện tại Đắk Nông, cùng cồng chiêng và kèn M'buốt.", regionId: 'tay-nguyen', family: 'Bộ Gõ', material: 'Đá', mood: 'Ma mị', context: 'Nghi lễ'),
  EthnicGroupItem(index: 21, id: 'tho', name: 'Thổ', primaryInstrument: 'Đuống (Chạm đuống)', notes: 'Dùng chày gõ vào cối gỗ tạo tiết tấu tập thể, cùng cồng chiêng và trống.', regionId: 'bac-trung-bo', family: 'Bộ Gõ', material: 'Gỗ', mood: 'Vui tươi', context: 'Lễ hội'),
  EthnicGroupItem(index: 22, id: 'xtieng', name: 'Xtiêng', primaryInstrument: 'Bộ chiêng 6 chiếc (Cồng chiêng)', notes: "Dùng trong lễ hội đâm trâu, mừng lúa mới, cùng kèn bầu M'buốt.", regionId: 'dong-nam-bo', family: 'Bộ Gõ', material: 'Đồng', mood: 'Hào hùng', context: 'Lễ hội'),
  EthnicGroupItem(index: 23, id: 'kho-mu', name: 'Khơ-mú', primaryInstrument: 'Tăng-bu', notes: 'Ống nứa gõ nhịp giữ phách, đi kèm khèn bè, sáo tót và đàn môi.', regionId: 'tay-bac', family: 'Bộ Gõ', material: 'Tre nứa', mood: 'Vui tươi', context: 'Lễ hội'),
  EthnicGroupItem(index: 24, id: 'bru-van-kieu', name: 'Bru - Vân Kiều', primaryInstrument: 'Đàn Ta-lư', notes: 'Đàn 2 dây gảy, cùng đàn A-chưng, khèn Khơ-lui và sáo Sui.', regionId: 'bac-trung-bo', family: 'Bộ Dây', material: 'Gỗ', mood: 'Trầm lắng', context: 'Sinh hoạt'),
  EthnicGroupItem(index: 25, id: 'giay', name: 'Giáy', primaryInstrument: 'Sáo ngang / Sáo lưỡi', notes: 'Thường buộc dây vải đỏ cầu may, cùng sáo lá và kèn Pí lè.', regionId: 'tay-bac', family: 'Bộ Hơi', material: 'Tre nứa', mood: 'Vui tươi', context: 'Sinh hoạt'),
  EthnicGroupItem(index: 26, id: 'co-tu', name: 'Cơ-tu', primaryInstrument: 'Đàn Bró', notes: "Đàn ống nứa có bầu cộng hưởng, cùng chiêng, sáo A'luốt, đàn môi Abel.", regionId: 'nam-trung-bo', family: 'Bộ Dây', material: 'Tre nứa', mood: 'Trầm lắng', context: 'Sinh hoạt'),
  EthnicGroupItem(index: 27, id: 'gie-trieng', name: 'Gié - Triêng', primaryInstrument: 'Đing-tút', notes: 'Bộ ống nứa thổi theo dàn nhiều người, cùng cồng chiêng.', regionId: 'tay-nguyen', family: 'Bộ Hơi', material: 'Tre nứa', mood: 'Vui tươi', context: 'Lễ hội'),
  EthnicGroupItem(index: 28, id: 'ma', name: 'Mạ', primaryInstrument: 'Cồng chiêng Mạ (Bộ 6 chiếc)', notes: "Dùng trong nghi lễ nông nghiệp, cùng kèn bầu M'buốt.", regionId: 'tay-nguyen', family: 'Bộ Gõ', material: 'Đồng', mood: 'Hào hùng', context: 'Nghi lễ'),
  EthnicGroupItem(index: 29, id: 'co', name: 'Co', primaryInstrument: 'Chiêng Co', notes: 'Nổi tiếng với nghệ thuật "đấu chiêng", cùng đàn Bro và trống.', regionId: 'nam-trung-bo', family: 'Bộ Gõ', material: 'Đồng', mood: 'Hào hùng', context: 'Lễ hội'),
  EthnicGroupItem(index: 30, id: 'ta-oi', name: 'Tà-ôi', primaryInstrument: 'Khèn Khơ-lui', notes: 'Cùng đàn môi A-bel, cồng chiêng và trống.', regionId: 'bac-trung-bo', family: 'Bộ Hơi', material: 'Tre nứa', mood: 'Trầm lắng', context: 'Lễ hội'),
  EthnicGroupItem(index: 31, id: 'cho-ro', name: 'Chơ-ro', primaryInstrument: 'Đàn tre Goong Cla', notes: 'Đàn ống tre tự tạo dây từ vỏ tre, cùng bộ chiêng 7 chiếc.', regionId: 'dong-nam-bo', family: 'Bộ Dây', material: 'Tre nứa', mood: 'Trầm lắng', context: 'Sinh hoạt'),
  EthnicGroupItem(index: 32, id: 'khang', name: 'Kháng', primaryInstrument: 'Tăng-bu / Cồng chiêng', notes: 'Dùng trong lễ Tạ ơn (Pang Phoóng), giao thoa với người Thái và Khơ-mú.', regionId: 'tay-bac', family: 'Bộ Gõ', material: 'Tre nứa', mood: 'Vui tươi', context: 'Nghi lễ'),
  EthnicGroupItem(index: 33, id: 'xinh-mun', name: 'Xinh-mun', primaryInstrument: 'Khèn bè / Tăng-bu', notes: 'Giao thoa sâu sắc với kho nhạc cụ của người Thái và Khơ-mú tại Tây Bắc.', regionId: 'tay-bac', family: 'Bộ Hơi', material: 'Tre nứa', mood: 'Vui tươi', context: 'Lễ hội'),
  EthnicGroupItem(index: 34, id: 'ha-nhi', name: 'Hà Nhì', primaryInstrument: 'Đàn Hó Tơ (Đàn tròn)', notes: 'Đàn dây gảy đệm cho dân ca và múa Tết, cùng nhị và sáo dọc.', regionId: 'tay-bac', family: 'Bộ Dây', material: 'Gỗ', mood: 'Vui tươi', context: 'Lễ hội'),
  EthnicGroupItem(index: 35, id: 'chu-ru', name: 'Chu-ru', primaryInstrument: 'Kèn bầu Rơ-kel', notes: 'Kèn 6 ống nứa cắm vào quả bầu khô, cùng trống và chiêng.', regionId: 'tay-nguyen', family: 'Bộ Hơi', material: 'Tre nứa', mood: 'Trầm lắng', context: 'Lễ hội'),
  EthnicGroupItem(index: 36, id: 'lao', name: 'Lào', primaryInstrument: 'Khèn Lào', notes: 'Khèn bè 14–16 ống đặc trưng, cùng trống và chũm chọe.', regionId: 'tay-bac', family: 'Bộ Hơi', material: 'Tre nứa', mood: 'Vui tươi', context: 'Lễ hội'),
  EthnicGroupItem(index: 37, id: 'la-chi', name: 'La Chí', primaryInstrument: 'Trống & Thanh la nghi lễ', notes: 'Chủ yếu dùng trong lễ hội Khu Cù Tê, cùng đàn môi; mạnh về dân ca.', regionId: 'dong-bac', family: 'Màng rung', material: 'Đồng', mood: 'Ma mị', context: 'Nghi lễ'),
  EthnicGroupItem(index: 38, id: 'la-ha', name: 'La Ha', primaryInstrument: 'Trống & Chiêng (Lễ Pang A)', notes: 'Phục vụ tín ngưỡng tâm linh, kết hợp sáo và khèn bè (giao thoa với người Thái).', regionId: 'tay-bac', family: 'Màng rung', material: 'Đồng', mood: 'Ma mị', context: 'Nghi lễ'),
  EthnicGroupItem(index: 39, id: 'phu-la', name: 'Phù Lá', primaryInstrument: 'Sáo Cúc kẹ (Sáo mũi)', notes: 'Thổi bằng hơi mũi rất độc đáo của nhóm Phù Lá (Xa Phó).', regionId: 'tay-bac', family: 'Bộ Hơi', material: 'Tre nứa', mood: 'Ma mị', context: 'Sinh hoạt'),
  EthnicGroupItem(index: 40, id: 'la-hu', name: 'La Hủ', primaryInstrument: 'Đàn tre / Khèn bầu', notes: 'Dùng cùng sáo trúc trong sinh hoạt cộng đồng và giao duyên.', regionId: 'tay-bac', family: 'Bộ Dây', material: 'Tre nứa', mood: 'Trầm lắng', context: 'Sinh hoạt'),
  EthnicGroupItem(index: 41, id: 'lu', name: 'Lự', primaryInstrument: 'Sáo Pí / Đàn tính', notes: 'Thuộc nhóm ngôn ngữ Tày – Thái, cùng trống và chiêng trong lễ hội.', regionId: 'tay-bac', family: 'Bộ Hơi', material: 'Tre nứa', mood: 'Vui tươi', context: 'Lễ hội'),
  EthnicGroupItem(index: 42, id: 'lo-lo', name: 'Lô Lô', primaryInstrument: 'Trống đồng Lô Lô', notes: 'Di sản đặc trưng bậc nhất, luôn được đánh theo cặp trống đực – trống cái.', regionId: 'dong-bac', family: 'Bộ Gõ', material: 'Đồng', mood: 'Hào hùng', context: 'Nghi lễ'),
  EthnicGroupItem(index: 43, id: 'chut', name: 'Chứt', primaryInstrument: 'Đàn ống', notes: 'Đàn làm từ ống nứa có 2 dây, kéo bằng thanh nứa, gắn với tục chỉ kéo cho chồng nghe.', regionId: 'bac-trung-bo', family: 'Bộ Dây', material: 'Tre nứa', mood: 'Trầm lắng', context: 'Sinh hoạt'),
  EthnicGroupItem(index: 44, id: 'mang', name: 'Mảng', primaryInstrument: 'Trống, chiêng & Sáo nứa', notes: 'Nhạc cụ mộc mạc dùng đệm cho múa xòe và các bài dân ca cổ.', regionId: 'tay-bac', family: 'Màng rung', material: 'Gỗ', mood: 'Vui tươi', context: 'Lễ hội'),
  EthnicGroupItem(index: 45, id: 'pa-then', name: 'Pà Thẻn', primaryInstrument: 'Sáo trúc & Kèn lá', notes: 'Đệm cho dân ca; ngoài ra thầy cúng dùng đàn gõ/chũm chọe trong lễ Nhảy lửa.', regionId: 'dong-bac', family: 'Bộ Hơi', material: 'Tre nứa', mood: 'Ma mị', context: 'Nghi lễ'),
  EthnicGroupItem(index: 46, id: 'co-lao', name: 'Cờ Lao', primaryInstrument: 'Kèn sáo thùng', notes: 'Dùng kèm trống (Cu), thanh la (Lồ lồ), não bạt (Choa) và kèn lá.', regionId: 'dong-bac', family: 'Bộ Hơi', material: 'Gỗ', mood: 'Ma mị', context: 'Nghi lễ'),
  EthnicGroupItem(index: 47, id: 'cong', name: 'Cống', primaryInstrument: 'Trống, chiêng & Sáo', notes: 'Sử dụng trong Tết Hoa mào gà, giao thoa nhiều với người Thái và Hà Nhì.', regionId: 'tay-bac', family: 'Màng rung', material: 'Đồng', mood: 'Vui tươi', context: 'Lễ hội'),
  EthnicGroupItem(index: 48, id: 'bo-y', name: 'Bố Y', primaryInstrument: 'Kèn lá & Sáo', notes: 'Cùng đàn nhị và trống nghi lễ, mang nét tương đồng nhóm ngôn ngữ Tày – Thái.', regionId: 'dong-bac', family: 'Bộ Hơi', material: 'Tre nứa', mood: 'Trầm lắng', context: 'Sinh hoạt'),
  EthnicGroupItem(index: 49, id: 'si-la', name: 'Si La', primaryInstrument: 'Đàn nắm (Tứ phè là thu)', notes: 'Nhạc cụ dây truyền thống đi kèm sáo (Lạ pí) trong hát giao duyên.', regionId: 'tay-bac', family: 'Bộ Dây', material: 'Gỗ', mood: 'Trầm lắng', context: 'Sinh hoạt'),
  EthnicGroupItem(index: 50, id: 'pu-peo', name: 'Pu Péo', primaryInstrument: 'Kèn lá / Trống nghi lễ', notes: 'Dân tộc rất ít người, di sản âm nhạc chủ yếu là hát đối đám cưới, ít nhạc cụ riêng.', regionId: 'dong-bac', family: 'Bộ Hơi', material: 'Tre nứa', mood: 'Trầm lắng', context: 'Nghi lễ'),
  EthnicGroupItem(index: 51, id: 'brau', name: 'Brâu', primaryInstrument: 'Chiêng Tha', notes: 'Bộ chiêng cực quý chỉ gồm 2 chiếc (chiêng vợ và chiêng chồng), độc đáo nhất của người Brâu.', regionId: 'tay-nguyen', family: 'Bộ Gõ', material: 'Đồng', mood: 'Hào hùng', context: 'Nghi lễ'),
  EthnicGroupItem(index: 52, id: 'o-du', name: 'Ơ Đu', primaryInstrument: 'Cồng chiêng & Khèn bè', notes: 'Dân tộc ít người nhất, sống xen kẽ và giao thoa văn hóa âm nhạc sâu với người Thái, Khơ-mú.', regionId: 'bac-trung-bo', family: 'Bộ Gõ', material: 'Đồng', mood: 'Trầm lắng', context: 'Lễ hội'),
  EthnicGroupItem(index: 53, id: 'ro-mam', name: 'Rơ-măm', primaryInstrument: 'Cồng chiêng Rơ-măm', notes: 'Thuộc không gian văn hóa cồng chiêng Bắc Tây Nguyên, cùng đàn ống nứa.', regionId: 'tay-nguyen', family: 'Bộ Gõ', material: 'Đồng', mood: 'Hào hùng', context: 'Lễ hội'),
  EthnicGroupItem(index: 54, id: 'ngai', name: 'Ngái', primaryInstrument: 'Trống, thanh la & Kèn nghi lễ', notes: 'Nhóm ngôn ngữ Hán, âm nhạc gần với người Hoa/Sán Dìu, nổi bật nhất là hát dân ca Sơn ca.', regionId: 'dong-bac', family: 'Màng rung', material: 'Đồng', mood: 'Trầm lắng', context: 'Nghi lễ'),
];
