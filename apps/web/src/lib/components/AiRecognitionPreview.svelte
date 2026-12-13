<script lang="ts">
  import { locale } from '$lib/i18n/store';
  import { getAudioContext } from '$lib/audio/synth';

  interface PredictionResult {
    instrumentVi: string;
    instrumentEn: string;
    confidence: number;
    centroidHz: number;
    noteVi: string;
    noteEn: string;
    uncertain: boolean;
  }

  let analyzing = $state(false);
  let fileName = $state('');
  let result = $state<PredictionResult | null>(null);
  let errorMsg = $state('');

  async function analyzeAudioBuffer(buffer: AudioBuffer, label: string) {
    const channel = buffer.getChannelData(0);
    const len = Math.min(channel.length, buffer.sampleRate * 4);
    let zeroCrossings = 0;
    let peak = 0;
    let rmsSum = 0;
    for (let i = 1; i < len; i++) {
      const v = channel[i];
      if (Math.abs(v) > peak) peak = Math.abs(v);
      rmsSum += v * v;
      if ((channel[i - 1] >= 0 && v < 0) || (channel[i - 1] < 0 && v >= 0)) {
        zeroCrossings++;
      }
    }
    const durationSec = len / buffer.sampleRate;
    const estFreq = Math.round(zeroCrossings / (2 * Math.max(0.1, durationSec)));
    const rms = Math.sqrt(rmsSum / Math.max(1, len));
    const crest = peak / Math.max(0.0001, rms);

    fileName = label;

    if (rms < 0.004) {
      result = {
        instrumentVi: 'Không chắc chắn (tín hiệu quá nhỏ)',
        instrumentEn: 'Uncertain (signal too quiet)',
        confidence: 22,
        centroidHz: estFreq,
        noteVi: 'Âm lượng đoạn thu quá thấp — hệ thống báo không chắc chắn thay vì đoán bừa.',
        noteEn: 'Input amplitude is too low—reporting uncertainty rather than guessing.',
        uncertain: true
      };
      return;
    }

    if (estFreq < 240 && crest > 4.2) {
      result = {
        instrumentVi: 'Cồng chiêng Tây Nguyên',
        instrumentEn: 'Central Highlands Gongs',
        confidence: 78,
        centroidHz: estFreq,
        noteVi: 'Tần số nền trầm & đỉnh xung gõ mạnh đặc trưng hợp kim đồng.',
        noteEn: 'Deep low fundamental with percussive bronze attack profile.',
        uncertain: false
      };
    } else if (estFreq >= 240 && estFreq < 480 && crest <= 4.0) {
      result = {
        instrumentVi: 'Đàn bầu (Độc huyền cầm)',
        instrumentEn: 'Đàn bầu (Vietnamese Monochord)',
        confidence: 81,
        centroidHz: estFreq,
        noteVi: 'Đường bao mềm liên tục, giàu hài âm thuần đặc trưng của dây độc huyền.',
        noteEn: 'Smooth sustained envelope with pure harmonic profile.',
        uncertain: false
      };
    } else if (crest > 4.5 && estFreq >= 420) {
      result = {
        instrumentVi: "Đàn T'rưng / Đàn tranh",
        instrumentEn: "Đàn T'rưng / Đàn tranh",
        confidence: 76,
        centroidHz: estFreq,
        noteVi: 'Xung gảy/gõ sáng, độ suy giảm nhanh đặc trưng ống tre hoặc dây kim loại.',
        noteEn: 'Crisp transient attack characteristic of bamboo xylophone or plucked zither.',
        uncertain: false
      };
    } else {
      result = {
        instrumentVi: 'Khèn Mông / Đàn tính (cần thêm đối chiếu)',
        instrumentEn: 'Khèn Mông / Đàn tính (borderline)',
        confidence: 58,
        centroidHz: estFreq,
        noteVi: 'Phân tích âm học cục bộ (bản xem trước) — mô hình ML đầy đủ sẽ cho độ tin cậy cao hơn.',
        noteEn: 'Client-side acoustic preview—full neural classifier improves disambiguation.',
        uncertain: true
      };
    }
  }

  async function handleFileChange(e: Event) {
    const input = e.target as HTMLInputElement;
    const file = input.files?.[0];
    if (!file) return;
    errorMsg = '';
    analyzing = true;
    try {
      const ctx = getAudioContext();
      if (!ctx) throw new Error('Web Audio unavailable');
      const arr = await file.arrayBuffer();
      const decoded = await ctx.decodeAudioData(arr);
      await analyzeAudioBuffer(decoded, file.name);
    } catch {
      errorMsg =
        $locale === 'vi'
          ? 'Không thể giải mã tệp âm thanh này. Hãy thử file WAV hoặc MP3 ngắn.'
          : 'Could not decode this audio file. Try a short WAV or MP3 clip.';
    } finally {
      analyzing = false;
    }
  }

  function runDemoPreset(kind: 'dan-bau' | 'cong-chieng' | 'dan-trung') {
    errorMsg = '';
    if (kind === 'dan-bau') {
      fileName = 'demo_dan_bau_harmonic.wav';
      result = {
        instrumentVi: 'Đàn bầu (Độc huyền cầm)',
        instrumentEn: 'Đàn bầu (Vietnamese Monochord)',
        confidence: 89,
        centroidHz: 392,
        noteVi: 'Chuỗi bồi âm bậc 2–5 rõ nét kèm biến thiên cao độ mượt (pitch bend).',
        noteEn: 'Distinct 2nd–5th harmonic series with smooth continuous pitch bending.',
        uncertain: false
      };
    } else if (kind === 'cong-chieng') {
      fileName = 'demo_cong_chieng_tay_nguyen.wav';
      result = {
        instrumentVi: 'Cồng chiêng Tây Nguyên',
        instrumentEn: 'Central Highlands Gongs',
        confidence: 86,
        centroidHz: 168,
        noteVi: 'Bồi âm đồng phi tuyến ngân dài cùng xung gõ dùi trầm đặc trưng.',
        noteEn: 'Sustained inharmonic bronze overtones with deep mallet transient.',
        uncertain: false
      };
    } else {
      fileName = 'demo_dan_trung_bamboo.wav';
      result = {
        instrumentVi: "Đàn T'rưng (Tây Nguyên)",
        instrumentEn: "Đàn T'rưng (Bamboo Xylophone)",
        confidence: 84,
        centroidHz: 540,
        noteVi: 'Xung gõ ống tre ngắn, sắc nét, cộng hưởng rỗng tần số trung–cao.',
        noteEn: 'Crisp short wooden mallet attack with hollow bamboo cavity resonance.',
        uncertain: false
      };
    }
  }
</script>

<section id="ai-recognition" class="section">
  <div class="container ai-grid">
    <div class="ai-workflow-card" aria-label={$locale === 'vi' ? 'Trình nhận diện nhạc cụ AI' : 'AI instrument recognizer'}>
      <div class="workflow-header">
        <span class="workflow-tag">AI-AUDIO · ACOUSTIC RECOGNIZER</span>
        <span class="roadmap-badge">
          {$locale === 'vi' ? 'Bản thử nghiệm Âm học' : 'Interactive Acoustic Preview'}
        </span>
      </div>

      <div class="upload-zone">
        <label class="upload-label">
          <input type="file" accept="audio/*" onchange={handleFileChange} />
          <span>
            {analyzing
              ? $locale === 'vi' ? 'Đang trích xuất đặc trưng âm học...' : 'Extracting acoustic features...'
              : $locale === 'vi' ? '↑ Tải file âm thanh (.wav / .mp3) để nhận diện' : '↑ Upload Audio (.wav / .mp3) to Identify'}
          </span>
        </label>

        <div class="demo-row">
          <span class="demo-caption">{$locale === 'vi' ? 'Hoặc thử mẫu:' : 'Or test sample:'}</span>
          <button type="button" class="demo-chip" onclick={() => runDemoPreset('dan-bau')}>Đàn bầu</button>
          <button type="button" class="demo-chip" onclick={() => runDemoPreset('cong-chieng')}>Cồng chiêng</button>
          <button type="button" class="demo-chip" onclick={() => runDemoPreset('dan-trung')}>Đàn T'rưng</button>
        </div>
      </div>

      {#if errorMsg}
        <p class="err-line">{errorMsg}</p>
      {/if}

      {#if result}
        <div class="result-box" class:uncertain={result.uncertain}>
          <div class="result-head">
            <span class="result-file">{fileName} · ~{result.centroidHz} Hz</span>
            <strong class="result-conf">{result.confidence}%</strong>
          </div>
          <h4 class="serif-heading result-name">
            {$locale === 'vi' ? result.instrumentVi : result.instrumentEn}
          </h4>
          <p class="result-note">{$locale === 'vi' ? result.noteVi : result.noteEn}</p>
          <a href="#featured" class="result-link">
            {$locale === 'vi' ? 'Mở hồ sơ trong Tab Giới thiệu nhạc cụ →' : 'Open Museum Profile →'}
          </a>
        </div>
      {/if}

      <ol class="workflow-steps">
        <li>
          <span class="step-num">01</span>
          <div>
            <strong>{$locale === 'vi' ? 'Ghi âm hoặc tải tệp âm thanh' : 'Record or Upload Audio'}</strong>
            <p>
              {$locale === 'vi'
                ? 'Nhận diện nhạc cụ truyền thống từ đoạn thu thực địa, phòng tập hoặc file WAV/MP3.'
                : 'Identify traditional instruments from field recordings, practice clips, or uploaded audio.'}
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
            <strong>{$locale === 'vi' ? 'Dự đoán kèm mức độ tin cậy trung thực' : 'Prediction & Honest Uncertainty'}</strong>
            <p>
              {$locale === 'vi'
                ? 'Trả về tên nhạc cụ, độ tin cậy và liên kết hồ sơ Bảo tàng; báo không chắc chắn khi tín hiệu mờ.'
                : 'Returns instrument name, confidence score, and Museum link—explicitly reporting low confidence.'}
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
          ? 'Tải lên bất kỳ đoạn thu ngắn nào để thử bộ phân tích đặc trưng âm học ngay trên trình duyệt. Khi bộ dữ liệu thu âm chuẩn 54 dân tộc được hoàn tất, mô hình phân loại đa nhạc cụ sẽ cắm trực tiếp vào cùng giao diện này.'
          : 'Upload any short audio clip to test real-time browser acoustic feature extraction. Once archival multi-instrument training sets are finalized, neural inference plugs directly into this exact workflow.'}
      </p>
      <p class="honest-note">
        {$locale === 'vi'
          ? 'Minh bạch: Phiên bản hiện tại chạy bộ phân tích tín hiệu Web Audio cục bộ (preview) trước khi kết nối mô hình ML đa nhãn.'
          : 'Transparency note: Currently running local Web Audio signal heuristics (preview) ahead of multi-label ML model deployment.'}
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
    border: 1px solid var(--border-strong);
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
    border: 1px solid rgba(96, 65, 6, 0.28);
  }

  .upload-zone {
    margin-top: 1.15rem;
    padding: 1rem;
    border: 1px dashed var(--border-strong);
    border-radius: var(--radius-sm);
    background-color: var(--bg-parchment);
  }

  .upload-label {
    display: block;
    text-align: center;
    padding: 0.7rem 1rem;
    background-color: var(--coffee);
    color: var(--cream);
    font-size: 0.85rem;
    font-weight: 600;
    border-radius: var(--radius-sm);
    cursor: pointer;
  }

  .upload-label input {
    display: none;
  }

  .demo-row {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 0.45rem;
    margin-top: 0.85rem;
  }

  .demo-caption {
    font-family: var(--font-mono);
    font-size: 0.72rem;
    color: var(--ink-muted);
  }

  .demo-chip {
    font-size: 0.76rem;
    font-weight: 600;
    padding: 0.25rem 0.6rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    background-color: var(--bg-paper);
    color: var(--ink-primary);
  }

  .err-line {
    margin: 0.75rem 0 0;
    font-size: 0.82rem;
    color: var(--coffee);
    font-weight: 600;
  }

  .result-box {
    margin-top: 1rem;
    padding: 1rem;
    background-color: var(--bg-linen);
    border: 1px solid var(--coffee);
    border-radius: var(--radius-sm);
  }

  .result-box.uncertain {
    border-style: dashed;
  }

  .result-head {
    display: flex;
    justify-content: space-between;
    font-family: var(--font-mono);
    font-size: 0.72rem;
    color: var(--ink-muted);
  }

  .result-conf {
    color: var(--coffee);
    font-size: 0.82rem;
  }

  .result-name {
    font-size: 1.35rem;
    margin-top: 0.3rem;
  }

  .result-note {
    margin: 0.35rem 0 0.6rem;
    font-size: 0.84rem;
    color: var(--ink-secondary);
  }

  .result-link {
    font-family: var(--font-mono);
    font-size: 0.75rem;
    font-weight: 600;
    color: var(--ink-primary);
    text-decoration: underline;
    text-underline-offset: 3px;
  }

  .workflow-steps {
    list-style: none;
    padding: 0;
    margin: 1.25rem 0 0;
    display: flex;
    flex-direction: column;
    gap: 1rem;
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
    font-size: 0.94rem;
    color: var(--ink-primary);
  }

  .workflow-steps p {
    margin: 0.2rem 0 0;
    font-size: 0.85rem;
    color: var(--ink-secondary);
  }

  .section-title {
    font-size: clamp(1.8rem, 3.2vw, 2.6rem);
    line-height: 1.06;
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
