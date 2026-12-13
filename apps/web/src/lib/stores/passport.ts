import { writable } from 'svelte/store';
import type { RegionId } from '$lib/data/ethnic54';

export interface LeaderboardEntry {
  name: string;
  score: number;
  streak: number;
  badge: string;
}

export interface PassportState {
  visitedRegions: RegionId[];
  playedInstruments: string[];
  playlistIds: string[];
  quizBestScore: number;
  quizCompleted: boolean;
  leaderboard: LeaderboardEntry[];
}

const STORAGE_KEY = 'blindspot-passport-v1';

const DEFAULT_STATE: PassportState = {
  visitedRegions: ['dong-bang-bac-bo'],
  playedInstruments: ['dan-bau'],
  playlistIds: ['nha-nhac-hue', 'quan-ho-ca-tru'],
  quizBestScore: 0,
  quizCompleted: false,
  leaderboard: [
    { name: 'Minh Anh · Hà Nội', score: 540, streak: 6, badge: 'Lữ khách Kinh Bắc' },
    { name: 'Y Moan · Đắk Lắk', score: 480, streak: 5, badge: 'Người giữ lửa Tây Nguyên' },
    { name: 'Hoàng Nam · Huế', score: 420, streak: 4, badge: 'Tài tử Phương Nam' },
    { name: 'Linh Chi · Lào Cai', score: 360, streak: 3, badge: 'Hồn núi Tây Bắc' }
  ]
};

function loadInitial(): PassportState {
  if (typeof window === 'undefined') return DEFAULT_STATE;
  try {
    const raw = window.localStorage.getItem(STORAGE_KEY);
    if (!raw) return DEFAULT_STATE;
    const parsed = JSON.parse(raw) as Partial<PassportState>;
    return {
      ...DEFAULT_STATE,
      ...parsed,
      leaderboard: parsed.leaderboard?.length ? parsed.leaderboard : DEFAULT_STATE.leaderboard
    };
  } catch {
    return DEFAULT_STATE;
  }
}

export const passport = writable<PassportState>(loadInitial());

passport.subscribe((value) => {
  if (typeof window === 'undefined') return;
  try {
    window.localStorage.setItem(STORAGE_KEY, JSON.stringify(value));
  } catch {
    // ignore storage quota errors
  }
});

export function recordRegionVisit(regionId: RegionId): void {
  passport.update((s) =>
    s.visitedRegions.includes(regionId)
      ? s
      : { ...s, visitedRegions: [...s.visitedRegions, regionId] }
  );
}

export function recordInstrumentInteraction(instrumentId: string): void {
  passport.update((s) =>
    s.playedInstruments.includes(instrumentId)
      ? s
      : { ...s, playedInstruments: [...s.playedInstruments, instrumentId] }
  );
}

export function togglePlaylistTrack(trackId: string): void {
  passport.update((s) => {
    const exists = s.playlistIds.includes(trackId);
    return {
      ...s,
      playlistIds: exists
        ? s.playlistIds.filter((id) => id !== trackId)
        : [...s.playlistIds, trackId]
    };
  });
}

export function submitQuizScore(playerName: string, score: number, streak: number): void {
  const cleanName = playerName.trim() || 'Bạn (Khách Bảo tàng)';
  passport.update((s) => {
    const nextBoard = [
      ...s.leaderboard.filter((e) => e.name !== cleanName),
      {
        name: cleanName,
        score,
        streak,
        badge: score >= 400 ? 'Đại sứ 54 Dân tộc' : 'Người khám phá'
      }
    ]
      .sort((a, b) => b.score - a.score)
      .slice(0, 6);
    return {
      ...s,
      quizCompleted: true,
      quizBestScore: Math.max(s.quizBestScore, score),
      leaderboard: nextBoard
    };
  });
}
