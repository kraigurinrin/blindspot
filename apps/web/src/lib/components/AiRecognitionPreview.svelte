<script lang="ts">
  import { locale } from '$lib/i18n/store';
</script>

<section id="ai-recognition" class="section">
  <div class="container ai-grid">
    <div class="ai-workflow-card" aria-label={$locale === 'vi' ? 'Minh họa quy trình nhận diện AI' : 'AI recognition workflow preview'}>
      <div class="workflow-header">
        <span class="workflow-tag">AI-AUDIO · SINGLE INSTRUMENT</span>
        <span class="roadmap-badge">
          {$locale === 'vi' ? 'Lộ trình · Chưa kích hoạt' : 'Roadmap Preview · Inactive'}
        </span>
      </div>

      <ol class="workflow-steps">
        <li>
          <span class="step-num">01</span>
          <div>
            <strong>{$locale === 'vi' ? 'Ghi âm hoặc tải tệp âm thanh' : 'Record or Upload Audio'}</strong>
            <p>
              {$locale === 'vi'
                ? 'Nhận diện một nhạc cụ độc tấu từ đoạn thu thực địa hoặc phòng tập.'
                : 'Identify a single traditional instrument from a field or studio recording.'}
            </p>
          </div>
        </li>
        <li>
          <span class="step-num">02</span>
          <div>
            <strong>{$locale === 'vi' ? 'Trích xuất đặc trưng âm học' : 'Acoustic Feature Extraction'}</strong>
            <p>
              {$locale === 'vi'
                ? 'Phân tích âm sắc, đường bao biên độ và chuỗi bồi âm đặc trưng.'
                : 'Analyze timbre, attack envelope, and characteristic harmonic profiles.'}
            </p>
          </div>
        </li>
        <li>
          <span class="step-num">03</span>
          <div>
            <strong>{$locale === 'vi' ? 'Dự đoán kèm mức độ tin cậy' : 'Prediction & Honest Uncertainty'}</strong>
            <p>
              {$locale === 'vi'
                ? 'Hiển thị tên tiếng Việt – tiếng Anh, độ tin cậy và liên kết tới hồ sơ Bảo tàng. Nếu độ tin cậy thấp, hệ thống thông báo không chắc chắn thay vì đoán bừa.'
                : 'Returns Vietnamese & English names, confidence level, and Museum link—explicitly reporting uncertainty when confidence is insufficient.'}
            </p>
          </div>
        </li>
      </ol>
    </div>

    <div class="ai-copy">
      <p class="eyebrow">{$locale === 'vi' ? 'Nhận diện Âm thanh AI' : 'AI Instrument Recognition'}</p>
      <h2 class="serif-heading section-title">
        {$locale === 'vi'
          ? 'Nghe một giai điệu, tìm lại tên gọi và cội nguồn'
          : 'Hear a sound, trace it back to its instrument and heritage'}
      </h2>
      <p class="section-desc">
        {$locale === 'vi'
          ? 'Mô-đun AI nhận diện nhạc cụ đơn âm được thiết kế như một dịch vụ phân loại chuyên biệt (kết nối trực tuyến), giúp học sinh, nhà nghiên cứu và du khách nhanh chóng nhận biết nhạc cụ và đọc hồ sơ văn hóa tương ứng.'
          : 'Designed as a dedicated online classification service for single-instrument recordings, connecting learners, researchers, and visitors directly to verified Digital Museum documentation.'}
      </p>
      <p class="honest-note">
        {$locale === 'vi'
          ? 'Lưu ý: Tính năng suy luận AI chưa được triển khai trong giai đoạn Trang chủ này.'
          : 'Note: Live AI audio inference is intentionally deferred to a later phase.'}
      </p>
    </div>
  </div>
</section>

<style>
  .section {
    padding-block: var(--section-py);
    border-bottom: 1px solid var(--border-hairline);
  }

  .ai-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 2.5rem;
    align-items: center;
  }

  .ai-workflow-card {
    background-color: var(--bg-paper);
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-md);
    padding: 1.5rem;
    box-shadow: var(--shadow-placard);
  }

  .workflow-header {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: center;
    gap: 0.5rem;
    padding-bottom: 1rem;
    border-bottom: 1px solid var(--border-hairline);
  }

  .workflow-tag {
    font-family: var(--font-mono);
    font-size: 0.72rem;
    color: var(--ink-muted);
  }

  .roadmap-badge {
    font-size: 0.72rem;
    font-weight: 600;
    padding: 0.2rem 0.6rem;
    border-radius: var(--radius-pill);
    background-color: var(--bg-linen);
    color: var(--accent-vermilion);
    border: 1px solid rgba(158, 59, 43, 0.22);
  }

  .workflow-steps {
    list-style: none;
    padding: 0;
    margin: 1.25rem 0 0;
    display: flex;
    flex-direction: column;
    gap: 1.15rem;
  }

  .workflow-steps li {
    display: grid;
    grid-template-columns: 2.2rem 1fr;
    gap: 0.85rem;
    align-items: start;
  }

  .step-num {
    font-family: var(--font-mono);
    font-size: 0.8rem;
    font-weight: 600;
    color: var(--accent-bronze);
    padding-top: 0.15rem;
  }

  .workflow-steps strong {
    display: block;
    font-size: 0.96rem;
    color: var(--ink-primary);
  }

  .workflow-steps p {
    margin: 0.25rem 0 0;
    font-size: 0.88rem;
    color: var(--ink-secondary);
  }

  .section-title {
    font-size: clamp(1.8rem, 3.2vw, 2.6rem);
    line-height: 1.15;
    margin-top: 0.5rem;
  }

  .section-desc {
    margin-top: 1.1rem;
    color: var(--ink-secondary);
    max-width: 52ch;
  }

  .honest-note {
    margin-top: 1.25rem;
    font-family: var(--font-mono);
    font-size: 0.78rem;
    color: var(--ink-muted);
    padding-left: 0.75rem;
    border-left: 2px solid var(--accent-bronze);
  }

  @media (min-width: 960px) {
    .ai-grid {
      grid-template-columns: 1.05fr 1fr;
      gap: 3.5rem;
    }
  }
</style>
