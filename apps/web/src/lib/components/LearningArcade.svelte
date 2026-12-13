<script lang="ts">
  import { locale } from '$lib/i18n/store';
  import { t } from '$lib/i18n/types';
  import {
    PASSPORT_BADGES,
    MICRO_LESSONS,
    type SynthInstrumentKey
  } from '$lib/data/platform';
  import { playInstrumentPhrase } from '$lib/audio/synth';
  import { passport, submitQuizScore } from '$lib/stores/passport';

  interface QuizQuestion {
    instrument: SynthInstrumentKey;
    promptVi: string;
    promptEn: string;
    options: string[];
    correctIdx: number;
    hintVi: string;
    hintEn: string;
  }

  const QUESTIONS: QuizQuestion[] = [
    {
      instrument: 'dan-bau',
      promptVi: 'Nghe 3 giây âm thanh bồi âm luyến láy — đây là nhạc cụ nào?',
      promptEn: 'Listen to this bending harmonic tone — which instrument is it?',
      options: ['Đàn bầu (Độc huyền cầm)', 'Cồng chiêng Tây Nguyên', 'Khèn Mông', "Đàn T'rưng"],
      correctIdx: 0,
      hintVi: 'Nhạc cụ 1 dây của người Kinh vùng Đồng bằng Bắc Bộ.',
      hintEn: 'Single-string monochord of the Northern Delta Kinh people.'
    },
    {
      instrument: 'cong-chieng',
      promptVi: 'Âm thanh đồng hợp kim ngân trầm vang dội thuộc vùng văn hóa nào?',
      promptEn: 'Which cultural region is famous for this resonant cast-bronze gong sound?',
      options: ['Đồng bằng Sông Cửu Long', 'Tây Nguyên', 'Đồng bằng Bắc Bộ', 'Đông Bắc'],
      correctIdx: 1,
      hintVi: 'Di sản UNESCO của các dân tộc Gia Rai, Ba Na, Ê Đê, M’nông...',
      hintEn: 'UNESCO heritage of the Gia Rai, Ba Na, E De, and Mnong peoples.'
    },
    {
      instrument: 'dan-trung',
      promptVi: 'Tiếng gõ tre nứa giòn trong như suối rừng là đặc trưng của nhạc cụ nào?',
      promptEn: 'This crisp cascading bamboo tone belongs to which instrument?',
      options: ['Đàn tính (Tính tẩu)', 'Đàn tranh', "Đàn T'rưng", 'Khèn Mông'],
      correctIdx: 2,
      hintVi: 'Chế tác từ ống tre/nứa già phơi khô của người Gia Rai và Ba Na.',
      hintEn: 'Bamboo xylophone of the Gia Rai and Ba Na communities.'
    },
    {
      instrument: 'khen-mong',
      promptVi: 'Âm sắc đa âm lưỡi gà đồng 6 ống trúc này thuộc dân tộc nào?',
      promptEn: 'Which ethnic group plays this 6-pipe brass free-reed mouth organ?',
      options: ['Người Chăm', "Người Mông (H'Mông)", 'Người Khơ-me', 'Người Kinh'],
      correctIdx: 1,
      hintVi: 'Nghệ nhân vừa thổi, vừa hít, vừa múa xoay vòng hùng tráng.',
      hintEn: 'Played while blowing, inhaling, and performing acrobatic dances.'
    },
    {
      instrument: 'dan-tinh',
      promptVi: 'Tiếng đàn bầu khô trầm ấm này gắn liền với nghi lễ nào ở Đông Bắc?',
      promptEn: 'This warm dried-gourd lute sound anchors which Northeast ritual?',
      options: ['Hát Then (Tày – Nùng)', 'Đờn ca tài tử', 'Nhã nhạc cung đình Huế', 'Múa Chăm Katê'],
      correctIdx: 0,
      hintVi: 'Đàn tính (Tính tẩu) 2–3 dây đi kèm chùm xóc nhạc.',
      hintEn: 'Đàn tính (Tính tẩu) with 2–3 strings and ceremonial rattle bells.'
    },
    {
      instrument: 'dan-tranh',
      promptVi: 'Âm thanh dây kim loại thánh thót 16 dây trên con nhạn di động là nhạc cụ nào?',
      promptEn: 'Which 16-string metal zither on movable bridges produces this rippling tone?',
      options: ['Đàn bầu', 'Đàn tranh (Đàn thập lục)', 'Đàn đá', 'Trống Ghi-năng'],
      correctIdx: 1,
      hintVi: 'Trụ cột trong Nhã nhạc Huế và Đờn ca tài tử Nam Bộ.',
      hintEn: 'Core instrument in Huế Court Music and Southern Đờn ca tài tử.'
    }
  ];

  let qIndex = $state(0);
  let score = $state(0);
  let streak = $state(0);
  let bestStreak = $state(0);
  let answeredIdx = $state<number | null>(null);
  let finished = $state(false);
  let playerName = $state('');
  let savedScore = $state(false);
  let copyMessage = $state('');

  let currentQ = $derived(QUESTIONS[qIndex]);

  function playQuizClip() {
    playInstrumentPhrase(currentQ.instrument, { layer: 'solo', maxDurationMs: 5000 });
  }

  function answerQuestion(optIdx: number) {
    if (answeredIdx !== null) return;
    answeredIdx = optIdx;
    if (optIdx === currentQ.correctIdx) {
      streak += 1;
      bestStreak = Math.max(bestStreak, streak);
      score += 100 + streak * 10;
    } else {
      streak = 0;
    }
  }

  function nextQuestion() {
    if (qIndex + 1 < QUESTIONS.length) {
      qIndex += 1;
      answeredIdx = null;
    } else {
      finished = true;
    }
  }

  function restartQuiz() {
    qIndex = 0;
    score = 0;
    streak = 0;
    bestStreak = 0;
    answeredIdx = null;
    finished = false;
    savedScore = false;
  }

  function saveToBoard() {
    submitQuizScore(playerName, score, bestStreak);
    savedScore = true;
  }

  function isBadgeUnlocked(badgeId: string, regionId?: string): boolean {
    if (badgeId === 'badge-54-ambassador') {
      return $passport.visitedRegions.length >= 4 || $passport.quizCompleted;
    }
    return regionId ? $passport.visitedRegions.includes(regionId as never) : false;
  }

  let unlockedCount = $derived(
    PASSPORT_BADGES.filter((b) => isBadgeUnlocked(b.id, b.regionId)).length
  );

  async function sharePassport() {
    const text =
      $locale === 'vi'
        ? `Hộ chiếu Văn hóa Blindspot của tôi: ${unlockedCount}/${PASSPORT_BADGES.length} huy hiệu · ${$passport.visitedRegions.length}/8 vùng âm thanh Việt Nam · Điểm Quiz cao nhất: ${$passport.quizBestScore}!`
        : `My Blindspot Cultural Passport: ${unlockedCount}/${PASSPORT_BADGES.length} badges · ${$passport.visitedRegions.length}/8 Vietnam sound regions · Best Quiz Score: ${$passport.quizBestScore}!`;
    try {
      await navigator.clipboard.writeText(text);
      copyMessage = $locale === 'vi' ? 'Đã sao chép Hộ chiếu Văn hóa để chia sẻ!' : 'Copied Cultural Passport to clipboard!';
    } catch {
      copyMessage = text;
    }
    setTimeout(() => (copyMessage = ''), 4000);
  }
</script>

<section id="learn" class="section">
  <div class="container">
    <div class="section-header">
      <div>
        <p class="eyebrow">
          {$locale === 'vi' ? 'Nhóm C · Học tập & Trò chơi hóa (Gamification)' : 'Group C · Gamification & Micro-Learning'}
        </p>
        <h2 class="serif-heading section-title">
          {$locale === 'vi'
            ? 'Nghe âm đoán nhạc cụ, Hộ chiếu Văn hóa & Góc Học nhanh'
            : 'Audio Quiz, Cultural Passport & 3-Minute Micro-Learning'}
        </h2>
      </div>
    </div>

    <div class="arcade-grid">
      <!-- 1. Audio Quiz + Weekly Leaderboard -->
      <div class="quiz-card">
        <div class="card-top">
          <span class="kicker">AUDIO QUIZ · {qIndex + 1}/{QUESTIONS.length}</span>
          <span class="score-pill">
            {$locale === 'vi' ? 'Điểm:' : 'Score:'} {score} · Streak {streak}
          </span>
        </div>

        {#if !finished}
          <h3 class="serif-heading quiz-title">
            {$locale === 'vi' ? 'Trò chơi "Nghe âm đoán nhạc cụ"' : '"Guess the Instrument" Audio Challenge'}
          </h3>
          <p class="quiz-prompt">{$locale === 'vi' ? currentQ.promptVi : currentQ.promptEn}</p>

          <button type="button" class="clip-btn" onclick={playQuizClip}>
            ▶ {$locale === 'vi' ? 'Nghe đoạn âm thanh 3–5 giây' : 'Play 3–5s Audio Clue'}
          </button>

          <div class="options-grid">
            {#each currentQ.options as opt, idx}
              <button
                type="button"
                class="opt-btn"
                class:correct={answeredIdx !== null && idx === currentQ.correctIdx}
                class:wrong={answeredIdx === idx && idx !== currentQ.correctIdx}
                disabled={answeredIdx !== null}
                onclick={() => answerQuestion(idx)}
              >
                {opt}
              </button>
            {/each}
          </div>

          {#if answeredIdx !== null}
            <div class="feedback-row">
              <p>
                <strong>
                  {answeredIdx === currentQ.correctIdx
                    ? $locale === 'vi' ? 'Chính xác!' : 'Correct!'
                    : $locale === 'vi' ? 'Chưa đúng rồi —' : 'Not quite —'}
                </strong>
                {$locale === 'vi' ? currentQ.hintVi : currentQ.hintEn}
              </p>
              <button type="button" class="next-btn" onclick={nextQuestion}>
                {qIndex + 1 < QUESTIONS.length
                  ? $locale === 'vi' ? 'Câu tiếp theo →' : 'Next Question →'
                  : $locale === 'vi' ? 'Xem kết quả' : 'Finish Quiz'}
              </button>
            </div>
          {/if}
        {:else}
          <div class="finish-box">
            <h3 class="serif-heading">
              {$locale === 'vi' ? `Hoàn thành! Tổng điểm: ${score}` : `Finished! Total Score: ${score}`}
            </h3>
            <p>
              {$locale === 'vi'
                ? `Chuỗi đúng liên tiếp cao nhất: ${bestStreak}/${QUESTIONS.length}. Lưu tên lên Bảng xếp hạng tuần:`
                : `Best streak: ${bestStreak}/${QUESTIONS.length}. Save to the Weekly Leaderboard:`}
            </p>
            {#if !savedScore}
              <div class="save-row">
                <input
                  type="text"
                  bind:value={playerName}
                  placeholder={$locale === 'vi' ? 'Tên của bạn (vd: Minh · Hà Nội)' : 'Your name'}
                />
                <button type="button" class="clip-btn" onclick={saveToBoard}>
                  {$locale === 'vi' ? 'Lưu bảng xếp hạng' : 'Save Score'}
                </button>
              </div>
            {:else}
              <p class="saved-ok">{$locale === 'vi' ? '✓ Đã cập nhật Bảng xếp hạng & mở khóa Hộ chiếu!' : '✓ Added to Leaderboard & Passport updated!'}</p>
            {/if}
            <button type="button" class="next-btn" onclick={restartQuiz}>
              {$locale === 'vi' ? 'Chơi lại từ đầu' : 'Play Again'}
            </button>
          </div>
        {/if}

        <div class="leaderboard-box">
          <p class="lb-title">{$locale === 'vi' ? 'Bảng xếp hạng tuần' : 'Weekly Leaderboard'}</p>
          <ol class="lb-list">
            {#each $passport.leaderboard as row, i}
              <li>
                <span class="lb-rank">#{i + 1}</span>
                <span class="lb-name">{row.name}</span>
                <span class="lb-badge">{row.badge}</span>
                <strong class="lb-score">{row.score}</strong>
              </li>
            {/each}
          </ol>
        </div>
      </div>

      <!-- 2. Cultural Passport -->
      <div class="passport-card">
        <div class="card-top">
          <span class="kicker">CULTURAL PASSPORT · HỘ CHIẾU VĂN HÓA</span>
          <span class="score-pill">{unlockedCount} / {PASSPORT_BADGES.length} {$locale === 'vi' ? 'huy hiệu' : 'badges'}</span>
        </div>

        <h3 class="serif-heading quiz-title">
          {$locale === 'vi' ? 'Hành trình khám phá 8 Vùng Âm thanh' : '8-Region Heritage Journey'}
        </h3>
        <p class="passport-sub">
          {$locale === 'vi'
            ? `Đã đóng dấu ${$passport.visitedRegions.length}/8 vùng miền và tương tác ${$passport.playedInstruments.length} nhạc cụ.`
            : `Stamped ${$passport.visitedRegions.length}/8 regions and explored ${$passport.playedInstruments.length} instruments.`}
        </p>

        <div class="badges-grid">
          {#each PASSPORT_BADGES as badge (badge.id)}
            {@const unlocked = isBadgeUnlocked(badge.id, badge.regionId)}
            <div class="badge-tile" class:unlocked>
              <span class="badge-code">{badge.iconCode}</span>
              <strong>{t(badge.title, $locale)}</strong>
              <p>{t(badge.requirement, $locale)}</p>
              <span class="badge-state">
                {unlocked
                  ? $locale === 'vi' ? '✓ Đã mở khóa' : '✓ Unlocked'
                  : $locale === 'vi' ? 'Chưa mở khóa' : 'Locked'}
              </span>
            </div>
          {/each}
        </div>

        <button type="button" class="share-btn" onclick={sharePassport}>
          ↗ {$locale === 'vi' ? 'Sao chép Hộ chiếu Văn hóa để chia sẻ' : 'Copy Shareable Passport Summary'}
        </button>
        {#if copyMessage}
          <p class="copy-msg">{copyMessage}</p>
        {/if}
      </div>
    </div>

    <!-- 3. Micro-Learning -->
    <div class="micro-wrap">
      <p class="micro-kicker">
        {$locale === 'vi' ? 'Góc Học nhanh (Micro-learning 3–5 phút)' : 'Quick Micro-Learning (3–5 Minutes)'}
      </p>
      <div class="lessons-grid">
        {#each MICRO_LESSONS as lesson (lesson.id)}
          <article class="lesson-card">
            <div class="lesson-top">
              <span>{t(lesson.level, $locale)}</span>
              <span>{lesson.duration}</span>
            </div>
            <h4 class="serif-heading lesson-title">{t(lesson.title, $locale)}</h4>
            <p class="lesson-sum">{t(lesson.summary, $locale)}</p>
            <ol class="lesson-steps">
              {#each lesson.steps as st}
                <li>{t(st, $locale)}</li>
              {/each}
            </ol>
            <button
              type="button"
              class="lesson-demo-btn"
              onclick={() => playInstrumentPhrase(lesson.demoInstrument, { layer: 'solo' })}
            >
              ▶ {$locale === 'vi' ? 'Nghe ví dụ bài học' : 'Play Lesson Demo'}
            </button>
          </article>
        {/each}
      </div>
    </div>
  </div>
</section>

<style>
  .section {
    padding-block: var(--section-py);
    border-bottom: 1px solid var(--border-hairline);
    background-color: var(--bg-linen);
  }

  .section-header {
    margin-bottom: 2rem;
  }

  .section-title {
    font-size: clamp(1.85rem, 3.2vw, 2.7rem);
    line-height: 1.04;
    margin-top: 0.45rem;
  }

  .arcade-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 1.5rem;
    align-items: start;
  }

  .quiz-card,
  .passport-card {
    background-color: var(--bg-paper);
    border: 1px solid var(--border-strong);
    border-radius: var(--radius-md);
    padding: 1.5rem;
  }

  .card-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 0.5rem;
    padding-bottom: 0.85rem;
    border-bottom: 1px solid var(--border-hairline);
  }

  .kicker {
    font-family: var(--font-mono);
    font-size: 0.7rem;
    color: var(--ink-muted);
    letter-spacing: 0.08em;
  }

  .score-pill {
    font-family: var(--font-mono);
    font-size: 0.74rem;
    font-weight: 700;
    padding: 0.2rem 0.55rem;
    background-color: var(--coffee);
    color: var(--cream);
    border-radius: var(--radius-sm);
  }

  .quiz-title {
    font-size: 1.5rem;
    margin-top: 0.9rem;
  }

  .quiz-prompt,
  .passport-sub {
    margin: 0.45rem 0 1rem;
    font-size: 0.92rem;
    color: var(--ink-secondary);
  }

  .clip-btn {
    padding: 0.6rem 1.15rem;
    background-color: var(--coffee);
    color: var(--cream);
    font-weight: 600;
    font-size: 0.86rem;
    border-radius: var(--radius-sm);
  }

  .options-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 0.55rem;
    margin-top: 1rem;
  }

  .opt-btn {
    text-align: left;
    padding: 0.7rem 0.9rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    background-color: var(--bg-parchment);
    color: var(--ink-primary);
    font-size: 0.88rem;
    font-weight: 500;
  }

  .opt-btn:hover:not(:disabled) {
    border-color: var(--ink-primary);
  }

  .opt-btn.correct {
    background-color: var(--coffee);
    border-color: var(--coffee);
    color: var(--cream);
    font-weight: 700;
  }

  .opt-btn.wrong {
    border-color: var(--tangerine);
    background-color: rgba(255, 123, 2, 0.14);
  }

  .feedback-row {
    margin-top: 1rem;
    padding: 0.85rem;
    background-color: var(--bg-linen);
    border-radius: var(--radius-sm);
    display: flex;
    flex-direction: column;
    gap: 0.65rem;
  }

  .feedback-row p {
    margin: 0;
    font-size: 0.85rem;
    color: var(--ink-primary);
  }

  .next-btn {
    align-self: flex-start;
    padding: 0.5rem 0.95rem;
    border: 1px solid var(--border-strong);
    background-color: var(--bg-paper);
    color: var(--ink-primary);
    font-weight: 600;
    font-size: 0.82rem;
    border-radius: var(--radius-sm);
  }

  .finish-box {
    margin-top: 1rem;
    display: flex;
    flex-direction: column;
    gap: 0.75rem;
  }

  .save-row {
    display: flex;
    flex-wrap: wrap;
    gap: 0.5rem;
  }

  .save-row input {
    flex: 1 1 180px;
    padding: 0.55rem 0.8rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    background-color: var(--bg-parchment);
    font: inherit;
    font-size: 0.88rem;
  }

  .saved-ok {
    margin: 0;
    font-family: var(--font-mono);
    font-size: 0.78rem;
    color: var(--coffee);
    font-weight: 700;
  }

  .leaderboard-box {
    margin-top: 1.5rem;
    padding-top: 1rem;
    border-top: 1px solid var(--border-hairline);
  }

  .lb-title {
    margin: 0 0 0.65rem;
    font-family: var(--font-mono);
    font-size: 0.72rem;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    color: var(--ink-muted);
  }

  .lb-list {
    list-style: none;
    padding: 0;
    margin: 0;
    display: flex;
    flex-direction: column;
    gap: 0.4rem;
  }

  .lb-list li {
    display: grid;
    grid-template-columns: 2rem 1fr auto auto;
    gap: 0.5rem;
    align-items: center;
    font-size: 0.82rem;
    padding: 0.4rem 0.6rem;
    background-color: var(--bg-parchment);
    border-radius: var(--radius-sm);
  }

  .lb-rank,
  .lb-score {
    font-family: var(--font-mono);
    color: var(--coffee);
  }

  .lb-badge {
    font-size: 0.7rem;
    color: var(--ink-muted);
  }

  /* Cultural Passport */
  .badges-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(175px, 1fr));
    gap: 0.75rem;
  }

  .badge-tile {
    padding: 0.9rem;
    border: 1px dashed var(--border-hairline);
    border-radius: var(--radius-sm);
    background-color: var(--bg-parchment);
    opacity: 0.68;
    display: flex;
    flex-direction: column;
    gap: 0.3rem;
  }

  .badge-tile.unlocked {
    opacity: 1;
    border: 1px solid var(--coffee);
    background-color: var(--bg-linen);
  }

  .badge-code {
    font-family: var(--font-mono);
    font-size: 0.68rem;
    color: var(--ink-muted);
  }

  .badge-tile strong {
    font-family: var(--font-display);
    font-size: 0.98rem;
    color: var(--ink-primary);
  }

  .badge-tile p {
    margin: 0;
    font-size: 0.78rem;
    color: var(--ink-secondary);
    flex: 1;
  }

  .badge-state {
    font-family: var(--font-mono);
    font-size: 0.7rem;
    font-weight: 700;
    color: var(--coffee);
  }

  .share-btn {
    margin-top: 1.15rem;
    width: 100%;
    padding: 0.65rem 1rem;
    background-color: var(--coffee);
    color: var(--cream);
    font-weight: 600;
    font-size: 0.85rem;
    border-radius: var(--radius-sm);
  }

  .copy-msg {
    margin: 0.55rem 0 0;
    font-family: var(--font-mono);
    font-size: 0.74rem;
    color: var(--coffee);
  }

  /* Micro-learning */
  .micro-wrap {
    margin-top: 2.5rem;
  }

  .micro-kicker {
    font-family: var(--font-mono);
    font-size: 0.76rem;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    color: var(--ink-muted);
    margin: 0 0 1rem;
  }

  .lessons-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 1.25rem;
  }

  .lesson-card {
    background-color: var(--bg-paper);
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-md);
    padding: 1.35rem;
    display: flex;
    flex-direction: column;
    gap: 0.55rem;
  }

  .lesson-top {
    display: flex;
    justify-content: space-between;
    font-family: var(--font-mono);
    font-size: 0.7rem;
    color: var(--ink-muted);
  }

  .lesson-title {
    font-size: 1.24rem;
    line-height: 1.15;
  }

  .lesson-sum {
    margin: 0;
    font-size: 0.86rem;
    color: var(--ink-secondary);
  }

  .lesson-steps {
    margin: 0.3rem 0 0.6rem;
    padding-left: 1.15rem;
    font-size: 0.83rem;
    color: var(--ink-primary);
    display: flex;
    flex-direction: column;
    gap: 0.35rem;
    flex: 1;
  }

  .lesson-demo-btn {
    align-self: flex-start;
    padding: 0.45rem 0.85rem;
    border: 1px solid var(--border-strong);
    background-color: var(--bg-parchment);
    color: var(--ink-primary);
    font-size: 0.8rem;
    font-weight: 600;
    border-radius: var(--radius-sm);
  }

  @media (min-width: 768px) {
    .options-grid {
      grid-template-columns: repeat(2, 1fr);
    }

    .lessons-grid {
      grid-template-columns: repeat(3, 1fr);
    }
  }

  @media (min-width: 1024px) {
    .arcade-grid {
      grid-template-columns: 1.05fr 1fr;
    }
  }
</style>
