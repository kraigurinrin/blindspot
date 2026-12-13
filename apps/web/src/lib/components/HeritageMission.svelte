<script lang="ts">
  import { locale } from '$lib/i18n/store';
</script>

<section id="heritage" class="section alt-surface">
  <div class="container">
    <div class="heritage-header">
      <p class="eyebrow">{$locale === 'vi' ? 'Chuẩn mực Tư liệu & Bảo tồn' : 'Preservation & Provenance'}</p>
      <h2 class="serif-heading section-title">
        {$locale === 'vi'
          ? 'Tôn trọng sự thật lịch sử, nghệ nhân và bản địa'
          : 'Grounded in Verified Sources, Artisans, and Local Access'}
      </h2>
    </div>

    <div class="pillars-grid">
      <div class="pillar">
        <span class="pillar-index">I</span>
        <h3 class="serif-heading pillar-title">
          {$locale === 'vi' ? 'Nguồn trích dẫn minh bạch' : 'Traceable Cultural Sources'}
        </h3>
        <p>
          {$locale === 'vi'
            ? 'Mọi thông tin về nguồn gốc, vật liệu chế tác và cộng đồng dân tộc đều gắn trạng thái kiểm chứng và thư mục tham khảo rõ ràng.'
            : 'Every historical or cultural entry tracks bibliographic citations and verification status rather than unverified summaries.'}
        </p>
      </div>

      <div class="pillar">
        <span class="pillar-index">II</span>
        <h3 class="serif-heading pillar-title">
          {$locale === 'vi' ? 'Phân biệt âm thanh thực địa' : 'Authentic vs. Synthesized Audio'}
        </h3>
        <p>
          {$locale === 'vi'
            ? 'Hệ thống phân tách rạch ròi bản thu nghệ nhân thực địa với mô phỏng tổng hợp để giữ trọn giá trị tư liệu.'
            : 'Field recordings by traditional artisans are explicitly distinguished from synthesized acoustic demonstrations.'}
        </p>
      </div>

      <div class="pillar">
        <span class="pillar-index">III</span>
        <h3 class="serif-heading pillar-title">
          {$locale === 'vi' ? 'Ngoại tuyến & Đồng bộ cục bộ' : 'Offline-First & Local Sync Ready'}
        </h3>
        <p>
          {$locale === 'vi'
            ? 'Kiến trúc lõi Rust + SQLite cho phép lưu trữ siêu dữ liệu cốt lõi ngoại tuyến và chia sẻ trực tiếp qua Wi-Fi LAN / Bluetooth không cần tài khoản.'
            : 'A shared Rust + SQLite core keeps core metadata offline-ready, with planned account-free device-to-device sync over Wi-Fi LAN and Bluetooth.'}
        </p>
      </div>
    </div>
  </div>
</section>

<style>
  .section {
    padding-block: var(--section-py);
    border-bottom: 1px solid var(--border-hairline);
  }

  .alt-surface {
    background-color: var(--bg-linen);
  }

  .heritage-header {
    max-width: 46rem;
    margin-bottom: 2.5rem;
  }

  .section-title {
    font-size: clamp(1.8rem, 3.2vw, 2.6rem);
    line-height: 1.15;
    margin-top: 0.5rem;
  }

  .pillars-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 1.5rem;
  }

  .pillar {
    background-color: var(--bg-paper);
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-md);
    padding: 1.6rem;
  }

  .pillar-index {
    display: inline-block;
    font-family: var(--font-serif);
    font-size: 1.25rem;
    font-weight: 700;
    color: var(--accent-bronze);
    margin-bottom: 0.6rem;
  }

  .pillar-title {
    font-size: 1.35rem;
    margin-bottom: 0.6rem;
    color: var(--ink-primary);
  }

  .pillar p {
    margin: 0;
    font-size: 0.92rem;
    color: var(--ink-secondary);
  }

  @media (min-width: 768px) {
    .pillars-grid {
      grid-template-columns: repeat(3, 1fr);
    }
  }
</style>
