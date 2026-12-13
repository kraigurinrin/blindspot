export type SamplePlaybackStatus = 'idle' | 'loading' | 'playing';

export interface SamplePlaybackState {
  sessionId: number;
  sampleId: string | null;
  status: SamplePlaybackStatus;
}

export interface SamplePlaybackHandle {
  stop: () => void;
}

export interface SampleSession {
  readonly sessionId: number;
  readonly sampleId: string;
  isCurrent: () => boolean;
  attachHandle: (handle: SamplePlaybackHandle) => void;
  markPlaying: () => void;
  complete: () => void;
  fail: () => void;
}

type StateListener = (state: SamplePlaybackState) => void;

/**
 * Coordinates sample audio playback across the application so at most ONE
 * sample session can be loading or audible at a time.
 *
 * Virtual Studio tracks and instruments intentionally do NOT register here.
 */
export class SamplePlaybackCoordinator {
  private generation = 0;
  private activeSessionId = 0;
  private activeSampleId: string | null = null;
  private status: SamplePlaybackStatus = 'idle';
  private activeHandle: SamplePlaybackHandle | null = null;
  private activeOnPreempted: (() => void) | null = null;
  private listeners = new Set<StateListener>();

  getState(): SamplePlaybackState {
    return {
      sessionId: this.activeSessionId,
      sampleId: this.activeSampleId,
      status: this.status
    };
  }

  subscribe(listener: StateListener): () => void {
    this.listeners.add(listener);
    listener(this.getState());
    return () => {
      this.listeners.delete(listener);
    };
  }

  private emit(): void {
    const snapshot = this.getState();
    for (const listener of this.listeners) {
      listener(snapshot);
    }
  }

  private teardownActive(notifyPreempted: boolean): void {
    const handle = this.activeHandle;
    const onPreempted = this.activeOnPreempted;
    this.activeHandle = null;
    this.activeOnPreempted = null;

    if (handle) {
      try {
        handle.stop();
      } catch {
        // Ignore cleanup errors from disposed media elements/nodes.
      }
    }
    if (notifyPreempted && onPreempted) {
      try {
        onPreempted();
      } catch {
        // Ignore UI callback errors during teardown.
      }
    }
  }

  /**
   * Starts a new sample session, synchronously stopping and cleaning up any
   * previously active or loading sample session.
   */
  beginSession(sampleId: string, onPreempted?: () => void): SampleSession {
    this.teardownActive(true);

    const sessionId = ++this.generation;
    this.activeSessionId = sessionId;
    this.activeSampleId = sampleId;
    this.status = 'loading';
    this.activeOnPreempted = onPreempted ?? null;
    this.emit();

    return {
      sessionId,
      sampleId,
      isCurrent: () => this.activeSessionId === sessionId,
      attachHandle: (handle: SamplePlaybackHandle) => {
        if (this.activeSessionId !== sessionId) {
          try {
            handle.stop();
          } catch {
            // Stale handle stopped immediately.
          }
          return;
        }
        this.activeHandle = handle;
      },
      markPlaying: () => {
        if (this.activeSessionId !== sessionId) return;
        this.status = 'playing';
        this.emit();
      },
      complete: () => {
        if (this.activeSessionId !== sessionId) return;
        const onDone = this.activeOnPreempted;
        this.teardownActive(false);
        this.activeSampleId = null;
        this.status = 'idle';
        this.emit();
        onDone?.();
      },
      fail: () => {
        if (this.activeSessionId !== sessionId) return;
        this.teardownActive(true);
        this.activeSampleId = null;
        this.status = 'idle';
        this.emit();
      }
    };
  }

  /** Stops the currently active or loading sample, if any. */
  stop(): void {
    if (this.status === 'idle' && !this.activeHandle && this.activeSampleId === null) {
      return;
    }
    this.generation++;
    this.activeSessionId = this.generation;
    this.teardownActive(true);
    this.activeSampleId = null;
    this.status = 'idle';
    this.emit();
  }
}

export const sampleCoordinator = new SamplePlaybackCoordinator();
