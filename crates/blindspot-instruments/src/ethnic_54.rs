//! Complete 54 Ethnic Groups of Vietnam and Many-to-Many traditional instrument links.
//!
//! Ethnomusicological design: `EthnicGroup` <-> `Instrument` is strictly Many-to-Many
//! (`is_primary = true` marks the primary representative instrument while allowing
//! shared instruments such as Đàn tính, Cồng chiêng, and Khèn bè across communities).

use serde::{Deserialize, Serialize};

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct EthnicGroupRecord {
    pub index: u8,
    pub id: &'static str,
    pub name: &'static str,
    pub primary_instrument: &'static str,
    pub notes: &'static str,
    pub region_id: &'static str,
    pub family: &'static str,
    pub material: &'static str,
    pub mood: &'static str,
    pub context: &'static str,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct EthnicInstrumentLink {
    pub ethnic_id: &'static str,
    pub instrument_name: &'static str,
    pub is_primary: bool,
    pub cultural_note: &'static str,
}

/// Returns all 54 officially recognized ethnic groups of Vietnam with representative instruments.
pub fn all_54_ethnic_groups() -> Vec<EthnicGroupRecord> {
    vec![
        EthnicGroupRecord { index: 1, id: "kinh", name: "Kinh (Việt)", primary_instrument: "Đàn bầu (Độc huyền cầm)", notes: "Kho nhạc cụ rất phong phú: đàn tranh, đàn nguyệt, đàn đáy, sáo trúc, trống đồng.", region_id: "dong-bang-bac-bo", family: "bo-day", material: "go", mood: "tram-lang", context: "sinh-hoat" },
        EthnicGroupRecord { index: 2, id: "tay", name: "Tày", primary_instrument: "Đàn tính (Tính tẩu)", notes: "Gắn liền với diễn xướng Hát Then, dùng chung với chùm xóc nhạc.", region_id: "dong-bac", family: "bo-day", material: "go", mood: "tram-lang", context: "nghi-le" },
        EthnicGroupRecord { index: 3, id: "thai", name: "Thái", primary_instrument: "Khèn bè", notes: "Nổi tiếng cùng sáo Pí pặp, đàn Tính tẩu và trống, chiêng múa xòe.", region_id: "tay-bac", family: "bo-hoi", material: "tre-nua", mood: "vui-tuoi", context: "le-hoi" },
        EthnicGroupRecord { index: 4, id: "muong", name: "Mường", primary_instrument: "Cồng chiêng Mường", notes: "Bộ 12 chiếc (4 chiêng Tlé, 4 chiêng Bồng, 4 chiêng Dàm), cùng trống đồng.", region_id: "tay-bac", family: "bo-go", material: "dong", mood: "hao-hung", context: "le-hoi" },
        EthnicGroupRecord { index: 5, id: "hoa", name: "Hoa", primary_instrument: "Đàn tỳ bà / Đàn nhị hồ", notes: "Phổ biến trong nhạc lễ và nhạc tuồng, cùng trống đại, chũm chọe múa lân.", region_id: "dong-nam-bo", family: "bo-day", material: "go", mood: "vui-tuoi", context: "le-hoi" },
        EthnicGroupRecord { index: 6, id: "kho-me", name: "Khơ-me", primary_instrument: "Đàn thuyền Rô-niết (Roneat)", notes: "Thuộc dàn nhạc Ngũ âm (Pinpeat) đặc trưng trong lễ hội chùa Khơ-me.", region_id: "dong-bang-scl", family: "bo-go", material: "go", mood: "vui-tuoi", context: "nghi-le" },
        EthnicGroupRecord { index: 7, id: "nung", name: "Nùng", primary_instrument: "Đàn tính (Tính tẩu)", notes: "Dùng chung với người Tày trong Hát Then, cùng sáo và nhị.", region_id: "dong-bac", family: "bo-day", material: "go", mood: "tram-lang", context: "nghi-le" },
        EthnicGroupRecord { index: 8, id: "mong", name: "Mông (H'Mông)", primary_instrument: "Khèn Mông (Khềnh)", notes: "Vừa thổi vừa múa; ngoài ra có đàn môi (Giàng) và sáo Mông rất đặc trưng.", region_id: "tay-bac", family: "bo-hoi", material: "tre-nua", mood: "hao-hung", context: "le-hoi" },
        EthnicGroupRecord { index: 9, id: "dao", name: "Dao", primary_instrument: "Kèn Pí lè", notes: "Nhạc cụ chủ đạo trong lễ cưới và lễ Cấp sắc, đi kèm trống, thanh la, chuông lắc.", region_id: "dong-bac", family: "bo-hoi", material: "go", mood: "ma-mi", context: "nghi-le" },
        EthnicGroupRecord { index: 10, id: "gia-rai", name: "Gia-rai", primary_instrument: "Đàn T'rưng", notes: "Nổi tiếng cùng đàn K'lông pút, đàn Goong và dàn cồng chiêng Gia-rai.", region_id: "tay-nguyen", family: "bo-go", material: "tre-nua", mood: "vui-tuoi", context: "sinh-hoat" },
        EthnicGroupRecord { index: 11, id: "e-de", name: "Ê-đê", primary_instrument: "Đing năm (Kèn bầu 6 ống)", notes: "Gắn với sử thi và lễ hội, cùng chiêng Knah, trống H'gơr, đàn Goong.", region_id: "tay-nguyen", family: "bo-hoi", material: "tre-nua", mood: "tram-lang", context: "le-hoi" },
        EthnicGroupRecord { index: 12, id: "ba-na", name: "Ba-na", primary_instrument: "Đàn K'lông pút", notes: "Nhạc cụ vỗ tay đẩy hơi qua ống nứa, cùng đàn T'rưng và cồng chiêng.", region_id: "tay-nguyen", family: "bo-hoi", material: "tre-nua", mood: "vui-tuoi", context: "sinh-hoat" },
        EthnicGroupRecord { index: 13, id: "san-chay", name: "Sán Chay", primary_instrument: "Trống tang sành (Trống đất)", notes: "Đi kèm khèn ống tre, thanh la trong điệu múa cầu mùa Tắc xình.", region_id: "dong-bac", family: "bo-mang", material: "da", mood: "vui-tuoi", context: "le-hoi" },
        EthnicGroupRecord { index: 14, id: "cham", name: "Chăm", primary_instrument: "Trống Ghi-năng (Ginăng)", notes: "Hợp tấu bộ ba bất di bất dịch cùng trống Paranưng và kèn Saranai; có thêm đàn Kanhi.", region_id: "nam-trung-bo", family: "bo-mang", material: "go", mood: "hao-hung", context: "nghi-le" },
        EthnicGroupRecord { index: 15, id: "xo-dang", name: "Xơ-đăng", primary_instrument: "Đàn K'lông pút / Cồng chiêng", notes: "Dùng chung không gian nhạc cụ tre nứa và cồng chiêng Bắc Tây Nguyên.", region_id: "tay-nguyen", family: "bo-go", material: "tre-nua", mood: "hao-hung", context: "le-hoi" },
        EthnicGroupRecord { index: 16, id: "san-diu", name: "Sán Dìu", primary_instrument: "Tù và (Sừng trâu)", notes: "Dùng trong nghi lễ cùng trống, thanh la; mạnh nhất về hát dân ca Soọng cô.", region_id: "dong-bac", family: "bo-hoi", material: "go", mood: "ma-mi", context: "nghi-le" },
        EthnicGroupRecord { index: 17, id: "hre", name: "Hrê", primary_instrument: "Đàn Vơ-roát", notes: "Đàn dây đặc trưng, cùng sáo Ta-lía, đàn Rơ-đong và bộ chiêng 3 chiếc.", region_id: "nam-trung-bo", family: "bo-day", material: "tre-nua", mood: "tram-lang", context: "sinh-hoat" },
        EthnicGroupRecord { index: 18, id: "co-ho", name: "Cơ-ho", primary_instrument: "Kèn M'buốt (Kèn bầu 6 ống)", notes: "Nhạc cụ hơi tiêu biểu cùng bộ chiêng 6 chiếc.", region_id: "tay-nguyen", family: "bo-hoi", material: "tre-nua", mood: "tram-lang", context: "le-hoi" },
        EthnicGroupRecord { index: 19, id: "ra-glai", name: "Ra-glai", primary_instrument: "Đàn Chapi", notes: "Đàn ống tre độc đáo, cùng bộ chiêng bằng Mã la và đàn đá.", region_id: "nam-trung-bo", family: "bo-day", material: "tre-nua", mood: "tram-lang", context: "sinh-hoat" },
        EthnicGroupRecord { index: 20, id: "mnong", name: "Mnông", primary_instrument: "Đàn đá", notes: "Gắn với các bộ đàn đá cổ phát hiện tại Đắk Nông, cùng cồng chiêng và kèn M'buốt.", region_id: "tay-nguyen", family: "bo-go", material: "da", mood: "ma-mi", context: "nghi-le" },
        EthnicGroupRecord { index: 21, id: "tho", name: "Thổ", primary_instrument: "Đuống (Chạm đuống)", notes: "Dùng chày gõ vào cối gỗ tạo tiết tấu tập thể, cùng cồng chiêng và trống.", region_id: "bac-trung-bo", family: "bo-go", material: "go", mood: "vui-tuoi", context: "le-hoi" },
        EthnicGroupRecord { index: 22, id: "xtieng", name: "Xtiêng", primary_instrument: "Bộ chiêng 6 chiếc (Cồng chiêng)", notes: "Dùng trong lễ hội đâm trâu, mừng lúa mới, cùng kèn bầu M'buốt.", region_id: "dong-nam-bo", family: "bo-go", material: "dong", mood: "hao-hung", context: "le-hoi" },
        EthnicGroupRecord { index: 23, id: "kho-mu", name: "Khơ-mú", primary_instrument: "Tăng-bu", notes: "Ống nứa gõ nhịp giữ phách, đi kèm khèn bè, sáo tót và đàn môi.", region_id: "tay-bac", family: "bo-go", material: "tre-nua", mood: "vui-tuoi", context: "le-hoi" },
        EthnicGroupRecord { index: 24, id: "bru-van-kieu", name: "Bru - Vân Kiều", primary_instrument: "Đàn Ta-lư", notes: "Đàn 2 dây gảy, cùng đàn A-chưng, khèn Khơ-lui và sáo Sui.", region_id: "bac-trung-bo", family: "bo-day", material: "go", mood: "tram-lang", context: "sinh-hoat" },
        EthnicGroupRecord { index: 25, id: "giay", name: "Giáy", primary_instrument: "Sáo ngang / Sáo lưỡi", notes: "Thường buộc dây vải đỏ cầu may, cùng sáo lá và kèn Pí lè.", region_id: "tay-bac", family: "bo-hoi", material: "tre-nua", mood: "vui-tuoi", context: "sinh-hoat" },
        EthnicGroupRecord { index: 26, id: "co-tu", name: "Cơ-tu", primary_instrument: "Đàn Bró", notes: "Đàn ống nứa có bầu cộng hưởng, cùng chiêng, sáo A'luốt, đàn môi Abel.", region_id: "nam-trung-bo", family: "bo-day", material: "tre-nua", mood: "tram-lang", context: "sinh-hoat" },
        EthnicGroupRecord { index: 27, id: "gie-trieng", name: "Gié - Triêng", primary_instrument: "Đing-tút", notes: "Bộ ống nứa thổi theo dàn nhiều người, cùng cồng chiêng.", region_id: "tay-nguyen", family: "bo-hoi", material: "tre-nua", mood: "vui-tuoi", context: "le-hoi" },
        EthnicGroupRecord { index: 28, id: "ma", name: "Mạ", primary_instrument: "Cồng chiêng Mạ (Bộ 6 chiếc)", notes: "Dùng trong nghi lễ nông nghiệp, cùng kèn bầu M'buốt.", region_id: "tay-nguyen", family: "bo-go", material: "dong", mood: "hao-hung", context: "nghi-le" },
        EthnicGroupRecord { index: 29, id: "co", name: "Co", primary_instrument: "Chiêng Co", notes: "Nổi tiếng với nghệ thuật \"đấu chiêng\", cùng đàn Bro và trống.", region_id: "nam-trung-bo", family: "bo-go", material: "dong", mood: "hao-hung", context: "le-hoi" },
        EthnicGroupRecord { index: 30, id: "ta-oi", name: "Tà-ôi", primary_instrument: "Khèn Khơ-lui", notes: "Cùng đàn môi A-bel, cồng chiêng và trống.", region_id: "bac-trung-bo", family: "bo-hoi", material: "tre-nua", mood: "tram-lang", context: "le-hoi" },
        EthnicGroupRecord { index: 31, id: "cho-ro", name: "Chơ-ro", primary_instrument: "Đàn tre Goong Cla", notes: "Đàn ống tre tự tạo dây từ vỏ tre, cùng bộ chiêng 7 chiếc.", region_id: "dong-nam-bo", family: "bo-day", material: "tre-nua", mood: "tram-lang", context: "sinh-hoat" },
        EthnicGroupRecord { index: 32, id: "khang", name: "Kháng", primary_instrument: "Tăng-bu / Cồng chiêng", notes: "Dùng trong lễ Tạ ơn (Pang Phoóng), giao thoa với người Thái và Khơ-mú.", region_id: "tay-bac", family: "bo-go", material: "tre-nua", mood: "vui-tuoi", context: "nghi-le" },
        EthnicGroupRecord { index: 33, id: "xinh-mun", name: "Xinh-mun", primary_instrument: "Khèn bè / Tăng-bu", notes: "Giao thoa sâu sắc với kho nhạc cụ của người Thái và Khơ-mú tại Tây Bắc.", region_id: "tay-bac", family: "bo-hoi", material: "tre-nua", mood: "vui-tuoi", context: "le-hoi" },
        EthnicGroupRecord { index: 34, id: "ha-nhi", name: "Hà Nhì", primary_instrument: "Đàn Hó Tơ (Đàn tròn)", notes: "Đàn dây gảy đệm cho dân ca và múa Tết, cùng nhị và sáo dọc.", region_id: "tay-bac", family: "bo-day", material: "go", mood: "vui-tuoi", context: "le-hoi" },
        EthnicGroupRecord { index: 35, id: "chu-ru", name: "Chu-ru", primary_instrument: "Kèn bầu Rơ-kel", notes: "Kèn 6 ống nứa cắm vào quả bầu khô, cùng trống và chiêng.", region_id: "tay-nguyen", family: "bo-hoi", material: "tre-nua", mood: "tram-lang", context: "le-hoi" },
        EthnicGroupRecord { index: 36, id: "lao", name: "Lào", primary_instrument: "Khèn Lào", notes: "Khèn bè 14–16 ống đặc trưng, cùng trống và chũm chọe.", region_id: "tay-bac", family: "bo-hoi", material: "tre-nua", mood: "vui-tuoi", context: "le-hoi" },
        EthnicGroupRecord { index: 37, id: "la-chi", name: "La Chí", primary_instrument: "Trống & Thanh la nghi lễ", notes: "Chủ yếu dùng trong lễ hội Khu Cù Tê, cùng đàn môi; mạnh về dân ca.", region_id: "dong-bac", family: "bo-mang", material: "dong", mood: "ma-mi", context: "nghi-le" },
        EthnicGroupRecord { index: 38, id: "la-ha", name: "La Ha", primary_instrument: "Trống & Chiêng (Lễ Pang A)", notes: "Phục vụ tín ngưỡng tâm linh, kết hợp sáo và khèn bè (giao thoa với người Thái).", region_id: "tay-bac", family: "bo-mang", material: "dong", mood: "ma-mi", context: "nghi-le" },
        EthnicGroupRecord { index: 39, id: "phu-la", name: "Phù Lá", primary_instrument: "Sáo Cúc kẹ (Sáo mũi)", notes: "Thổi bằng hơi mũi rất độc đáo của nhóm Phù Lá (Xa Phó).", region_id: "tay-bac", family: "bo-hoi", material: "tre-nua", mood: "ma-mi", context: "sinh-hoat" },
        EthnicGroupRecord { index: 40, id: "la-hu", name: "La Hủ", primary_instrument: "Đàn tre / Khèn bầu", notes: "Dùng cùng sáo trúc trong sinh hoạt cộng đồng và giao duyên.", region_id: "tay-bac", family: "bo-day", material: "tre-nua", mood: "tram-lang", context: "sinh-hoat" },
        EthnicGroupRecord { index: 41, id: "lu", name: "Lự", primary_instrument: "Sáo Pí / Đàn tính", notes: "Thuộc nhóm ngôn ngữ Tày – Thái, cùng trống và chiêng trong lễ hội.", region_id: "tay-bac", family: "bo-hoi", material: "tre-nua", mood: "vui-tuoi", context: "le-hoi" },
        EthnicGroupRecord { index: 42, id: "lo-lo", name: "Lô Lô", primary_instrument: "Trống đồng Lô Lô", notes: "Di sản đặc trưng bậc nhất, luôn được đánh theo cặp trống đực – trống cái.", region_id: "dong-bac", family: "bo-go", material: "dong", mood: "hao-hung", context: "nghi-le" },
        EthnicGroupRecord { index: 43, id: "chut", name: "Chứt", primary_instrument: "Đàn ống", notes: "Đàn làm từ ống nứa có 2 dây, kéo bằng thanh nứa, gắn với tục chỉ kéo cho chồng nghe.", region_id: "bac-trung-bo", family: "bo-day", material: "tre-nua", mood: "tram-lang", context: "sinh-hoat" },
        EthnicGroupRecord { index: 44, id: "mang", name: "Mảng", primary_instrument: "Trống, chiêng & Sáo nứa", notes: "Nhạc cụ mộc mạc dùng đệm cho múa xòe và các bài dân ca cổ.", region_id: "tay-bac", family: "bo-mang", material: "go", mood: "vui-tuoi", context: "le-hoi" },
        EthnicGroupRecord { index: 45, id: "pa-then", name: "Pà Thẻn", primary_instrument: "Sáo trúc & Kèn lá", notes: "Đệm cho dân ca; ngoài ra thầy cúng dùng đàn gõ/chũm chọe trong lễ Nhảy lửa.", region_id: "dong-bac", family: "bo-hoi", material: "tre-nua", mood: "ma-mi", context: "nghi-le" },
        EthnicGroupRecord { index: 46, id: "co-lao", name: "Cờ Lao", primary_instrument: "Kèn sáo thùng", notes: "Dùng kèm trống (Cu), thanh la (Lồ lồ), não bạt (Choa) và kèn lá.", region_id: "dong-bac", family: "bo-hoi", material: "go", mood: "ma-mi", context: "nghi-le" },
        EthnicGroupRecord { index: 47, id: "cong", name: "Cống", primary_instrument: "Trống, chiêng & Sáo", notes: "Sử dụng trong Tết Hoa mào gà, giao thoa nhiều với người Thái và Hà Nhì.", region_id: "tay-bac", family: "bo-mang", material: "dong", mood: "vui-tuoi", context: "le-hoi" },
        EthnicGroupRecord { index: 48, id: "bo-y", name: "Bố Y", primary_instrument: "Kèn lá & Sáo", notes: "Cùng đàn nhị và trống nghi lễ, mang nét tương đồng nhóm ngôn ngữ Tày – Thái.", region_id: "dong-bac", family: "bo-hoi", material: "tre-nua", mood: "tram-lang", context: "sinh-hoat" },
        EthnicGroupRecord { index: 49, id: "si-la", name: "Si La", primary_instrument: "Đàn nắm (Tứ phè là thu)", notes: "Nhạc cụ dây truyền thống đi kèm sáo (Lạ pí) trong hát giao duyên.", region_id: "tay-bac", family: "bo-day", material: "go", mood: "tram-lang", context: "sinh-hoat" },
        EthnicGroupRecord { index: 50, id: "pu-peo", name: "Pu Péo", primary_instrument: "Kèn lá / Trống nghi lễ", notes: "Dân tộc rất ít người, di sản âm nhạc chủ yếu là hát đối đám cưới, ít nhạc cụ riêng.", region_id: "dong-bac", family: "bo-hoi", material: "tre-nua", mood: "tram-lang", context: "nghi-le" },
        EthnicGroupRecord { index: 51, id: "brau", name: "Brâu", primary_instrument: "Chiêng Tha", notes: "Bộ chiêng cực quý chỉ gồm 2 chiếc (chiêng vợ và chiêng chồng), độc đáo nhất của người Brâu.", region_id: "tay-nguyen", family: "bo-go", material: "dong", mood: "hao-hung", context: "nghi-le" },
        EthnicGroupRecord { index: 52, id: "o-du", name: "Ơ Đu", primary_instrument: "Cồng chiêng & Khèn bè", notes: "Dân tộc ít người nhất, sống xen kẽ và giao thoa văn hóa âm nhạc sâu với người Thái, Khơ-mú.", region_id: "bac-trung-bo", family: "bo-go", material: "dong", mood: "tram-lang", context: "le-hoi" },
        EthnicGroupRecord { index: 53, id: "ro-mam", name: "Rơ-măm", primary_instrument: "Cồng chiêng Rơ-măm", notes: "Thuộc không gian văn hóa cồng chiêng Bắc Tây Nguyên, cùng đàn ống nứa.", region_id: "tay-nguyen", family: "bo-go", material: "dong", mood: "hao-hung", context: "le-hoi" },
        EthnicGroupRecord { index: 54, id: "ngai", name: "Ngái", primary_instrument: "Trống, thanh la & Kèn nghi lễ", notes: "Nhóm ngôn ngữ Hán, âm nhạc gần với người Hoa/Sán Dìu, nổi bật nhất là hát dân ca Sơn ca.", region_id: "dong-bac", family: "bo-mang", material: "dong", mood: "tram-lang", context: "nghi-le" },
    ]
}

/// Builds the Many-to-Many bridge links for all 54 ethnic groups.
pub fn many_to_many_links() -> Vec<EthnicInstrumentLink> {
    all_54_ethnic_groups()
        .into_iter()
        .map(|g| EthnicInstrumentLink {
            ethnic_id: g.id,
            instrument_name: g.primary_instrument,
            is_primary: true,
            cultural_note: g.notes,
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn contains_all_54_ethnic_groups_with_unique_ids() {
        let groups = all_54_ethnic_groups();
        assert_eq!(groups.len(), 54);
        let mut ids = std::collections::HashSet::new();
        for (i, g) in groups.iter().enumerate() {
            assert_eq!(g.index as usize, i + 1);
            assert!(ids.insert(g.id), "duplicate id: {}", g.id);
            assert!(!g.primary_instrument.is_empty());
        }
        assert_eq!(many_to_many_links().len(), 54);
    }
}
