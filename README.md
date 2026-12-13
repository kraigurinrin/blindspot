# Blindspot — Bảo tàng Nhạc cụ Dân tộc Việt Nam

**Blindspot** là nền tảng bảo tồn số và phòng thí nghiệm âm học đa nền tảng dành riêng cho **nhạc cụ dân tộc Việt Nam** (*Vietnamese Traditional Musical Instruments*).

Dự án kết hợp tư liệu dân tộc nhạc học chuẩn xác (quan hệ Nhiều–Nhiều cho **54 dân tộc Việt Nam**), bản đồ ghép gỗ tương tác 63 tỉnh thành, trình xem cấu tạo 3D/360°, bản thu âm thật, phòng thử nhạc cụ ảo và bàn phối nhạc nhanh.

---

## Kiến trúc đa nền tảng

| Nền tảng | Công nghệ | Thư mục | Vai trò |
|---|---|---|---|
| **Web** | SvelteKit + TypeScript + Web Audio | [`apps/web/`](apps/web) | Trang chủ bảo tàng, Bản đồ Âm thanh, 3D Inspector, Virtual Studio, Beatmaker, Quiz & Hộ chiếu Văn hóa |
| **Android & iOS** | Flutter + Rust (FRB) | [`apps/mobile/`](apps/mobile) | Ứng dụng di động dùng lõi Rust qua `flutter_rust_bridge` |
| **Windows** | Native Rust + Slint | [`apps/windows/`](apps/windows) | Ứng dụng desktop native tiêu thụ trực tiếp các crate Rust dùng chung |
| **Shared Core** | Rust Workspace | [`crates/`](crates) | Domain models, dữ liệu 54 dân tộc, kiểm định song ngữ Việt–Anh (`blindspot-core`, `blindspot-instruments`, `blindspot-ffi`) |

---

## Tính năng & Nội dung chính

1. **Giới thiệu Nhạc cụ Tiêu biểu & Thư viện 54 Dân tộc**
   - Hồ sơ song ngữ Việt–Anh chi tiết (Nguồn gốc & Xuất xứ, Dân tộc, Vùng/Tỉnh phổ biến, Giới thiệu chuyên sâu) cho **Đàn bầu, Đàn tranh, Đàn tính, Khèn Mông, Cồng chiêng Tây Nguyên, Đàn T'rưng**.
   - Bảng tra cứu **54 dân tộc Việt Nam** theo mô hình **Nhiều–Nhiều (Many-to-Many)** kèm bộ lọc theo vùng miền, họ nhạc cụ, chất liệu, cảm xúc và ngữ cảnh sử dụng.
2. **Bản đồ Âm thanh Việt Nam (Interactive Wooden Mosaic Map)**
   - Bản đồ ghép gỗ địa lý 63 tỉnh thành liên kết 8 vùng văn hóa âm thanh; chạm vào từng tỉnh hoặc vùng để nghe thanh âm bản địa và đóng dấu Hộ chiếu Văn hóa.
3. **Trình xem 3D / 360° & Âm thanh Thu thật**
   - Xoay 360°, phóng to, bấm trực tiếp vào từng bộ phận (hotspot) để xem chú thích và nghe âm thanh bộ phận đó.
   - Phát **26 bản thu âm thật** đã chuẩn hóa âm lượng (`-16 LUFS`) cùng Waveform Player, Playlist cá nhân và nút chuyển **Bản gốc Truyền thống ↔ Bản phối Hiện đại**.
4. **Phòng thử Nhạc cụ ảo, Mini Beatmaker & AI**
   - Chơi trực tiếp Đàn bầu (có thanh uốn cần), Đàn tranh, Đàn T'rưng, Cồng chiêng bằng chuột/cảm ứng hoặc phím `A–K`.
   - Bàn phối nhạc 16-step kết hợp nhịp Lo-fi / Hip-hop / EDM và **xuất file WAV**.
   - Nhận diện âm thanh AI thử nghiệm trực tiếp từ file `.wav` / `.mp3`.
5. **Gamification & Học nhanh**
   - Trò chơi **Nghe âm đoán nhạc cụ** (Audio Quiz + Bảng xếp hạng tuần), **Hộ chiếu Văn hóa** (6 huy hiệu vùng miền) và các bài **Micro-learning** 3–5 phút.

---

## Chạy và kiểm tra cục bộ

### Web (`apps/web`)
```bash
cd apps/web
npm ci
npm run check
npm run dev
```

### Shared Rust Core & Windows (`crates/`, `apps/windows`)
```bash
cargo fmt --check
cargo check --workspace
cargo test --workspace
```

### Android & iOS (`apps/mobile`)
```bash
cd apps/mobile
flutter pub get
flutter test
```

---

## Tài liệu tham khảo

- [ARCHITECTURE.md](ARCHITECTURE.md) — Kiến trúc tổng thể & hợp đồng dữ liệu đa nền tảng
- [DESIGN.md](DESIGN.md) — Hệ thống thiết kế (Cream `#FBF5E7` / Coffee `#3D2800` / Ink `#000000` · `Space Grotesk` & `Inter`)
- [docs/BUILD_AND_RELEASE.md](docs/BUILD_AND_RELEASE.md) — Hướng dẫn build & phát hành CI/CD
- [docs/ASSET_CONTRACT.md](docs/ASSET_CONTRACT.md) — Quy ước đường dẫn drop-in asset âm thanh & mô hình 3D
- [apps/web/static/assets/ATTRIBUTION.md](apps/web/static/assets/ATTRIBUTION.md) — Nguồn gốc & ghi nhận các bản thu âm thật

---

## Contributors

- [@kraigurinrin](https://github.com/kraigurinrin) (Nguyen Anh) — 54-ethnic library, wooden sound map, studio, quiz, and real audio assets
