//! Canonical homepage content shared across Web, Mobile, and Windows clients.

use blindspot_core::LocalizedText;
use serde::{Deserialize, Serialize};

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct HeroContent {
    pub eyebrow: LocalizedText,
    pub title: LocalizedText,
    pub subtitle: LocalizedText,
    pub primary_cta: LocalizedText,
    pub secondary_cta: LocalizedText,
    pub placard_note: LocalizedText,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct FamilySummary {
    pub id: String,
    pub vi_name: String,
    pub en_name: String,
    pub hornbostel: String,
    pub examples: LocalizedText,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct RegionSummary {
    pub id: String,
    pub name: LocalizedText,
    pub tradition: LocalizedText,
    pub summary: LocalizedText,
}

#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
pub struct ScaleInterval {
    pub label: String,
    pub ratio: String,
    pub freq_hz: f64,
}

#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
pub struct ScalePreview {
    pub id: String,
    pub name: LocalizedText,
    pub system_note: LocalizedText,
    pub intervals: Vec<ScaleInterval>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct AiWorkflowStep {
    pub number: String,
    pub title: LocalizedText,
    pub body: LocalizedText,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct HeritagePillar {
    pub numeral: String,
    pub title: LocalizedText,
    pub body: LocalizedText,
}

#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
pub struct CanonicalHomepageData {
    pub hero: HeroContent,
    pub families: Vec<FamilySummary>,
    pub regions: Vec<RegionSummary>,
    pub scales: Vec<ScalePreview>,
    pub ai_steps: Vec<AiWorkflowStep>,
    pub heritage_pillars: Vec<HeritagePillar>,
}

/// Returns the canonical bilingual homepage data shared across all platforms.
pub fn canonical_homepage_data() -> CanonicalHomepageData {
    CanonicalHomepageData {
        hero: HeroContent {
            eyebrow: LocalizedText::new(
                "Bảo tàng số & Phòng thí nghiệm Âm học",
                "Digital Museum & Acoustic Laboratory",
            ),
            title: LocalizedText::new(
                "Lắng nghe thanh âm nghìn năm của nhạc cụ dân tộc Việt Nam.",
                "Preserve and explore the living acoustics of Vietnamese traditional instruments.",
            ),
            subtitle: LocalizedText::new(
                "Blindspot kết hợp tư liệu bảo tàng chuẩn xác, mô hình 3D tương tác và phân tích âm học phi-12-TET để lưu giữ di sản âm nhạc truyền thống trên đa nền tảng.",
                "Blindspot unites verified cultural documentation, interactive 3D preservation, and non-12-TET acoustic exploration across Web, mobile, and desktop.",
            ),
            primary_cta: LocalizedText::new("Khám phá Bảo tàng", "Explore the Museum"),
            secondary_cta: LocalizedText::new("Khám phá Thanh âm", "Discover the Sounds"),
            placard_note: LocalizedText::new(
                "Phiên bản Giới thiệu · Dữ liệu lưu trữ song ngữ Việt – Anh",
                "Preview Edition · Bilingual Vietnamese–English Archive",
            ),
        },
        families: vec![
            FamilySummary {
                id: "bo-day".into(),
                vi_name: "Bộ Dây".into(),
                en_name: "Chordophones".into(),
                hornbostel: "31 / 32".into(),
                examples: LocalizedText::new(
                    "Đàn Bầu, Đàn Tranh, Đàn Nguyệt, Đàn Nhị",
                    "Đàn Bầu, Đàn Tranh, Đàn Nguyệt, Đàn Nhị",
                ),
            },
            FamilySummary {
                id: "bo-hoi".into(),
                vi_name: "Bộ Hơi".into(),
                en_name: "Aerophones".into(),
                hornbostel: "41 / 42".into(),
                examples: LocalizedText::new(
                    "Sáo Trúc, Tiêu, Kèn Bầu, Khèn Mông",
                    "Sáo Trúc, Tiêu, Kèn Bầu, Khèn Mông",
                ),
            },
            FamilySummary {
                id: "bo-go".into(),
                vi_name: "Bộ Gõ Tự Thân Vang".into(),
                en_name: "Idiophones".into(),
                hornbostel: "11 / 13".into(),
                examples: LocalizedText::new(
                    "Cồng Chiêng, Đàn Đá, Đàn T’rưng, Song Loan",
                    "Cồng Chiêng, Đàn Đá, Đàn T’rưng, Song Loan",
                ),
            },
            FamilySummary {
                id: "bo-mang".into(),
                vi_name: "Bộ Màng Rung".into(),
                en_name: "Membranophones".into(),
                hornbostel: "21".into(),
                examples: LocalizedText::new(
                    "Trống Cơm, Trống Chầu, Trống Paranưng",
                    "Trống Cơm, Trống Chầu, Trống Paranưng",
                ),
            },
        ],
        regions: vec![
            RegionSummary {
                id: "bac-bo".into(),
                name: LocalizedText::new("Đồng bằng & Trung du Bắc Bộ", "Northern Delta & Midlands"),
                tradition: LocalizedText::new("Chèo, Ca trù, Quan họ, Xẩm", "Chèo, Ca trù, Quan họ, Xẩm"),
                summary: LocalizedText::new(
                    "Nơi phát triển đậm nét đàn Đáy, đàn Bầu, phách và trống chầu trong không gian diễn xướng dân gian.",
                    "Home to Đàn Đáy, Đàn Bầu, bamboo clappers (Phách), and ceremonial drums.",
                ),
            },
            RegionSummary {
                id: "mien-trung".into(),
                name: LocalizedText::new("Trung Bộ & Cố đô Huế", "Central Vietnam & Huế Court"),
                tradition: LocalizedText::new("Nhã nhạc cung đình, Ca Huế", "Nhã nhạc Royal Court & Ca Huế"),
                summary: LocalizedText::new(
                    "Hệ thống biên chung, biên khánh, đàn Tỳ bà, đàn Tam và kèn Bầu mang tính quy chuẩn bác học.",
                    "Scholarly court ensembles featuring bronze bells, stone chimes, Đàn Tỳ bà, and Kèn Bầu.",
                ),
            },
            RegionSummary {
                id: "tay-nguyen".into(),
                name: LocalizedText::new("Tây Nguyên & Trường Sơn", "Central Highlands"),
                tradition: LocalizedText::new("Không gian văn hóa Cồng Chiêng", "Gong Culture & Bamboo Percussion"),
                summary: LocalizedText::new(
                    "Cồng chiêng đồng, đàn T’rưng, K’lông pút và Đàn Đá gắn với lễ hội cộng đồng và tự nhiên.",
                    "Bronze gongs, Đàn T’rưng, K’lông pút, and prehistoric lithophones (Đàn Đá).",
                ),
            },
            RegionSummary {
                id: "nam-bo".into(),
                name: LocalizedText::new("Đồng bằng Sông Cửu Long", "Mekong Delta & Southern"),
                tradition: LocalizedText::new("Đờn ca tài tử & Cải lương", "Đờn ca tài tử & Cải lương"),
                summary: LocalizedText::new(
                    "Tứ tuyệt tài tử với Đàn Kìm, Đàn Tranh, Đàn Cò, Song Loan và kỹ thuật rung nhấn đặc trưng.",
                    "Chamber ensembles led by Đàn Kìm, Đàn Tranh, Đàn Cò, and Song Loan with expressive ornamentation.",
                ),
            },
        ],
        scales: vec![
            ScalePreview {
                id: "hoi-bac".into(),
                name: LocalizedText::new("Điệu Bắc (Hơi Bắc)", "Bắc Mode (Hơi Bắc)"),
                system_note: LocalizedText::new(
                    "Thang âm ngũ cung sáng, trang trọng; cao độ thực tế có độ lệch vi cung tùy vùng và hơi.",
                    "Bright pentatonic framework; actual intonation varies regionally beyond strict 12-TET.",
                ),
                intervals: vec![
                    ScaleInterval { label: "Hò".into(), ratio: "1:1".into(), freq_hz: 220.0 },
                    ScaleInterval { label: "Xự".into(), ratio: "9:8".into(), freq_hz: 247.5 },
                    ScaleInterval { label: "Xang".into(), ratio: "4:3".into(), freq_hz: 293.3 },
                    ScaleInterval { label: "Xê".into(), ratio: "3:2".into(), freq_hz: 330.0 },
                    ScaleInterval { label: "Cống".into(), ratio: "5:3".into(), freq_hz: 366.7 },
                ],
            },
            ScalePreview {
                id: "hoi-nam".into(),
                name: LocalizedText::new("Điệu Nam (Hơi Nam)", "Nam Mode (Hơi Nam)"),
                system_note: LocalizedText::new(
                    "Sắc thái trầm lắng, tự sự; nổi bật với quãng 3 non và kỹ thuật rung nhấn (non-12-TET).",
                    "Lyrical, introspective mode characterized by neutral thirds and expressive pitch bending.",
                ),
                intervals: vec![
                    ScaleInterval { label: "Hò".into(), ratio: "1:1".into(), freq_hz: 220.0 },
                    ScaleInterval { label: "Xự (non)".into(), ratio: "11:10".into(), freq_hz: 242.0 },
                    ScaleInterval { label: "Xang".into(), ratio: "4:3".into(), freq_hz: 293.3 },
                    ScaleInterval { label: "Xê".into(), ratio: "3:2".into(), freq_hz: 330.0 },
                    ScaleInterval { label: "Phan".into(), ratio: "16:9".into(), freq_hz: 391.1 },
                ],
            },
            ScalePreview {
                id: "dan-bau-harmonics".into(),
                name: LocalizedText::new("Chuỗi Bồi Âm Đàn Bầu", "Đàn Bầu Harmonic Series"),
                system_note: LocalizedText::new(
                    "Các điểm gảy tự nhiên trên dây buông (1/2, 1/3, 1/4, 1/5, 1/6 chiều dài dây).",
                    "Natural nodal points along the open string (1/2, 1/3, 1/4, 1/5, 1/6 string length).",
                ),
                intervals: vec![
                    ScaleInterval { label: "f₀ (Nền)".into(), ratio: "1:1".into(), freq_hz: 146.8 },
                    ScaleInterval { label: "f₂ (1/2)".into(), ratio: "2:1".into(), freq_hz: 293.7 },
                    ScaleInterval { label: "f₃ (1/3)".into(), ratio: "3:1".into(), freq_hz: 440.5 },
                    ScaleInterval { label: "f₄ (1/4)".into(), ratio: "4:1".into(), freq_hz: 587.3 },
                    ScaleInterval { label: "f₅ (1/5)".into(), ratio: "5:1".into(), freq_hz: 734.2 },
                ],
            },
        ],
        ai_steps: vec![
            AiWorkflowStep {
                number: "01".into(),
                title: LocalizedText::new("Ghi âm hoặc tải tệp âm thanh", "Record or Upload Audio"),
                body: LocalizedText::new(
                    "Nhận diện một nhạc cụ độc tấu từ đoạn thu thực địa hoặc phòng tập.",
                    "Identify a single traditional instrument from a field or studio recording.",
                ),
            },
            AiWorkflowStep {
                number: "02".into(),
                title: LocalizedText::new("Trích xuất đặc trưng âm học", "Acoustic Feature Extraction"),
                body: LocalizedText::new(
                    "Phân tích âm sắc, đường bao biên độ và chuỗi bồi âm đặc trưng.",
                    "Analyze timbre, attack envelope, and characteristic harmonic profiles.",
                ),
            },
            AiWorkflowStep {
                number: "03".into(),
                title: LocalizedText::new("Dự đoán kèm mức độ tin cậy", "Prediction & Honest Uncertainty"),
                body: LocalizedText::new(
                    "Hiển thị tên tiếng Việt – tiếng Anh, độ tin cậy và liên kết tới hồ sơ Bảo tàng. Nếu độ tin cậy thấp, hệ thống thông báo không chắc chắn thay vì đoán bừa.",
                    "Returns Vietnamese & English names, confidence level, and Museum link—explicitly reporting uncertainty when confidence is insufficient.",
                ),
            },
        ],
        heritage_pillars: vec![
            HeritagePillar {
                numeral: "I".into(),
                title: LocalizedText::new("Nguồn trích dẫn minh bạch", "Traceable Cultural Sources"),
                body: LocalizedText::new(
                    "Mọi thông tin về nguồn gốc, vật liệu chế tác và cộng đồng dân tộc đều gắn trạng thái kiểm chứng và thư mục tham khảo rõ ràng.",
                    "Every historical or cultural entry tracks bibliographic citations and verification status rather than unverified summaries.",
                ),
            },
            HeritagePillar {
                numeral: "II".into(),
                title: LocalizedText::new("Phân biệt âm thanh thực địa", "Authentic vs. Synthesized Audio"),
                body: LocalizedText::new(
                    "Hệ thống phân tách rạch ròi bản thu nghệ nhân thực địa với mô phỏng tổng hợp để giữ trọn giá trị tư liệu.",
                    "Field recordings by traditional artisans are explicitly distinguished from synthesized acoustic demonstrations.",
                ),
            },
            HeritagePillar {
                numeral: "III".into(),
                title: LocalizedText::new("Ngoại tuyến & Đồng bộ cục bộ", "Offline-First & Local Sync Ready"),
                body: LocalizedText::new(
                    "Kiến trúc lõi Rust + SQLite cho phép lưu trữ siêu dữ liệu cốt lõi ngoại tuyến và chia sẻ trực tiếp qua Wi-Fi LAN / Bluetooth không cần tài khoản.",
                    "A shared Rust + SQLite core keeps core metadata offline-ready, with planned account-free device-to-device sync over Wi-Fi LAN and Bluetooth.",
                ),
            },
        ],
    }
}
